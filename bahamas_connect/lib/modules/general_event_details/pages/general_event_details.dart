// import 'package:flutter/material.dart';
// import 'package:bahamas_connect/core/utils/app_assets.dart';
//
// class GeneralEventDetails extends StatelessWidget {
//   const GeneralEventDetails({super.key});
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
//   // Dummy attendees data
//   final List<Map<String, dynamic>> attendees = const [
//     {
//       'name': 'Esther Howard',
//       'designation': 'Parliament Manager',
//       'image': AppAssets.user1
//     },
//     {
//       'name': 'Esther Howard',
//       'designation': 'Parliament Manager',
//       'image':  AppAssets.user1
//     },
//     {
//       'name': 'Esther Howard',
//       'designation': 'Parliament Manager',
//       'image': AppAssets.user1
//     },
//     {
//       'name': 'Esther Howard',
//       'designation': 'Parliament Manager',
//       'image':  AppAssets.user1
//     },
//   ];
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         leading: IconButton(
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
//                     padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                     decoration: BoxDecoration(
//                       color: Colors.green[700],
//                       borderRadius: BorderRadius.circular(4.0),
//                     ),
//                     child: Text(
//                       eventData['title']!,
//                       style: const TextStyle(color: Colors.white, fontSize: 12),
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
//               const SizedBox(height: 8), // Space below location
//               // Description Text
//               Text(
//                 eventData['description']!, // Description text
//                 style: TextStyle(fontSize: 14, color: Colors.grey[800]),
//               ),
//
//               const SizedBox(height: 24),
//
//               const Text(
//                 'Attendees', // Attendees title
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 12),
//               Column(
//                 children: attendees.map((attendee) => AttendeeListItem(attendee: attendee)).toList(),
//               ),
//
//               const SizedBox(height: 24),
//
//               if (eventData['hasLiveStream']!)
//                 ElevatedButton(
//                   onPressed: () {
//                     // TODO: Implement Join Live Stream functionality
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Color(0XFFFF0000),
//                     foregroundColor: Colors.white,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(25.0),
//                     ),
//                     padding: const EdgeInsets.symmetric(vertical: 16.0),
//                     minimumSize: const Size(double.infinity, 50),
//                   ),
//                   child: const Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Icon(Icons.videocam_outlined, size: 20),
//                       SizedBox(width: 8),
//                       Text(
//                         'Join Live Stream',
//                         style: TextStyle(fontSize: 16),
//                       ),
//                     ],
//                   ),
//                 ),
//               const SizedBox(height: 16),
//
//               ElevatedButton(
//                 onPressed: () {
//
//                 },
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.white,
//                   foregroundColor: Colors.black,
//                   side: BorderSide(color: Colors.grey.shade300),
//                   shape: RoundedRectangleBorder( // Rounded corners
//                     borderRadius: BorderRadius.circular(8.0),
//                   ),
//                   padding: const EdgeInsets.symmetric(vertical: 16.0),
//                   minimumSize: const Size(double.infinity, 50),
//                   elevation: 0,
//                 ),
//                 child: const Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Icon(Icons.download_outlined, size: 20),
//                     SizedBox(width: 8),
//                     Text(
//                       'Download RSVP List',
//                       style: TextStyle(fontSize: 16),
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 8),
//               Center(
//                 child: Text(
//                   'Download the RSVP list in Excel format.', // Bottom text
//                   style: TextStyle(fontSize: 12, color: Colors.grey[600]),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
// class AttendeeListItem extends StatelessWidget {
//   final Map<String, dynamic> attendee;
//
//   const AttendeeListItem({required this.attendee, super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8.0),
//       child: Row(
//         children: [
//           // Profile Image (Circle Avatar)
//           CircleAvatar(
//             radius: 24,
//             backgroundImage: AssetImage(attendee['image']!),
//             onBackgroundImageError: (exception, stackTrace) {
//               debugPrint('Error loading attendee image: ${attendee['image']}');
//             },
//           ),
//           const SizedBox(width: 16),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   attendee['name']!,
//                   style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                 ),
//                 const SizedBox(height: 2),
//                 Text(
//                   attendee['designation']!,
//                   style: TextStyle(fontSize: 14, color: Colors.grey[700]),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(width: 16),
//           const Icon(Icons.check_circle, color: Colors.orange),
//         ],
//       ),
//     );
//   }
// }