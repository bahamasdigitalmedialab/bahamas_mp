import 'dart:async';
import 'dart:io';

import 'package:audio_waveforms/audio_waveforms.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/core/services/repository/fileupload_repo.dart';
import 'package:bahamas_connect/core/utils/app_assets.dart';
import 'package:bahamas_connect/core/utils/app_colors.dart';
import 'package:bahamas_connect/main.dart';
import 'package:bahamas_connect/modules/file_upload/provider/file_upload_provider.dart';
import 'package:bahamas_connect/modules/massage/models/chat_model.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:media_kit/media_kit.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:record/record.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/message_model.dart';
import '../provider/chat_provider.dart';
import 'package:swipe_to/swipe_to.dart';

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

class _ChatScreenState extends State<ChatScreen> with WidgetsBindingObserver {
  final _recorder = AudioRecorder(); // not Record()  String? _audioPath;
  bool _isRecording = false;
  String? _audioPath; // ✅ Add this line
  bool _isLockedRecording = false;
  Offset _longPressStartOffset = Offset.zero;

  final Map<String, Player> _audioPlayers = {};
  final Map<String, bool> _isPlayingMap = {};
  late TextEditingController _messageController;
  XFile? _pickedImage;
  final fileUploadProvider =
      Provider.of<FileUploadProvider>(navKey.currentContext!, listen: false);
  late final RecorderController _recorderController;
  Timer? _recordingTimer;
  Duration _recordingDuration = Duration.zero;
  Future<void> _startRecording() async {
    final micPermission = await Permission.microphone.request();
    if (!micPermission.isGranted) return;

    final dir = await getTemporaryDirectory();
    final path =
        '${dir.path}/${DateTime.now().millisecondsSinceEpoch}.aac'; // ✅ Save with .aac

    await _recorderController.record(path: path);

    await _recorder.start(
      const RecordConfig(encoder: AudioEncoder.aacLc), // ✅ Use AAC encoder
      path: path,
    );
    setState(() {
      _isRecording = true;
      _audioPath = path;
      _recordingDuration = Duration.zero;
    });

    _recordingTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        _recordingDuration += const Duration(seconds: 1);
      });
    });
  }

  Future<File?> _stopRecording() async {
    await _recorderController.stop(); // stops waveform
    final path = await _recorder.stop(); // stops actual audio
    _recordingTimer?.cancel();
    print('this path from audio ' + path!);
    setState(() {
      _isRecording = false;
    });

    if (path != null && path.isNotEmpty) {
      return File(path);
    }
    return null;
  }

  @override
  void initState() {
    final provider = Provider.of<ChatProvider>(context, listen: false);
    provider.updateUserStatus(true);
    super.initState();
    Permission.microphone.request();
    _messageController = TextEditingController();
    _recorderController = RecorderController();
    WidgetsBinding.instance.addObserver(this);
    // ..updateFrequency = const Duration(milliseconds: 100);
  }
  @override
  void dispose() {
    final provider = Provider.of<ChatProvider>(context);
    provider.updateUserStatus(false);// Mark as offline when screen closes
    WidgetsBinding.instance.removeObserver(this);
    _messageController.dispose();
    super.dispose();
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return "$minutes:$seconds";
  }

  Widget _buildWaveformRecorderBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.black87,
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Icon(_isLockedRecording ? Icons.lock : Icons.mic,
                color: Colors.white),
            const SizedBox(width: 10),
            Text(
              _formatDuration(_recordingDuration),
              style: const TextStyle(color: Colors.white),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: AudioWaveforms(
                enableGesture: false,
                size: const Size(double.infinity, 40),
                recorderController: _recorderController,
                waveStyle: const WaveStyle(
                  waveColor: Colors.tealAccent,
                  extendWaveform: true,
                ),
              ),
            ),
            if (!_isLockedRecording)
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Row(
                  children: [
                    const Icon(Icons.arrow_upward,
                        color: Colors.white70, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      "Slide up to lock",
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                  ],
                ),
              ),
            if (_isLockedRecording)
              IconButton(
                icon: Icon(Icons.stop, color: Colors.redAccent),
                onPressed: () async {
                  final recordedFile = await _stopRecording();
                  await _handleRecordedFile(recordedFile);
                  setState(() {
                    _isLockedRecording = false;
                  });
                },
              ),
          ],
        ),
      ),
    );
  }

  File? _pendingMediaFile;
  String? _pendingMediaType; // "image" or "video"
  Future<Directory?> getOrCreateDownloadSubdirectory() async {
    Directory? baseDir;
    try {
      if (Platform.isAndroid) {
        if (!await Permission.manageExternalStorage.request().isGranted) {
          return null;
        }
        baseDir = Directory('/storage/emulated/0/Download');
      } else if (Platform.isIOS) {
        baseDir = await getApplicationDocumentsDirectory();
      }
      if (baseDir == null) return null;
      final Directory targetDir = Directory(baseDir.path);
      if (!await targetDir.exists()) {
        await targetDir.create(recursive: true);
      } else {}

      return targetDir;
    } catch (e) {
      return null;
    }
  }

  Future<void> _handleRecordedFile(File? recordedFile) async {
    print("🎤 Handling recorded file...");

    if (recordedFile != null && recordedFile.existsSync()) {
      try {
        final baseDir = await getOrCreateDownloadSubdirectory();

        final fileName =
            'recording_${DateTime.now().millisecondsSinceEpoch}.aac';

        final savedFilePath = '${baseDir!.path}/$fileName';
        final savedFile = await recordedFile.copy(savedFilePath);

        print("✅ Audio saved at: $savedFilePath");

        setState(() {
          _pendingMediaFile = savedFile;

          fileUploadProvider.setSelectedFile(File(savedFile.path));

          _pendingMediaType = 'audio';
        });

        // Optional: Play it immediately for user confirmation
        final previewPlayer = Player();
        await previewPlayer.open(Media('file://${savedFile.path}'));
        await previewPlayer.play();

        previewPlayer.streams.completed.listen((_) {
          previewPlayer.dispose();
        });
      } catch (e) {
        print("❌ Error while saving recording: $e");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("❌ Failed to handle recording")),
        );
      }
    } else {
      print("❌ No recorded file found");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("❌ No recording found")),
      );
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    SharedPreferences.getInstance().then((prefs) async {
      final blockedByMe = await FirebaseFirestore.instance
          .collection('users')
          .doc(widget.senderId)
          .collection('blocked')
          .doc(widget.receiverId)
          .get();

      final blockedMe = await FirebaseFirestore.instance
          .collection('users')
          .doc(widget.receiverId)
          .collection('blocked')
          .doc(widget.senderId)
          .get();
      if (!mounted) return;
      setState(() {
        iBlockedUser = blockedByMe.exists;
        iAmBlocked = blockedMe.exists;
      });
    });
  }

  // @override
  // void dispose() {
  //   _messageController.dispose();
  //   super.dispose();
  // }

  bool iBlockedUser = false;
  bool iAmBlocked = false;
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
    if (messageText.isEmpty &&
        (_pickedImage == null) &&
        _pendingMediaType == null) return;

    final data = {
      "senderId": widget.senderId,
      "receiverId": widget.receiverId,
      "message": messageText,
      "timestamp": DateTime.now().millisecondsSinceEpoch,
      "isRead": false,
      "type": "text"
    };
    if (provider.selectedMessageId != null) {
      data['replyId'] = provider.selectedMessageId!;
    }
    if (_pickedImage != null) {
      fileUploadProvider.setSelectedFile(File(_pickedImage!.path));
    }
    if (_pendingMediaType != null && _pendingMediaType == 'audio') {
      await fileUploadProvider.uploadSelectedFile("audio");
      data['type'] = 'audio';
      data['message'] = '';
      data['attachment'] = fileUploadProvider.uploadedFile!.url;
    } else if (fileUploadProvider.selectedFile != null) {
      await fileUploadProvider.uploadSelectedFile("image");
      data['type'] = 'image';
      data['message'] = '';
      data['attachment'] = fileUploadProvider.uploadedFile!.url;
    } else {
      data['type'] = 'text';
      data['message'] = messageText;
      data['attachment'] = '';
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
    provider.scrollController.animateTo(
        provider.scrollController.position.maxScrollExtent,
        duration: Duration(milliseconds: 100),
        curve: Curves.easeIn);
    provider.onClearReply();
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

  Widget _buildMessage(ChatMessage message, ChatProvider provider) {
    final isMe = message.senderId == widget.senderId;
    final formattedTime =
        formatMessageTime(message.timestamp.millisecondsSinceEpoch);

    return Dismissible(
      key: ValueKey(message.id),
      direction: DismissDirection.startToEnd,
      confirmDismiss: (details) async {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AlertDialog(
                  content: Column(
                    children: <Widget>[
                      GestureDetector(
                        onTap: () {
                          Navigator.of(context).pop();
                          provider.onClickReply(message.id);
                        },
                        child: Row(
                          children: [
                            Image.asset(
                              AppAssets.replyIcon,
                              width: 24,
                              height: 24,
                            ),
                            SizedBox(width: 8),
                            Text('Reply', style: TextStyle(fontSize: 19)),
                          ],
                        ),
                      ),
                      SizedBox(height: 16),
                      isMe ? GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                          showDeleteDialog(
                              message.id); // handle the reply logic
                        },
                        child: Row(
                          children: [
                            Image.asset(
                              AppAssets.warningIcon,
                              height: 23.5,
                              width: 24.5,
                            ),
                            SizedBox(width: 8),
                            Text(
                              'Delete',
                              style: TextStyle(
                                fontSize: 19,
                                color: Color(0XFFC08B2C),
                              ),
                            ),
                          ],
                        ),
                      ) : SizedBox.shrink(),
                    ],
                  ),
                ),
              ],
            );
          },
        );
        return false;
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 10.0),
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
                    if (message.replyId != null)
                      Container(
                        margin: EdgeInsets.only(bottom: 5),
                        padding: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                            color: Color.fromARGB(255, 254, 246, 241),
                            borderRadius: BorderRadius.circular(10)),
                        child: Row(mainAxisSize: MainAxisSize.min, children: [
                          StreamBuilder(
                            stream: FirebaseFirestore.instance
                                .collection('chats')
                                .doc(widget.chatId)
                                .collection('messages')
                                .doc(message.replyId)
                                .snapshots(),
                            builder: (context, snapshot) => snapshot.hasData && snapshot.data!.data() != null
                                ? snapshot.data!.data()!['type'] == 'image'
                                    ? ClipRRect(
                                        borderRadius: BorderRadius.circular(5),
                                        child: CachedNetworkImage(
                                          imageUrl: snapshot.data!
                                                  .data()!['attachment'] ??
                                              '',
                                          height: 35,
                                          width: 35,
                                          fit: BoxFit.cover,
                                          errorWidget: (context, url, error) =>
                                              Container(
                                            height: 35,
                                            width: 35,
                                            color: Color.fromARGB(
                                                255, 254, 246, 241),
                                            child: Icon(
                                              Icons.image_not_supported,
                                              size: 15,
                                              color: Color.fromARGB(
                                                  255, 255, 180, 137),
                                            ),
                                          ),
                                          placeholder: (context, url) => Center(
                                            child: Padding(
                                                padding: EdgeInsets.all(8),
                                                child:
                                                    CircularProgressIndicator()),
                                          ),
                                        ),
                                      )
                                    : snapshot.data!.data()!['type'] == 'audio'
                                        ? Expanded(child: Text('Audio File'))
                                        : Expanded(
                                            child: Text(
                                              snapshot.data!.data()!['message'],
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          )
                                : SizedBox(),
                          ),
                          Spacer(),
                        ]),
                      ),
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
                    if (message.type == MessageType.audio)
                      _buildAudioMessageWidget(message.imageUrl!, provider),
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
                        // Image.asset(
                        //   AppAssets.checkIcon,
                        //   height: 16.0,
                        //   width: 16.0,
                        //   color:Color(0XFF00778B)
                        //       // : Color(0XFF00778B),
                        // ),
                        message.isRead ? Image.asset(AppAssets.checkIcon, height: 16, ) :Icon(Icons.check, size: 14, )  ,

                        // Icon(
                        //   Icons.check,
                        //   size: 16.0,
                        //   color: Colors.black54,
                        // ),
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

  Widget _buildAudioMessageWidget(String url, ChatProvider provider) {
    _audioPlayers.putIfAbsent(url, () => Player());
    _isPlayingMap.putIfAbsent(url, () => false);
    final player = _audioPlayers[url]!;

    return StatefulBuilder(
      builder: (context, setState) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: Icon(
                _isPlayingMap[url]! ? Icons.pause : Icons.play_arrow,
                color: Colors.black,
              ),
              onPressed: () async {
                if (_isPlayingMap[url]!) {
                  await player.pause();
                  setState(() => _isPlayingMap[url] = false);
                } else {
                  await player.stop();
                  await player.open(Media(url));
                  await player.play();
                  setState(() => _isPlayingMap[url] = true);

                  player.streams.completed.listen((_) {
                    setState(() => _isPlayingMap[url] = false);
                  });
                }
              },
            ),
            const SizedBox(width: 4),
            Text("Audio"),
            const SizedBox(width: 12),
            IconButton(
              icon: Icon(Icons.download, color: Colors.black87),
              onPressed: () async {
                await provider.downloadFile(context, url);
              },
            ),
          ],
        );
      },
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
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(40),
                  child: CachedNetworkImage(
                    imageUrl: widget.receiverAvatar,
                    height: 40,
                    width: 40,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Center(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: CircularProgressIndicator(),
                      ),
                    ),
                    errorWidget: (context, url, error) => Container(
                      height: 40,
                      width: 40,
                      color: Color(0xffEAF7FB),
                      child: Icon(
                        Icons.person,
                        size: 20,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: Container(
                    height: 10,
                    width: 10,
                    decoration: BoxDecoration(
                        border: Border.all(width: 1, color: Colors.white),
                        color: Colors.green,
                        shape: BoxShape.circle),
                  ),
                )
              ],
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
          PopupMenuButton<String>(
            color: Colors.white,
            icon: Icon(
              Icons.more_horiz,
              // color: context.themeColors.white.setOpacity(0.5),
            ),
            onSelected: (value) async {
              if (value == 'block') {
                await FirebaseFirestore.instance
                    .collection('users')
                    .doc(widget.senderId)
                    .collection('blocked')
                    .doc(widget.receiverId)
                    .set({'blockedAt': Timestamp.now()});
                setState(() {
                  iBlockedUser = true;
                });
              } else if (value == 'unblock') {
                await FirebaseFirestore.instance
                    .collection('users')
                    .doc(widget.senderId)
                    .collection('blocked')
                    .doc(widget.receiverId)
                    .delete();
                setState(() {
                  iBlockedUser = false;
                });
              } else if (value == 'info') {
                final confirm = await showDialog<bool>(
                  context: context,
                  builder: (context) => FutureBuilder(
                      future: FirebaseFirestore.instance
                          .collection('users')
                          .doc(widget.receiverId)
                          .get(),
                      builder: (context, snapshot) {
                        if (!snapshot.hasData) {
                          return AlertDialog(
                            backgroundColor: AppColors.white,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                CircularProgressIndicator(
                                    color: AppColors.primary),
                              ],
                            ),
                          );
                        }
                        return AlertDialog(
                          contentPadding: EdgeInsets.all(15),
                          insetPadding: EdgeInsets.zero,
                          backgroundColor: AppColors.white,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                          content: Column(
                            mainAxisSize: MainAxisSize.min,
                            spacing: 10,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(100),
                                child: CachedNetworkImage(
                                  imageUrl: snapshot.data!.data()!["image"],
                                  height: 100,
                                  width: 100,
                                  fit: BoxFit.cover,
                                  errorWidget: (context, url, error) =>
                                      Container(
                                    height: 100,
                                    width: 100,
                                    color: Color(0xffEAF7FB),
                                    child: Icon(
                                      Icons.person,
                                      size: 50,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                  placeholder: (context, url) => Center(
                                    child: Padding(
                                        padding: EdgeInsets.all(8),
                                        child: CircularProgressIndicator()),
                                  ),
                                ),
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  BahamasTextWidget(
                                    text: 'Name:',
                                    fontSize: 18,
                                  ),
                                  SizedBox(width: 20),
                                  BahamasTextWidget(
                                    text: '${snapshot.data!.data()!["name"]}',
                                    fontSize: 15,
                                  ),
                                ],
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  BahamasTextWidget(
                                    text: 'Email:',
                                    fontSize: 18,
                                  ),
                                  SizedBox(width: 20),
                                  BahamasTextWidget(
                                    text: '${snapshot.data!.data()!["email"]}',
                                    fontSize: 15,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      }),
                );
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'info',
                child: Row(
                  children: [
                    Icon(
                      Icons.info_outline,
                      size: 20,
                    ),
                    SizedBox(width: 10),
                    Text('Info'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: iBlockedUser ? 'unblock' : 'block',
                child: Row(
                  children: [
                    Icon(
                      Icons.warning_amber,
                      size: 20,
                      color: Color(0xffC08B2C),
                    ),
                    SizedBox(width: 10),
                    Text(
                      iBlockedUser ? 'Unblock' : 'Block',
                      style: TextStyle(
                        color: Color(0xffC08B2C),
                      ),
                    ),
                  ],
                ),
              ),
            ],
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
                      controller: chatProvider.scrollController,
                      itemCount: messages.length,
                      itemBuilder: (context, index) {
                        return _buildMessage(messages[index], chatProvider);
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
                    child: iBlockedUser
                        ? Padding(
                            padding: const EdgeInsets.all(16),
                            child: Text(
                              "You blocked this user.",
                              style: TextStyle(color: Colors.red, fontSize: 14),
                            ),
                          )
                        : iAmBlocked
                            ? Padding(
                                padding: const EdgeInsets.all(16),
                                child: Text(
                                  "You are blocked.",
                                  style: TextStyle(
                                      color: Colors.red, fontSize: 14),
                                ),
                              )
                            : Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (_isRecording) _buildWaveformRecorderBar(),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Container(
                                          decoration: BoxDecoration(
                                              color: Colors.grey[300],
                                              borderRadius:
                                                  BorderRadius.circular(15)),
                                          child: Column(
                                            children: [
                                              if (chatProvider
                                                      .selectedMessageId !=
                                                  null)
                                                Container(
                                                  margin: EdgeInsets.all(5),
                                                  padding: EdgeInsets.all(5),
                                                  decoration: BoxDecoration(
                                                      color: Colors.grey[100],
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10)),
                                                  child: Row(
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      children: [
                                                        StreamBuilder(
                                                          stream: FirebaseFirestore
                                                              .instance
                                                              .collection(
                                                                  'chats')
                                                              .doc(
                                                                  widget.chatId)
                                                              .collection(
                                                                  'messages')
                                                              .doc(chatProvider
                                                                  .selectedMessageId)
                                                              .snapshots(),
                                                          builder: (context, snapshot) => snapshot
                                                                  .hasData
                                                              ? snapshot.data!.data()![
                                                                          'type'] ==
                                                                      'image'
                                                                  ? ClipRRect(
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              5),
                                                                      child:
                                                                          CachedNetworkImage(
                                                                        imageUrl: snapshot
                                                                            .data!
                                                                            .data()!['attachment'],
                                                                        height:
                                                                            35,
                                                                        width:
                                                                            35,
                                                                        fit: BoxFit
                                                                            .cover,
                                                                        errorWidget: (context,
                                                                                url,
                                                                                error) =>
                                                                            Container(
                                                                          height:
                                                                              35,
                                                                          width:
                                                                              35,
                                                                          color:
                                                                              Color(0xffEAF7FB),
                                                                          child:
                                                                              Icon(
                                                                            Icons.image_not_supported,
                                                                            size:
                                                                                15,
                                                                            color:
                                                                                AppColors.primary,
                                                                          ),
                                                                        ),
                                                                        placeholder:
                                                                            (context, url) =>
                                                                                Center(
                                                                          child: Padding(
                                                                              padding: EdgeInsets.all(8),
                                                                              child: CircularProgressIndicator()),
                                                                        ),
                                                                      ),
                                                                    )
                                                                  : snapshot.data!.data()![
                                                                              'type'] ==
                                                                          'audio'
                                                                      ? Expanded(
                                                                          child:
                                                                              Text('Audio File'))
                                                                      : Expanded(
                                                                          child:
                                                                              Text(
                                                                            snapshot.data!.data()!['message'],
                                                                            maxLines:
                                                                                2,
                                                                            overflow:
                                                                                TextOverflow.ellipsis,
                                                                          ),
                                                                        )
                                                              : SizedBox(),
                                                        ),
                                                        Spacer(),
                                                        InkWell(
                                                          onTap: chatProvider
                                                              .onClearReply,
                                                          child: Icon(
                                                            Icons.cancel,
                                                            size: 15,
                                                          ),
                                                        )
                                                      ]),
                                                ),
                                              TextField(
                                                controller: _messageController,
                                                minLines: 1,
                                                maxLines: 5,
                                                enabled:
                                                    _pendingMediaFile == null &&
                                                        _pickedImage == null &&
                                                        !_isRecording,
                                                onChanged: (value) =>
                                                    setState(() {}),
                                                decoration: InputDecoration(
                                                  hintText: 'Type a message',
                                                  filled: true,
                                                  enabled:
                                                      _pickedImage == null ||
                                                          _pickedImage!
                                                              .path.isEmpty,
                                                  fillColor: Colors.grey[300],
                                                  border: OutlineInputBorder(
                                                    borderSide: BorderSide.none,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            15),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 8),
                                      _pendingMediaFile != null
                                          ? Stack(
                                              children: [
                                                IconButton(
                                                  icon: Icon(Icons.audio_file),
                                                  style: IconButton.styleFrom(
                                                      backgroundColor:
                                                          Colors.grey[300]),
                                                  onPressed: null,
                                                ),
                                                Positioned(
                                                    top: 0,
                                                    right: 0,
                                                    child: InkWell(
                                                      onTap: () {
                                                        setState(() {
                                                          _pendingMediaFile =
                                                              null;
                                                          _pendingMediaType =
                                                              "";
                                                          _messageController
                                                              .clear();
                                                          _pickedImage = null;
                                                        });
                                                      },
                                                      child: Icon(
                                                        Icons.cancel,
                                                        size: 15,
                                                      ),
                                                    ))
                                              ],
                                            )
                                          : IconButton(
                                              icon: Icon(
                                                  Icons.camera_alt_outlined),
                                              onPressed: _pickImage,
                                            ),
                                      GestureDetector(
                                        onLongPressStart: (details) async {
                                          _longPressStartOffset =
                                              details.globalPosition;
                                          await _startRecording();
                                          setState(() {
                                            _isRecording = true;
                                            _isLockedRecording = false;
                                          });
                                        },
                                        onLongPressMoveUpdate: (details) {
                                          final dragDistance =
                                              details.globalPosition.dy -
                                                  _longPressStartOffset.dy;
                                          if (dragDistance < -60 &&
                                              !_isLockedRecording) {
                                            // Slide up → lock
                                            setState(() {
                                              _isLockedRecording = true;
                                            });
                                          }
                                        },
                                        onLongPressEnd: (_) async {
                                          if (!_isLockedRecording) {
                                            final recordedFile =
                                                await _stopRecording();
                                            await _handleRecordedFile(
                                                recordedFile);
                                          }
                                        },
                                        onTap: () async {
                                          if (_messageController.text
                                                  .trim()
                                                  .isEmpty &&
                                              _pendingMediaFile == null &&
                                              _pickedImage == null) {
                                            final overlay = Overlay.of(context);
                                            final entry = OverlayEntry(
                                              builder: (context) => Positioned(
                                                bottom: 100,
                                                left: MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    0.2,
                                                right: MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    0.2,
                                                child: Material(
                                                  color: Colors.transparent,
                                                  child: Container(
                                                    padding: EdgeInsets.all(10),
                                                    decoration: BoxDecoration(
                                                      color: Colors.grey,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              25),
                                                    ),
                                                    child: Text(
                                                        'Press and hold to record audio.',
                                                        textAlign:
                                                            TextAlign.center,
                                                        style: TextStyle(
                                                            fontSize: 12,
                                                            color:
                                                                Colors.white)),
                                                  ),
                                                ),
                                              ),
                                            );
                                            overlay.insert(entry);
                                            Future.delayed(Duration(seconds: 2))
                                                .then((_) => entry.remove());
                                          } else if (_isLockedRecording) {
                                            final recordedFile =
                                                await _stopRecording();
                                            await _handleRecordedFile(
                                                recordedFile);
                                            setState(() {
                                              _isLockedRecording = false;
                                            });
                                          } else {
                                            _sendMessage(context);
                                            setState(() {
                                              _pendingMediaFile = null;
                                              _pendingMediaType = null;
                                              _messageController.clear();
                                            });
                                          }
                                        },
                                        child: Container(
                                          width: 48,
                                          height: 48,
                                          child: AnimatedSwitcher(
                                            duration: const Duration(
                                                milliseconds: 300),
                                            transitionBuilder: (Widget child,
                                                Animation<double> animation) {
                                              return ScaleTransition(
                                                  scale: animation,
                                                  child: child);
                                            },
                                            child: _isLoading
                                                ? CircularProgressIndicator(
                                                    strokeWidth: 2,
                                                    color:
                                                        Colors.deepOrangeAccent,
                                                    constraints: BoxConstraints(
                                                        minWidth: 25,
                                                        minHeight: 25),
                                                  )
                                                : _isLockedRecording
                                                    ? Icon(
                                                        Icons.lock,
                                                        key: const ValueKey(
                                                            "lock"),
                                                      )
                                                    : Icon(
                                                        (_messageController.text
                                                                    .trim()
                                                                    .isNotEmpty ||
                                                                _pendingMediaFile !=
                                                                    null ||
                                                                _pickedImage !=
                                                                    null)
                                                            ? Icons.send
                                                            : Icons
                                                                .keyboard_voice_outlined,
                                                        key: ValueKey(
                                                          (_messageController
                                                                      .text
                                                                      .trim()
                                                                      .isNotEmpty ||
                                                                  _pendingMediaFile !=
                                                                      null)
                                                              ? "send"
                                                              : "mic",
                                                        ),
                                                      ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                  );
                },
              ),
              SizedBox(height: MediaQuery.of(context).padding.bottom)
            ],
          );
        },
      ),
    );
  }
}
