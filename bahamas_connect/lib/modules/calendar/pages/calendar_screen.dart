// import 'package:bahamas_connect/modules/feedback/pages/feedback_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:bahamas_connect/core/utils/app_assets.dart';
// import '../../general_event_details/pages/general_event_details.dart';
//
// class EventCalendarPage extends StatefulWidget {
//   const EventCalendarPage({super.key});
//
//   @override
//   State<EventCalendarPage> createState() => _EventCalendarPageState();
// }
//
// class _EventCalendarPageState extends State<EventCalendarPage> with SingleTickerProviderStateMixin {
//   late TabController _tabController;
//
//   final List<Map<String, dynamic>> todayEvents = [
//     {
//       'title': 'Special Event',
//       'image': AppAssets.group,
//       'name': 'Today\'s Event 1',
//       'location': '123 Today St. City, State 12345',
//       'description': 'Details for today\'s event.',
//       'hasLiveStream': true,
//     },
//     {
//       'title': 'General Event',
//       'image': AppAssets.group,
//       'name': 'Today\'s Event 1',
//       'location': '123 Today St. City, State 12345',
//       'description': 'Details for today\'s event.',
//       'hasLiveStream': false,
//     },
//   ];
//
//   final List<Map<String, dynamic>> upcomingEvents = [
//     {
//       'title': 'Special Event',
//       'image': AppAssets.group,
//       'name': 'Upcoming Event 2',
//       'location': '789 Future Blvd. City, State 11223',
//       'description': 'More details for another upcoming event.',
//       'hasLiveStream': true,
//     },
//     {
//       'title': 'General Event',
//       'image': AppAssets.group,
//       'name': 'Upcoming Event 1',
//       'location': '456 Upcoming Ave. City, State 67890',
//       'description': 'Details for an upcoming event.',
//       'hasLiveStream': false,
//     },
//   ];
//
//   final List<Map<String, dynamic>> completedEvents = [
//     {
//       'title': 'Past Event',
//       'image': AppAssets.group,
//       'name': 'Completed Event 1',
//       'location': '789 Completed St. City, State 12345',
//       'description': 'Details about the completed event.',
//       'hasLiveStream': false,
//     },
//     {
//       'title': 'Archived Event',
//       'image': AppAssets.group, // Use your asset path
//       'name': 'Completed Event 2',
//       'location': '321 History Ln. City, State 54321',
//       'description': 'Another past event\'s details.',
//       'hasLiveStream': false,
//     },
//   ];
//
//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: 3, vsync: this);
//   }
//
//   @override
//   void dispose() {
//     _tabController.dispose();
//     super.dispose();
//   }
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
//             // Handle back button press
//           },
//         ),
//         title: const Text(
//           'Calendar',
//           style: TextStyle(color: Colors.black),
//         ),
//         centerTitle: true,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.add_box_outlined, color: Colors.black),
//             onPressed: () {
//               // Handle add button press
//             },
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(24.0),
//             child: Container(
//               height: 368,
//               decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: BorderRadius.circular(8.0)),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Padding(
//                     padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Icon(Icons.arrow_back_ios, size: 16),
//                         Text(
//                           'June 2021',
//                           style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                         ),
//                         Icon(Icons.arrow_forward_ios, size: 16),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(height: 16),
//                   const Padding(
//                     // Padding for Weekday headers
//                     padding: EdgeInsets.symmetric(horizontal: 16.0),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceAround,
//                       children: [
//                         Text('SUN', style: TextStyle(fontSize: 12, color: Colors.grey)),
//                         Text('MON', style: TextStyle(fontSize: 12, color: Colors.grey)),
//                         Text('TUE', style: TextStyle(fontSize: 12, color: Colors.grey)),
//                         Text('WED', style: TextStyle(fontSize: 12, color: Colors.grey)),
//                         Text('THU', style: TextStyle(fontSize: 12, color: Colors.grey)),
//                         Text('FRI', style: TextStyle(fontSize: 12, color: Colors.grey)),
//                         Text('SAT', style: TextStyle(fontSize: 12, color: Colors.grey)),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   Expanded(
//                     child: Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 16.0),
//                       child: GridView.builder(
//                         shrinkWrap: true,
//                         physics: const NeverScrollableScrollPhysics(),
//                         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                           crossAxisCount: 7,
//                           childAspectRatio: 1.0,
//                           crossAxisSpacing: 4.0,
//                           mainAxisSpacing: 4.0,
//                         ),
//                         itemCount: 30,
//                         itemBuilder: (context, index) {
//                           final day = index + 1;
//                           final isSelectedDay = day == 7;
//                           return Container(
//                             decoration: isSelectedDay
//                                 ? BoxDecoration(
//                                     color: Colors.orange,
//                                     shape: BoxShape.circle,
//                                   )
//                                 : null,
//                             alignment: Alignment.center,
//                             child: Text(
//                               '$day',
//                               style: TextStyle(
//                                 color: isSelectedDay ? Colors.white : Colors.black,
//                                 fontWeight: isSelectedDay ? FontWeight.bold : FontWeight.normal,
//                               ),
//                             ),
//                           );
//                         },
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           Container(
//             color: Colors.white,
//             child: TabBar(
//               controller: _tabController,
//               indicatorColor: Colors.orange,
//               labelColor: Colors.black,
//               unselectedLabelColor: Colors.grey,
//               labelStyle: const TextStyle(fontWeight: FontWeight.bold),
//               unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.normal),
//               tabs: [
//                 const Tab(text: 'Today\'s Event'),
//                 const Tab(text: 'Upcoming'),
//                 const Tab(text: 'Completed'),
//               ],
//             ),
//           ),
//           Expanded(
//             child: TabBarView(
//               controller: _tabController,
//               children: [
//                 buildEventList(todayEvents, tabContext: 'today'),
//                 buildEventList(upcomingEvents, tabContext: 'upcoming'),
//                 buildEventList(completedEvents, tabContext: 'completed'),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget buildEventList(List<Map<String, dynamic>> eventList, {required String tabContext}) {
//     return ListView.builder(
//       padding: const EdgeInsets.all(16.0),
//       itemCount: eventList.length,
//       itemBuilder: (context, index) {
//         final event = eventList[index];
//         return EventCard(event: event, tabContext: tabContext);
//       },
//     );
//   }
// }
//
// class EventCard extends StatelessWidget {
//   final Map<String, dynamic> event;
//   final String tabContext;
//
//   const EventCard({required this.event, required this.tabContext, super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final bool showReviewButton = tabContext == 'completed';
//
//     return Card(
//       margin: const EdgeInsets.only(bottom: 16.0),
//       elevation: 2.0,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(8.0),
//       ),
//       clipBehavior: Clip.antiAlias,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(top: 16.0, left: 16.0, right: 16.0), // Adjust padding as needed
//                 child: Container(
//                   padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                   decoration: BoxDecoration(
//                     color: Colors.green[700],
//                     borderRadius: BorderRadius.circular(4.0),
//                   ),
//                   child: Text(
//                     event['title']!,
//                     style: const TextStyle(color: Colors.white, fontSize: 12),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 8),
//               GestureDetector(
//                 onTap: () {
//                   Navigator.push(context, MaterialPageRoute(builder: (context) => FeedbackScreen()));
//                 },
//                 child: SizedBox(
//                   width: double.infinity,
//                   height: 180,
//                   child: Image.asset(
//                     event['image']!,
//                     fit: BoxFit.cover,
//                     errorBuilder: (context, error, stackTrace) {
//                       return Container(
//                         color: Colors.grey[300],
//                         child: Center(
//                           child: Icon(Icons.broken_image, color: Colors.grey[600]),
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Event Name
//                 Text(
//                   event['name']!,
//                   style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                 ),
//                 const SizedBox(height: 4),
//                 // Location
//                 Row(
//                   children: [
//                     Icon(Icons.location_on_outlined, size: 16, color: Colors.grey[600]),
//                     const SizedBox(width: 4),
//                     Expanded(
//                       child: Text(
//                         event['location']!,
//                         style: TextStyle(fontSize: 14, color: Colors.grey[600]),
//                       ),
//                     ),
//                     const Icon(Icons.crop_free, size: 24, color: Colors.orange),
//                   ],
//                 ),
//                 const SizedBox(height: 8),
//                 // Description
//                 Text(
//                   event['description']!,
//                   style: TextStyle(fontSize: 14, color: Colors.grey[800]),
//                   maxLines: 2,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//                 const SizedBox(height: 16),
//                 if (showReviewButton)
//                   Center(
//                     child: ElevatedButton(
//                       onPressed: () {
//                       //  Navigator.push(context, MaterialPageRoute(builder: (context) => ReviewPage()));
//                       },
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.grey.shade700,
//                         foregroundColor: Colors.white,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(8.0),
//                         ),
//                         fixedSize: Size(435, 40),
//                         padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 12.0), // Adjust padding
//                       ),
//                       child: const Text(
//                         'Review',
//                         style: TextStyle(fontSize: 15),
//                       ),
//                     ),
//                   )
//                 else
//                   Row(
//                     children: [
//                       if (event['hasLiveStream']!)
//                         Expanded(
//                           child: ElevatedButton(
//                             onPressed: () {},
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: Colors.red,
//                               foregroundColor: Colors.white,
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(8.0),
//                               ),
//                               padding: const EdgeInsets.symmetric(vertical: 12.0),
//                             ),
//                             child: const Text('Live Stream'),
//                           ),
//                         ),
//                       if (event['hasLiveStream']!) const SizedBox(width: 12),
//                       Expanded(
//                           child: ElevatedButton(
//                         onPressed: () {
//                           showDialog(
//                             context: context,
//                             builder: (BuildContext context) {
//                               return AlertDialog(
//                                 title: Stack(
//                                   children: [
//                                     Column(
//                                       mainAxisSize: MainAxisSize.min,
//                                       children: [
//                                         Row(
//                                           mainAxisAlignment: MainAxisAlignment.center,
//                                           children: [
//                                             Text(
//                                               'RSVP Confirmation?',
//                                               style: TextStyle(fontSize: 19),
//                                             ),
//                                           ],
//                                         ),
//                                         SizedBox(
//                                           height: 10,
//                                         ),
//                                         Center(
//                                           child: Text(
//                                             'Do you required in  RSVP .',
//                                             style: TextStyle(fontSize: 16, color: Colors.grey.shade700),
//                                           ),
//                                         ),
//                                         SizedBox(
//                                           height: 10,
//                                         ),
//                                         Text(
//                                           "(Yes/No)",
//                                           style: TextStyle(color: Colors.black, fontSize: 17),
//                                         )
//                                       ],
//                                     ),
//                                     Positioned(
//                                       top: 0,
//                                       right: 0,
//                                       child: CircleAvatar(
//                                         radius: 14,
//                                         backgroundColor: Color(0XFF00778B),
//                                         child: IconButton(
//                                           icon: Icon(
//                                             Icons.close,
//                                             color: Colors.white,
//                                             size: 14,
//                                           ),
//                                           onPressed: () {
//                                             Navigator.of(context).pop();
//                                           },
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                                 actions: <Widget>[
//                                   Center(
//                                     child: TextButton(
//                                       onPressed: () {
//                                         Navigator.push(context, MaterialPageRoute(builder: (context) => GeneralEventDetails()));
//                                       },
//                                       style: TextButton.styleFrom(
//                                         backgroundColor: Color(0XFF00778B),
//                                         foregroundColor: Colors.white,
//                                         padding: const EdgeInsets.symmetric(
//                                           horizontal: 24.0,
//                                           vertical: 12.0,
//                                         ),
//                                         shape: RoundedRectangleBorder(
//                                           borderRadius: BorderRadius.circular(25.0),
//                                         ),
//                                         fixedSize: Size(150, 30),
//                                       ),
//                                       child: const Text('Yes'),
//                                     ),
//                                   ),
//                                 ],
//                                 actionsAlignment: MainAxisAlignment.center,
//                               );
//                             },
//                           );
//                         },
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: const Color(0xFF00778B),
//                           foregroundColor: Colors.white,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(8.0),
//                           ),
//                           padding: const EdgeInsets.symmetric(vertical: 12.0),
//                         ),
//                         child: const Text('RSVP'),
//                       )),
//                     ],
//                   ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
