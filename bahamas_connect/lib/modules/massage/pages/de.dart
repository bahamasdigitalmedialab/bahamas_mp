//  import 'dart:developer';
// import 'dart:io';
//
// import 'package:bahamas_connect/core/services/local/local_config.dart';
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:provider/provider.dart';
// import '../../../core/utils/app_assets.dart';
// import '../../../main.dart';
// import '../models/message_model.dart';
// import '../provider/chat_provider.dart'; // keep your assets
//
// class ChatScreen extends StatefulWidget {
//   final String chatId;
//   final String senderId;
//   final String receiverId;
//   final String receiverName;
//   final String receiverAvatar;
//
//   ChatScreen({
//     super.key,
//     required this.chatId,
//     required this.senderId,
//     required this.receiverId,
//     required this.receiverName,
//     required this.receiverAvatar,
//   });
//
//   @override
//   _ChatScreenState createState() => _ChatScreenState();
// }
//
// class _ChatScreenState extends State<ChatScreen> {
//   final TextEditingController _messageController = TextEditingController();
//   ChatMessage? _selectedMessageForDeletion;
//   ChatMessage? _selectedMessageForReply;
//   String _replyText = '';
//
//   @override
//   void dispose() {
//     _messageController.dispose();
//     super.dispose();
//   }
//   bool _isImageSelected = false;
//   XFile? _pickedImage;
//   Future<void> _pickImage() async {
//     final status = await Permission.storage.request();
//     final XFile? pickedImage = await ImagePicker().pickImage(source: ImageSource.gallery);
//     if (pickedImage != null) {
//       setState(() {
//         _pickedImage = pickedImage;
//       });
//       log("this is picked imaged address ==> ${_pickedImage?.path}");
//     }
//   }
//   void _sendMessage() async {
//
//     final chatProvider = Provider.of<ChatProvider>(context, listen: false);
//     final senderId = sp?.getString(LocalConfig.userId);
//
//     if (_messageController.text.isNotEmpty || _pickedImage != null) {
//       String messageText = _messageController.text;
//
//       // Prepare message data
//       final messageData = {
//         'senderId': senderId,
//         'receiverId': widget.receiverId,
//         'message': messageText,
//         'isRead': false,
//         'timestamp': DateTime.now().millisecondsSinceEpoch,
//       };
//
//       if (_pickedImage != null) {
//
//         final imageUrl = await chatProvider.uploadImageToFirebase(_pickedImage!);
//         log("picked image in ==> ${_pickedImage?.path} and image url is ==> $imageUrl");
//
//         messageData['type'] = 'image';
//         messageData['imageUrl'] = imageUrl;
//       } else {
//         messageData['type'] = 'text';
//         messageData['imageUrl'] = '';
//       }
// log("this is message data $messageData");
//       // Send message
//       await chatProvider.sendMessage(widget.chatId, messageData);
//
//       // Clear inputs
//       _messageController.clear();
//       setState(() {
//         _pickedImage = null;
//       });
//
//       FocusManager.instance.primaryFocus?.unfocus();
//     }
//   }
// @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       // final chatProvider = Provider.of<ChatProvider>(context,listen: false);
//       // chatProvider.markMessagesAsRead(widget.chatId,widget.senderId);
//     },);
//   }
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     double responsiveSize(double size) => size * (screenWidth / 375);
//
//     return Scaffold(
//       appBar: AppBar(
//         automaticallyImplyLeading: false,
//         backgroundColor: Colors.white,
//         leading: GestureDetector(
//           onTap: () => Navigator.pop(context),
//           child: Icon(Icons.arrow_back_ios_new_rounded),
//         ),
//         title: Row(
//           mainAxisAlignment: MainAxisAlignment.start,
//           children: [
//             CircleAvatar(
//               radius: responsiveSize(20),
//               backgroundImage: NetworkImage(widget.receiverAvatar),
//               child: Align(
//                 alignment: Alignment.bottomRight,
//                 child: Container(
//                   width: responsiveSize(10),
//                   height: responsiveSize(10),
//                   decoration: BoxDecoration(
//                     color: Colors.green,
//                     shape: BoxShape.circle,
//                     border: Border.all(color: Colors.white, width: 1),
//                   ),
//                 ),
//               ),
//             ),
//             SizedBox(width: responsiveSize(8)),
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   widget.receiverName,
//                   style: TextStyle(fontSize: 16, color: Colors.black, fontWeight: FontWeight.bold),
//                 ),
//                 Text('Online', style: TextStyle(fontSize: 14)),
//               ],
//             )
//           ],
//         ),
//         actions: [
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Icon(Icons.menu, color: Colors.black),
//           )
//         ],
//       ),
//       body: Column(
//         children: [
//           Center(
//             child: Container(
//               decoration: BoxDecoration(
//                 color: Colors.grey.shade300,
//                 borderRadius: BorderRadius.circular(7),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Text('Today'),
//               ),
//             ),
//           ),
//           Expanded(
//             child: StreamBuilder<QuerySnapshot>(
//               stream: Provider.of<ChatProvider>(context).getMessages(widget.chatId),
//               builder: (context, snapshot) {
//                 if (!snapshot.hasData) {
//                   return Center(child: CircularProgressIndicator());
//                 }
//
//                 final messages = snapshot.data!.docs.map((doc) {
//                   return ChatMessage.fromMap(doc.data() as Map<String, dynamic>, doc.id);
//                 }).toList();
//
//                 return ListView.builder(
//                   itemCount: messages.length,
//                   itemBuilder: (context, index) {
//                     final message = messages[index];
//                     return _buildChatMessage(message, context);
//                   },
//                 );
//               },
//             ),
//           ),
//           _buildMessageInput(),
//           SizedBox(height: 20.w,)
//         ],
//       ),
//     );
//   }
//   Widget _buildChatMessage(ChatMessage message, BuildContext context) {
//     final isSelectedForDeletion = _selectedMessageForDeletion == message;
//     final isBeingRepliedTo = _selectedMessageForReply == message;
//     final chatProvider = Provider.of<ChatProvider>(context, listen: false);
//
//     return Dismissible(
//       key: ValueKey(message.id),
//       direction: DismissDirection.startToEnd,
//       confirmDismiss: (direction) async {
//         // Keep existing logic
//       },
//       background: Icon(Icons.menu, color: Colors.grey),
//       child: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: Align(
//           alignment: message.isYou ? Alignment.centerRight : Alignment.centerLeft,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Container(
//                 width: 250,
//                 padding: EdgeInsets.all(12.0),
//                 decoration: BoxDecoration(
//                   color: message.isYou ? Colors.red.shade50 : Colors.blue.shade50,
//                   borderRadius: message.isYou
//                       ? BorderRadius.only(
//                     topLeft: Radius.circular(8.0),
//                     bottomLeft: Radius.circular(8.0),
//                     bottomRight: Radius.circular(8.0),
//                   )
//                       : BorderRadius.only(
//                     topRight: Radius.circular(8.0),
//                     bottomLeft: Radius.circular(8.0),
//                     bottomRight: Radius.circular(8.0),
//                   ),
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     if (message.type == 'image')
//                       CachedNetworkImage(
//                         imageUrl: message.imageUrl,
//                         placeholder: (context, url) => CircularProgressIndicator(),
//                         errorWidget: (context, url, error) => Icon(Icons.error),
//                         fit: BoxFit.cover,
//                       ),
//                     if (message.type == 'text')
//                       Text(
//                         message.message,
//                         maxLines: null,
//                         style: TextStyle(fontSize: 16, color: Colors.black, fontWeight: FontWeight.w500),
//                       ),
//                     SizedBox(height: 6.0),
//                     Align(
//                       alignment: Alignment.bottomRight,
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.end,
//                         mainAxisSize: MainAxisSize.min,
//                         children: <Widget>[
//                           Text(
//                             message.time,
//                             style: TextStyle(fontSize: 12.0, color: Colors.black54),
//                           ),
//                           SizedBox(width: 4.0),
//                           Icon(
//                             Icons.check,
//                             size: 16.0,
//                             color: Colors.black54,
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//   Widget _buildChatMessage(ChatMessage message, BuildContext context) {
//     final isSelectedForDeletion = _selectedMessageForDeletion == message;
//     final isBeingRepliedTo = _selectedMessageForReply == message;
//     final chatProvider = Provider.of<ChatProvider>(context, listen: false);
//
//     return Dismissible(
//       key: ValueKey(message.id),
//       direction: DismissDirection.startToEnd,
//       confirmDismiss: (direction) async {
//         if (direction == DismissDirection.startToEnd) {
//           showDialog(
//             context: context,
//             builder: (_) => AlertDialog(
//               content: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   ListTile(
//                     leading: Icon(Icons.reply),
//                     title: Text("Reply"),
//                     onTap: () {
//                       setState(() {
//                         _selectedMessageForReply = message;
//                         _replyText = '';
//                       });
//                       Navigator.pop(context);
//                     },
//                   ),
//                   ListTile(
//                     leading: Icon(Icons.info_outline),
//                     title: Text("Info"),
//                     onTap: Navigator.of(context).pop,
//                   ),
//                   ListTile(
//                     leading: Icon(Icons.block, color: Colors.orange),
//                     title: Text("Block", style: TextStyle(color: Colors.orange)),
//                     onTap: () {
//                       showDialog(
//                         context: context,
//                         builder: (_) => AlertDialog(
//                           title: Column(
//                             children: [
//                               Image.asset(AppAssets.block),
//                               Text("Are you sure?", style: TextStyle(fontWeight: FontWeight.bold)),
//                             ],
//                           ),
//                           content: Text("Are you sure you want to block this person?"),
//                           actions: [
//                             TextButton(
//                               onPressed: Navigator.of(context).pop,
//                               child: Text("Yes, Confirm", style: TextStyle(color: Color(0xFF00778B))),
//                             )
//                           ],
//                         ),
//                       );
//                     },
//                   ),
//                   // ListTile(
//                   //   leading: Icon(Icons.delete, color: Colors.orange),
//                   //   title: Text("Delete", style: TextStyle(color: Colors.orange)),
//                   //   onTap: () {
//                   //     showDialog(
//                   //       context: context,
//                   //       builder: (_) => AlertDialog(
//                   //         title: Column(
//                   //           children: [
//                   //             Image.asset(AppAssets.block),
//                   //             Text("Are you sure?", style: TextStyle(fontWeight: FontWeight.bold)),
//                   //           ],
//                   //         ),
//                   //         content: Text("Are you sure you want to Delete this Message?"),
//                   //         actions: [
//                   //           TextButton(
//                   //             onPressed : (){
//                   //               chatProvider.deleteMessage(widget.chatId, message.id);
//                   //             },
//                   //
//                   //             child: Text("Yes, Confirm", style: TextStyle(color: Color(0xFF00778B))),
//                   //           )
//                   //         ],
//                   //       ),
//                   //     );
//                   //   },
//                   // ),
//                 ],
//               ),
//             ),
//           );
//         }
//         return null;
//       },
//       background: Icon(Icons.menu, color: Colors.grey),
//       child: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: Align(
//           alignment: message.isYou ? Alignment.centerRight : Alignment.centerLeft,
//           // alignment:  Alignment.centerLeft,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               // if (!message.isYou)
//               //   Padding(
//               //     padding: const EdgeInsets.only(bottom: 4.0),
//               //     child: CircleAvatar(
//               //       backgroundColor: Colors.white,
//               //       radius: 20,
//               //     ),
//               //   ),
//               Container(
//                 width: 250,
//                 padding: EdgeInsets.all(12.0),
//                 decoration: BoxDecoration(
//                   color: message.isYou ? Colors.red.shade100 : Colors.blue.shade100,
//                   // isSelectedForDeletion
//                   //     ? Colors.red.shade100
//                   //     : (isBeingRepliedTo ? Colors.blue.shade100 : Colors.white),
//                   borderRadius: message.isYou ? BorderRadius.only(
//                     // topRight: Radius.circular(8.0),
//                     topLeft: Radius.circular(8.0),
//                     bottomLeft: Radius.circular(8.0),
//                     bottomRight: Radius.circular(8.0),
//                   ) : BorderRadius.only(
//                     topRight: Radius.circular(8.0),
//
//                     bottomLeft: Radius.circular(8.0),
//                     bottomRight: Radius.circular(8.0),
//                   ),
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       message.message,
//                       maxLines: null,
//                       style: TextStyle(fontSize: 16, color: Colors.black, fontWeight: FontWeight.w500, ),
//                     ),
//                     SizedBox(height: 6.0),
//
//                     Align(
//                       alignment: Alignment.bottomRight,
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.end,
//                         mainAxisSize: MainAxisSize.min,
//                         children: <Widget>[
//                           Text(
//                             message.time,
//                             style: TextStyle(fontSize: 12.0, color: Colors.black54),
//                           ),
//                           SizedBox(width: 4.0),
//                           Icon(
//                             Icons.check,
//                             size: 16.0,
//                             color: Colors.black54,
//                           ),
//                         ],
//                       ),
//                     ),
//
//                     // SizedBox(height: 4.0),
//
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildMessageInput() {
//     return Consumer<ChatProvider>(builder: (context, value, child) {
//       return Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           if (_selectedMessageForReply != null)
//             Container(
//               padding: EdgeInsets.all(8.0),
//               margin: EdgeInsets.only(bottom: 8.0),
//               decoration: BoxDecoration(
//                 color: Colors.grey[200],
//                 borderRadius: BorderRadius.circular(8.0),
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'Replying to ${_selectedMessageForReply!.sender}:',
//                     style: TextStyle(fontWeight: FontWeight.bold),
//                   ),
//                   Text(
//                     _selectedMessageForReply!.message,
//                     style: TextStyle(fontStyle: FontStyle.italic),
//                   ),
//                   GestureDetector(
//                     onTap: () {
//                       setState(() {
//                         _selectedMessageForReply = null;
//                         _messageController.text = _replyText;
//                       });
//                     },
//                     child: Padding(
//                       padding: const EdgeInsets.only(top: 8.0),
//                       child: Text(
//                         'Cancel',
//                         style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
//                       ),
//                     ),
//                   )
//                 ],
//               ),
//             ),
//           if (_pickedImage != null)
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 8.0),
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(12),
//                 child: Image.file(
//                   File(_pickedImage!.path),
//                   height: 150,
//                   width: double.infinity,
//                   fit: BoxFit.cover,
//                 ),
//               ),
//             ),
//           Padding(
//             padding: const EdgeInsets.all(14.0),
//             child: Row(
//               children: <Widget>[
//                 Icon(Icons.add),
//                 SizedBox(width: 9),
//                 Expanded(
//                   child: TextField(
//                     controller: _messageController,
//                     onChanged: (text) {
//                       setState(() {
//                         _replyText = text;
//                       });
//                     },
//                     decoration: InputDecoration(
//                       hintText: 'Type a message',
//                       border: OutlineInputBorder(borderSide: BorderSide.none),
//                       filled: true,
//                       fillColor: Colors.grey.shade300,
//                     ),
//                   ),
//                 ),
//                 IconButton(icon: Icon(Icons.camera_alt_outlined), onPressed: () {
//                   _pickImage();
//                 }),
//                 if (_messageController.text.isEmpty&&   _pickedImage == null)
//                   IconButton(icon: Icon(Icons.keyboard_voice_outlined), onPressed: () {})
//                 else
//                   Container(
//                     decoration: BoxDecoration(
//                       color: Colors.deepOrangeAccent,
//                       borderRadius: BorderRadius.circular(8.0),
//                     ),
//                     child: IconButton(
//                       icon: Icon(Icons.send, color: Colors.white),
//                       onPressed: () => _sendMessage(),
//                     ),
//                   ),
//               ],
//             ),
//           ),
//         ],
//       );
//     },
//
//     );
//   }
// }