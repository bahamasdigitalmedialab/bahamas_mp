import 'package:flutter/material.dart';
import 'dart:async';
import '../../../core/utils/app_assets.dart';
import '../../massage/models/message_model.dart';

class ChatScreen extends StatefulWidget {
  final String chatId;
  final String senderId;
  final String receiverId;
  final String receiverName;
  final String receiverAvatar;
  const ChatScreen({super.key,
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
  final TextEditingController _messageController = TextEditingController();
  final Stream<List<ChatMessage>> _chatStream = Stream.periodic(
    Duration(seconds: 1),
        (count) => List.generate(count + 1, (index) => _generateChatMessage(index)),
  ).take(2);
  final List<ChatMessage> _messages = [];
  ChatMessage? _selectedMessageForDeletion;
  ChatMessage? _selectedMessageForReply;
  String _replyText = '';

  static ChatMessage _generateChatMessage(int index) {
    final sender = index % 2 == 0
        ? 'You'
        : index % 2 == 1
        ? ''
        : '';
    return ChatMessage(
      sender: sender,
      message: index % 3 == 1
          ? 'Hello Good Morning'
          : index % 3 == 1
          ? 'Hello Good Morning'
          : 'Hello Good Morning Andrrew',
      time: '09:41',
      isYou: sender == 'You',
      imageUrl: index % 3 == 0
          ? AppAssets.user1
          : index % 3 == 1
          ? AppAssets.user1
          : AppAssets.user1,
      replyTo: null,
    );
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    double responsiveSize(double size) {
      return size * (screenWidth / 375);
    }
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        leading: GestureDetector(onTap: (){
          Navigator.pop(context);
        },
            child: Icon(Icons.arrow_back_ios_new_rounded)),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Align(alignment: Alignment.topRight,
                  child:
                  Padding(
                    padding: EdgeInsets.only(right: responsiveSize(8.0)),
                    child: CircleAvatar(
                      radius: responsiveSize(20),
                      backgroundImage:
                      AssetImage(AppAssets.user1) as ImageProvider<Object>?,
                      child: Align(
                        alignment: Alignment.bottomRight,
                        child: Container(
                          width: responsiveSize(10),
                          height: responsiveSize(10),
                          decoration: BoxDecoration(
                            color: Colors.green,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 1),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 8,),
                Column(crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.receiverName,style: TextStyle(fontSize: 16,color: Colors.black,fontWeight: FontWeight.bold)),
                    Text('2 min ago',style: TextStyle(fontSize: 16),),
                  ],
                )
              ],
            )
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.menu,color: Colors.black,),
          )
        ],
      ),
      body: Column(
        children: <Widget>[
          Center(child:
          Container(decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(7.0)
          ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text('Today',style: TextStyle(color: Colors.black),),
              ))),
          Expanded(
            child: StreamBuilder<List<ChatMessage>>(
              stream: _chatStream,
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  final messages = [...snapshot.data!, ..._messages];
                  return ListView.builder(
                    itemCount: messages.length,
                    itemBuilder: (context, index) {
                      messages.sort((a, b) {
                        if (a.isYou && !b.isYou) {
                          return 1;
                        } else if (!a.isYou && b.isYou) {
                          return -1;
                        } else {
                          return 0;
                        }
                      });
                      return _buildChatMessage(
                        messages[index],
                        context,
                        index,
                        messages,
                      );
                    },
                  );
                } else if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                } else {
                  return Center(child: CircularProgressIndicator());
                }
              },
            ),
          ),
          _buildMessageInput(),
        ],
      ),
    );
  }

  Widget _buildChatMessage(
      ChatMessage message,
      BuildContext context,
      int index,
      List<ChatMessage> messages,
      ) {
    final isSelectedForDeletion = _selectedMessageForDeletion == message;
    final isBeingRepliedTo = _selectedMessageForReply == message;

    return Dismissible(
      key: Key(message.hashCode.toString()),
      direction: DismissDirection.startToEnd,
      confirmDismiss: (direction) async {
        if (direction == DismissDirection.startToEnd) {
          showDialog(
            context: context,
            builder: (BuildContext context) {
              return AlertDialog(
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).pop();
                        setState(() {
                          _selectedMessageForReply = message;
                          _replyText =
                          '';
                          _messageController.text =
                          '';
                        });
                      },
                      child: Row(
                        children: [
                          Icon(Icons.reply),
                          SizedBox(width: 8),
                          Text('Reply', style: TextStyle(fontSize: 19)),
                          SizedBox(width: 121,),
                          Icon(Icons.highlight_remove)
                        ],
                      ),
                    ),
                    SizedBox(height: 16),
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).pop();
                      },
                      child: Row(
                        children: [
                          Icon(Icons.info_outline),
                          SizedBox(width: 8),
                          Text(
                            'Info ',
                            style: TextStyle(fontSize: 19),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 16),
                    GestureDetector(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return AlertDialog(
                              title: Column(
                                children: [
                                  Image.asset(AppAssets.block),
                                  Text("Are you sure ",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),)
                                ],
                              ),
                              content: const Text(textAlign: TextAlign.center,
                                  'Are you sure you want to block this person?'),
                              actions:[
                                Center(
                                  child: TextButton(
                                    onPressed: () => Navigator.of(context).pop(true),
                                    style: ButtonStyle(
                                      backgroundColor: WidgetStateProperty.all<Color>(const Color(0xFF00778B)),
                                      padding: WidgetStateProperty.all<EdgeInsetsGeometry>(
                                        const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
                                      ),
                                    ),
                                    child: const Text(
                                      'Yes, Confirm',
                                      style: TextStyle(color: Colors.white, fontSize: 16.0),
                                    ),
                                  ),
                                )
                              ],
                            );
                          }
                        );
                      },
                      child: Row(
                        children: [
                          Icon(Icons.block,color: Colors.orange,),
                          SizedBox(width: 8),
                          Text('Block', style: TextStyle(fontSize: 19,color: Colors.orange)),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
          return false;
        }
        return null;
      },
      background: Icon(Icons.menu, color: Colors.grey),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Align(
          alignment: message.isYou ? Alignment.centerRight : Alignment.centerLeft,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (!message.isYou)
                GestureDetector(
                  onTap: () {
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 4.0),
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      radius: 20,
                    ),
                  ),
                ),
              Container(
                width: 250,
                padding: EdgeInsets.all(12.0),
                decoration: BoxDecoration(
                  color: isSelectedForDeletion
                      ? Colors.red.shade100
                      : (isBeingRepliedTo
                      ? Colors.blue.shade100
                      : (message.isYou
                      ? Colors.white
                      : Colors.white)),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    if (message.replyTo != null) ...[
                      Text(
                        'Replying to ${message.replyTo!.sender}:',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                          color: message.isYou ? Colors.black : Colors.black54,
                        ),
                      ),
                      Text(
                        message.replyTo!.message,
                        style: TextStyle(
                          fontSize: 12,
                          fontStyle: FontStyle.italic,
                          color: message.isYou ? Colors.black : Colors.black54,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              SizedBox(height: 1,),
              Container(
                width: 250,
                padding: EdgeInsets.all(12.0),
                decoration: BoxDecoration(
                  color: isSelectedForDeletion
                      ? Colors.red.shade100
                      : (isBeingRepliedTo
                      ? Colors.blue.shade100
                      : (message.isYou
                      ? Color(0XFFFCEBE1)
                      : Colors.blue.shade50)),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    // Text(
                    //   message.sender,
                    //   style: TextStyle(
                    //     fontWeight: FontWeight.bold,
                    //     color: message.isYou ? Colors.black : Colors.black,
                    //   ),
                    // ),
                    SizedBox(height: 4.0),
                    Text(
                      message.message,
                      style: TextStyle(
                        color: message.isYou ? Colors.black : Colors.black,
                      ),
                    ),
                    if (message.isYou) SizedBox.shrink(),
                    SizedBox(height: 4.0),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Text(
                          message.time,
                          style: TextStyle(
                            fontSize: 12.0,
                            color:
                            message.isYou ? Colors.black : Colors.black54,
                          ),
                        ),
                        SizedBox(width: 4.0),
                        Icon(
                          Icons.check,
                          size: 16.0,
                          color:
                          message.isYou ? Colors.black : Colors.black54,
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
  Widget _buildMessageInput() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (_selectedMessageForReply != null)
          Container(
            padding: EdgeInsets.all(8.0),
            margin: EdgeInsets.only(bottom: 8.0),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Replying to ${_selectedMessageForReply!.sender}:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  _selectedMessageForReply!.message,
                  style: TextStyle(fontStyle: FontStyle.italic),
                ),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedMessageForReply = null;
                      _messageController.text = _replyText;
                    });
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      'Cancel',
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        Padding(
          padding: const EdgeInsets.all(14.0),
          child: Row(
            children: <Widget>[
              Icon(Icons.add),
              SizedBox(width: 9,),
              Expanded(
                child:
                TextField(
                  controller: _messageController,
                  onChanged: (text) {
                    setState(() {
                      _replyText = text;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'Type a message',
                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: Colors.grey.shade300
                  ),
                )
              ),
              IconButton(
                icon: Icon(Icons.camera_alt_outlined),
                onPressed: () {},
              ),
              if (_messageController.text.isEmpty)
                IconButton(
                  icon: Icon(Icons.keyboard_voice_outlined),
                  onPressed: () {},
                )
              else
                Container(
                  decoration: BoxDecoration(
                      color: Colors.deepOrangeAccent,
                      borderRadius: BorderRadius.circular(8.0)),
                  child: IconButton(
                    icon: Icon(
                      Icons.send,
                      color: Colors.white,
                    ),
                    onPressed: () {
                      if (_messageController.text.isNotEmpty){
                        setState(() {
                          String messageToSend = _messageController.text;
                          ChatMessage? replyTo = _selectedMessageForReply;
                          if (_selectedMessageForReply != null) {
                            messageToSend = messageToSend;
                            //_selectedMessageForReply = null;
                          }
                          _messages.add(
                            ChatMessage(
                              sender: 'You',
                              message: messageToSend,
                              time: DateTime.now().toString(),
                              isYou: true,
                              imageUrl: '',
                              replyTo: replyTo,
                            ),
                          );
                          _messageController.clear();
                          _replyText = '';
                          _selectedMessageForReply =
                          null;
                        });
                      }
                    },
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
