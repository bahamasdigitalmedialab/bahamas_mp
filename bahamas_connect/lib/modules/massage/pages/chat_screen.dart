import 'dart:io';

import 'package:bahamas_connect/main.dart';
import 'package:bahamas_connect/modules/file_upload/provider/file_upload_provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:http/http.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../../core/utils/app_assets.dart';
import '../models/chat_model.dart';
import '../models/message_model.dart';
import '../provider/chat_provider.dart';

class ChatScreen extends StatefulWidget {
  final String chatId;
  final String senderId;
  final String receiverId;
  final String receiverName;
  final String receiverAvatar;

  const ChatScreen({
    super.key,
    required this.chatId,
    required this.senderId,
    required this.receiverId,
    required this.receiverName,
    required this.receiverAvatar,
  });

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  late TextEditingController _messageController;
  XFile? _pickedImage;
  final fileUploadProvider =
      Provider.of<FileUploadProvider>(navKey.currentContext!, listen: false);

  @override
  void initState() {
    super.initState();
    _messageController = TextEditingController();
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  String formatLastActive(DateTime? lastActive) {
    if (lastActive == null) return 'Offline';

    final now = DateTime.now();
    final difference = now.difference(lastActive);

    if (difference.inMinutes < 1) return 'Just now';
    if (difference.inHours < 1) return '${difference.inMinutes} min ago';
    if (difference.inHours < 24) return '${difference.inHours} hr ago';
    if (difference.inDays < 7) return '${difference.inDays} day ago';
    return DateFormat('dd MMM').format(lastActive);
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      fileUploadProvider.setSelectedFile(File(image.path));
      setState(() {
        _pickedImage = image;
      });
    }
  }

  bool _isLoading = false;
  void _sendMessage(BuildContext context) async {
    setState(() {
      _isLoading = true;
    });
    final provider = Provider.of<ChatProvider>(context, listen: false);

    final messageText = _messageController.text.trim();
    if (messageText.isEmpty && _pickedImage == null) return;

    final data = {
      "senderId": widget.senderId,
      "receiverId": widget.receiverId,
      "message": messageText,
      "timestamp": DateTime.now().millisecondsSinceEpoch,
      "isRead": false,
      "type": "text"
    };
    if (_pickedImage != null) {
      fileUploadProvider.setSelectedFile(File(_pickedImage!.path));
    }
    if (fileUploadProvider.selectedFile != null) {
      await fileUploadProvider.uploadSelectedFile("image");
      data['type'] = 'image';
      data['message'] = '';
      data['imageUrl'] = fileUploadProvider.uploadedFile!.url;
    } else {
      data['type'] = 'text';
      data['message'] = messageText;
      data['imageUrl'] = '';
    }

    await provider.sendMessage(widget.chatId, data).then(
      (value) {
        fileUploadProvider.clearSelection();
        setState(() {
          _isLoading = false;
        });
      },
    );
    _messageController.clear();
    setState(() {
      _pickedImage = null;
    });
  }

  showDeleteDialog(messageID) {
    showDialog(
        context: context,
        builder: (context) => AlertDialog(
              content: Text("Are you sure you want to delete this message?"),
              actions: [
                InkWell(onTap: Navigator.of(context).pop, child: Text("Close")),
                InkWell(
                    onTap: () {
                      deleteMessage(messageID);
                      Navigator.of(context).pop();
                    },
                    child: Text("Delete"))
              ],
            ));
  }

  deleteMessage(String messageID) async {
    final provider = Provider.of<ChatProvider>(context, listen: false);
    await provider.deleteMessage(widget.chatId, messageID).then(
      (value) {
        fileUploadProvider.clearSelection();
        setState(() {
          _isLoading = false;
        });
      },
    );
    _messageController.clear();
    setState(() {
      _pickedImage = null;
    });
  }

  String formatMessageTime(int timestamp) {
    final messageTime = DateTime.fromMillisecondsSinceEpoch(timestamp);
    final now = DateTime.now();

    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(Duration(days: 1));
    final messageDate =
        DateTime(messageTime.year, messageTime.month, messageTime.day);

    if (messageDate == today) {
      return DateFormat('HH:mm').format(messageTime);
    } else if (messageDate == yesterday) {
      return 'Yesterday';
    } else if (messageDate.isAfter(yesterday.subtract(Duration(days: 6)))) {
      return '${DateFormat('EEEE').format(messageTime)}';
    } else {
      return DateFormat('MMM d').format(messageTime);
    }
  }

  Widget _buildMessage(ChatMessage message) {
    final isMe = message.senderId == widget.senderId;
    final formattedTime =
        formatMessageTime(message.timestamp.millisecondsSinceEpoch);

    return InkWell(
      onLongPress: () {
        showDeleteDialog(message.id);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 12.0),
        child: Align(
          alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
          child: Column(
            crossAxisAlignment:
                isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
            children: [
              Container(
                constraints: BoxConstraints(
                    maxWidth: MediaQuery.of(context).size.width * 0.7),
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isMe ? Color(0xFFFCEBE1) : Color(0XFFEAF7FB),
                  borderRadius: isMe
                      ? BorderRadius.only(
                          topLeft: Radius.circular(10),
                          bottomRight: Radius.circular(10),
                          bottomLeft: Radius.circular(10),
                        )
                      : BorderRadius.only(
                          topRight: Radius.circular(10),
                          bottomRight: Radius.circular(10),
                          bottomLeft: Radius.circular(10),
                        ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    if (message.type == MessageType.image)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: CachedNetworkImage(
                          imageUrl: message.imageUrl!,
                          placeholder: (_, __) =>
                              Center(child: CircularProgressIndicator()),
                          errorWidget: (_, __, ___) => Icon(Icons.error),
                          height: 150,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    if (message.type == MessageType.text)
                      Text(
                        message.text,
                        textAlign: TextAlign.start,
                        style: TextStyle(fontSize: 16),
                      ),
                    SizedBox(height: 4),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          formattedTime,
                          textAlign: TextAlign.end,
                          style: TextStyle(fontSize: 12, color: Colors.black54),
                        ),
                        SizedBox(width: 4.0),
                        Icon(
                          Icons.check,
                          size: 16.0,
                          color: Colors.black54,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final chatProvider = Provider.of<ChatProvider>(context);

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 20,
              backgroundImage: NetworkImage(widget.receiverAvatar),
              child: Align(
                alignment: Alignment.bottomRight,
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 1),
                  ),
                ),
              ),
            ),
            SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.receiverName,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Text('Online', style: TextStyle(fontSize: 14)),
              ],
            )
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.menu, color: Colors.black),
          )
        ],
      ),
      body: Consumer<ChatProvider>(
        builder: (context, value, child) {
          return Column(
            children: [
              Expanded(
                child: StreamBuilder<QuerySnapshot>(
                  stream: chatProvider.getMessages(widget.chatId),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return Center(child: CircularProgressIndicator());
                    }

                    final messages = snapshot.data!.docs.map((doc) {
                      final map = doc.data() as Map<String, dynamic>;
                      return ChatMessage.fromMap(map, doc.id);
                    }).toList();

                    return ListView.builder(
                      itemCount: messages.length,
                      itemBuilder: (context, index) {
                        return _buildMessage(messages[index]);
                      },
                    );
                  },
                ),
              ),
              _pickedImage != null
                  ? Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14.0, vertical: 8),
                      child: Stack(
                        alignment: Alignment.topRight,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.file(
                              File(_pickedImage!.path),
                              height: 150,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              setState(() {
                                _pickedImage = null;
                              });
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(5),
                              child: Icon(
                                Icons.cancel,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  : SizedBox.shrink(),
              Consumer(
                builder: (context, value, child) {
                  return Padding(
                    padding: const EdgeInsets.all(14.0),
                    child: Row(
                      children: [
                        IconButton(icon: Icon(Icons.add), onPressed: () {}),
                        Expanded(
                          child: TextField(
                            controller: _messageController,
                            decoration: InputDecoration(
                              hintText: 'Type a message',
                              filled: true,
                              enabled: _pickedImage == null ||
                                  _pickedImage!.path.isEmpty,
                              fillColor: Colors.grey[300],
                              border: OutlineInputBorder(
                                borderSide: BorderSide.none,
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 8),
                        IconButton(
                          icon: Icon(Icons.camera_alt_outlined),
                          onPressed: _pickImage,
                        ),
                        SizedBox(width: 4),
                        if (_isLoading)
                          CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.deepOrangeAccent,
                            constraints:
                                BoxConstraints(minWidth: 25, minHeight: 25),
                          )
                        else if (_messageController.text.isEmpty &&
                            _pickedImage == null)
                          IconButton(
                              icon: Icon(Icons.keyboard_voice_outlined),
                              onPressed: () {})
                        else
                          IconButton(
                            icon: Icon(Icons.send),
                            color: Colors.deepOrangeAccent,
                            onPressed: () => _sendMessage(context),
                          ),
                      ],
                    ),
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
