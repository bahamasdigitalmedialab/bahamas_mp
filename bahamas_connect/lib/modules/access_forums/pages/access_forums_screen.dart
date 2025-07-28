import 'dart:developer';

import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_text_field.dart';
import 'package:bahamas_connect/components/sizes_box.dart';
import 'package:bahamas_connect/modules/access_forums/provider/access_forums_provider.dart';
import 'package:bahamas_connect/modules/access_forums/widgets/access_forums_widget.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../core/utils/app_date_time_formatter.dart';

class AccessForumsScreen extends StatefulWidget {
  const AccessForumsScreen({super.key});

  @override
  State<AccessForumsScreen> createState() => _AccessForumsScreenState();
}

class _AccessForumsScreenState extends State<AccessForumsScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final accessForumProvider = Provider.of<AccessForumsProvider>(context, listen: false);
      await accessForumProvider.fetchForum(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: "Access Forums"),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        child: Consumer<AccessForumsProvider>(builder: (context, accessForumsProvider, child) {
          // log('${accessForumsProvider.filteredForumList?.data.docs.length}');
          final accessForums = accessForumsProvider.filteredForumListModel?.data;

         return accessForumsProvider.isLoading ? Center(child:  CircularProgressIndicator(),): RefreshIndicator(
           onRefresh: () {
             return accessForumsProvider.fetchForum(context);
           },
           child: Column(
             children: [
               SizedBox(
                 // height:100,
                 child: BahamasTextFormField(
// validator: null,
                 controller: accessForumsProvider.queryController,
                 isValidator: false,
                   onChanged: (value) {

                     accessForumsProvider.filterForums(value);
                   },
                   hintText: "Search",
                   prefixIcon: Icon(Icons.search),
                   suffixIcon: accessForumsProvider.queryController.text != "" ? InkWell(
                       onTap: () {
                         FocusManager.instance.primaryFocus?.unfocus();
accessForumsProvider.queryController.clear();
                         accessForumsProvider.filterForums("");
                       },
                       child: Icon(Icons.cancel_outlined)) : SizedBox(),
                 ),
               ),
               hSizedBox1,
               accessForums?.docs?.isEmpty ?? true  ? Expanded(child: SingleChildScrollView(child: Center(child: Text("No Forums Found"),))) :

               Expanded(
                 child: ListView.builder(itemCount: accessForums?.docs?.length,
                   physics: AlwaysScrollableScrollPhysics(),
                   itemBuilder: (context, index) {
                   final forumdata = accessForums?.docs?[index];
                   dateformator(String dateTime) {
                     DateTime parsed = DateTime.parse(forumdata?.lastCheckedAt ?? DateTime.now().toString());
                     String formattedTime = DateFormat('d MMM, yyyy hh:mm a')
                         .format(parsed.toLocal());
                     log(formattedTime);
                     return formattedTime;
                   }
                   return AccessForumsWidget(
                     id: forumdata!.id,
                     image: forumdata.image,
                     time: forumdata.lastCheckedAt==null   ? "No Data":changeDateFormatLocalHr(forumdata.lastCheckedAt ),
                     newThreadsNumber: "${forumdata.newThreadCount}",
                     commentsNumber:"${forumdata.totalComments}" ,
                     membersNumber: "${forumdata.totalMembers}",
                     threadsNumber: "${forumdata.totalThreads}",
                     title: forumdata.name,
                     category: forumdata.categoryId.name,
                   );
                 },),
               )

               // AccessForumsWidget(
               //   title: "Education",
               // ),
               // AccessForumsWidget(
               //   title: "Roads",
               // ),
               // AccessForumsWidget(
               //   title: "Infrastructure",
               // ),
             ],
           ),
         );
        },)

      ),
    );
  }
}
