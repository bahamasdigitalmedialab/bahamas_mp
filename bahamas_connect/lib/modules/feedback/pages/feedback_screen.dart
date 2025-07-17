// import 'package:flutter/material.dart';
// import 'package:bahamas_connect/core/utils/app_assets.dart';
//
// class FeedbackScreen extends StatelessWidget {
//   const FeedbackScreen({super.key});
//
//   // Dummy event data
//   final Map<String, dynamic> eventData = const {
//     'title': 'General Event',
//     'image': AppAssets.group, // Use your asset path
//     'name': 'Event Name',
//     'location': '6391 Elgin St. Celina, Delaware 10299',
//     'description': 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nec pharetra sit vitae eros posuere. In nulla quis rhoncus Lorem ipsum dolor sit amet consectetur. Nec pharetra sit vitae eros posuere. In nulla quis rhoncus',
//     'hasLiveStream': true,
//   };
//
//   final List<Map<String, dynamic>> attendees = const [
//     {
//       'name': 'Esther Howard',
//       'designation': 'Parliament Manager',
//       'image': AppAssets.user1
//     },
//     {
//       'name': 'Esther Howard',
//       'designation': 'Parliament Manager',
//       'image':AppAssets.user1
//     },
//     {
//       'name': 'Esther Howard',
//       'designation': 'Parliament Manager',
//       'image':AppAssets.user1
//     },
//     {
//       'name': 'Esther Howard',
//       'designation': 'Parliament Manager',
//       'image': AppAssets.user1
//     },
//   ];
//
//   // Dummy feedback data
//   final List<Map<String, dynamic>> feedbacks = const [
//     {
//       'question': '1. How Would You Rate The Event Overall?',
//       'options': [
//         {'text': 'Excellent', 'percentage': 0.50}, // 50%
//         {'text': 'Good', 'percentage': 0.30},    // 30%
//         {'text': 'Average', 'percentage': 0.15},  // 15%
//         {'text': 'Poor', 'percentage': 0.05},     // 5%
//       ],
//     },
//     {
//       'question': '2. What aspects of event did you find the most?',
//       'options': [
//         {'text': 'Speaker Presentations', 'percentage': 0.50},
//         {'text': 'Networking Opportunities', 'percentage': 0.30},
//         {'text': 'Venue & Arrangements', 'percentage': 0.15},
//         {'text': 'Other (Text Box)', 'percentage': 0.05},
//       ],
//     },
//     {
//       'question': '3. What aspects of event did you find the most?',
//       'options': [
//         {'text': 'Networking Opportunities', 'percentage': 0.50},
//         {'text': 'Speaker Presentations', 'percentage': 0.30},
//         {'text': 'Venue & Arrangements', 'percentage': 0.15},
//         {'text': 'Other (Text Box)', 'percentage': 0.05},
//       ],
//     },
//   ];
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.white, // White background
//         elevation: 0, // No shadow
//         leading: IconButton( // Back button
//           icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
//           onPressed: () {
//             // TODO: Implement back button functionality
//             Navigator.pop(context);
//           },
//         ),
//         title: const Text( // Title
//           'General event details',
//           style: TextStyle(color: Colors.black),
//         ),
//         centerTitle: true, // Center the title
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Container(
//                     padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), // Padding inside the text container
//                     decoration: BoxDecoration(
//                       color: Colors.green[700],
//                       borderRadius: BorderRadius.circular(4.0),
//                     ),
//                     child: Text(
//                       eventData['title']!,
//                       style: const TextStyle(color: Colors.white, fontSize: 12), // White text color
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   SizedBox(
//                     width: double.infinity,
//                     height: 200,
//                     child: ClipRRect(
//                       borderRadius: BorderRadius.circular(8.0),
//                       child: Image.asset(
//                         eventData['image']!,
//                         fit: BoxFit.cover,
//                         errorBuilder: (context, error, stackTrace) {
//                           return Container(
//                             color: Colors.grey[300],
//                             child: const Center(
//                               child: Icon(Icons.broken_image, color: Colors.grey),
//                             ),
//                           );
//                         },
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 16),
//               Text(
//                 eventData['name']!,
//                 style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 4),
//               // Location Row
//               Row(
//                 children: [
//                   Icon(Icons.location_on_outlined, size: 16, color: Colors.grey[600]), // Location icon
//                   const SizedBox(width: 4),
//                   Expanded(
//                     child: Text(
//                       eventData['location']!, // Location text
//                       style: TextStyle(fontSize: 14, color: Colors.grey[600]),
//                     ),
//                   ),
//                   const Icon(Icons.crop_free, size: 24, color: Colors.orange), // Icon to the right of location
//                 ],
//               ),
//               Text(
//                 eventData['description']!,
//                 style: TextStyle(fontSize: 14, color: Colors.grey[800]),
//               ),
//               const SizedBox(height: 24),
//               const Text(
//                 'Attendees', // Attendees title
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 12),
//               Column(
//                 children: attendees.map((attendee) =>
//                     AttendeeListItem(attendee: attendee)).toList(),
//               ),
//               const SizedBox(height: 24),
//               const Text(
//                 'Feedbacks',
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 12),
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: feedbacks.map((feedback) =>
//                     FeedbackQuestionWidget(feedback: feedback)).toList(),
//               ),
//               const SizedBox(height: 24),
//               ElevatedButton(
//                 onPressed: () {
//                 },
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.white,
//                   foregroundColor: Colors.black,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8.0),
//                     side: BorderSide(color: Colors.black)
//                   ),
//                   padding: const EdgeInsets.symmetric(vertical: 16.0),
//                   minimumSize: const Size(double.infinity, 50),
//                 ),
//                 child: const Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Icon(Icons.download_outlined, size: 20,color: Colors.black,),
//                     SizedBox(width: 8),
//                     Text(
//                       'Download Feedback', // Button text
//                       style: TextStyle(fontSize: 16),
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 24),
//
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// class AttendeeListItem extends StatelessWidget {
//   final Map<String, dynamic> attendee;
//
//   const AttendeeListItem({required this.attendee, super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Padding(
//           padding: const EdgeInsets.symmetric(vertical: 8.0), // Vertical space between items
//           child: Row(
//             children: [
//               CircleAvatar(
//                 radius: 24,
//                 backgroundImage: AssetImage(attendee['image']!),
//                 onBackgroundImageError: (exception, stackTrace) {
//                   debugPrint('Error loading attendee image: ${attendee['image']}');
//                 },
//               ),
//               const SizedBox(width: 16),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       attendee['name']!, // Attendee name
//                       style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                     ),
//                     const SizedBox(height: 2),
//                     Text(
//                       attendee['designation']!, // Attendee designation
//                       style: TextStyle(fontSize: 14, color: Colors.grey[700]),
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(width: 16),
//               const Icon(Icons.check_circle, color: Colors.orange), // Checked icon
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }
// class FeedbackQuestionWidget extends StatelessWidget {
//   final Map<String, dynamic> feedback;
//
//   const FeedbackQuestionWidget({required this.feedback, super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 20.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             feedback['question']!,
//             style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 10),
//           Column(
//             children: feedback['options'].map<Widget>((option) {
//               return FeedbackOptionWidget(option: option);
//             }).toList(),
//           ),
//         ],
//       ),
//     );
//   }
// }
// class FeedbackOptionWidget extends StatelessWidget {
//   final Map<String, dynamic> option;
//
//   const FeedbackOptionWidget({required this.option, super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final double percentage = option['percentage']!;
//     final String percentageText = '${(percentage * 100).toInt()}%';
//
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4.0),
//       child: Row(
//         children: [
//           // Option Text
//           SizedBox(
//             width: 120,
//             child: Text(
//               option['text']!,
//               style: const TextStyle(fontSize: 14),
//               overflow: TextOverflow.ellipsis,
//             ),
//           ),
//           const SizedBox(width: 16),
//           Expanded(
//             child: LinearProgressIndicator(
//               value: percentage,
//               backgroundColor: Colors.grey[300],
//               color: Colors.orange,
//               minHeight: 8,
//               borderRadius: BorderRadius.circular(4),
//             ),
//           ),
//           const SizedBox(width: 16),
//           Text(
//             percentageText,
//             style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
//           ),
//         ],
//       ),
//     );
//   }
// }