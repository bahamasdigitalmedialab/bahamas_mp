import 'dart:developer';

import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/core/utils/app_assets.dart';
import 'package:bahamas_connect/core/utils/app_colors.dart';
import 'package:bahamas_connect/main.dart' show sp;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class BlockedUserScreen extends StatefulWidget {
  const BlockedUserScreen({super.key});

  @override
  State<BlockedUserScreen> createState() => _BlockedUserScreenState();
}

class _BlockedUserScreenState extends State<BlockedUserScreen> {
  @override
  Widget build(BuildContext context) {
    final userId = sp?.getString("userId");
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Color(0xffFFFFFF),
        elevation: 1,
        shadowColor: Colors.black,
        leading: InkWell(
            onTap: () => Navigator.pop(context),
            child: Icon(Icons.arrow_back_ios_new_rounded)),
        title: BahamasTextWidget(
          text: 'Blocked Accounts',
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: Colors.black,
        ),
      ),
      body: FutureBuilder(
          future:
              FirebaseFirestore.instance.collection('users').doc(userId).get(),
          builder: (context, userSnapshot) {
            return StreamBuilder(
                stream: FirebaseFirestore.instance
                    .collection('users')
                    .doc(userId)
                    .collection('blocked')
                    .snapshots(),
                builder: (context, blockedsnapshot) {
                  if (!blockedsnapshot.hasData) {
                    return Center(
                        child: CircularProgressIndicator(
                      color: AppColors.primary,
                    ));
                  } else if (blockedsnapshot.data!.docs.isEmpty) {
                    return Center(child: Text('No blocked users found.'));
                  } else {
                    return ListView.separated(
                      padding: EdgeInsets.all(10),
                      itemCount: blockedsnapshot.data!.docs.length,
                      itemBuilder: (context, index) => FutureBuilder(
                          future: FirebaseFirestore.instance
                              .collection('users')
                              .doc(blockedsnapshot.data!.docs[index].id)
                              .get(),
                          builder: (context, snapshot) {
                            if (!snapshot.hasData ||
                                blockedsnapshot.data!.docs.isEmpty) {
                              return SizedBox();
                            }
                            log("this is blocked user Data ${blockedsnapshot.data!.docs[index].id}");
                            return ListTile(
                              leading: ClipRRect(
                                borderRadius: BorderRadius.circular(100),
                                child: CachedNetworkImage(
                                  imageUrl: snapshot.data!.data() != null ? snapshot.data!.data()!['image'] : "",
                                  height: 50,
                                  width: 50,
                                  fit: BoxFit.cover,
                                  placeholder: (context, url) => Center(
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: CircularProgressIndicator(),
                                    ),
                                  ),
                                  errorWidget: (context, url, error) =>
                                      Container(
                                    height: 50,
                                    width: 50,
                                    color: Color(0xffEAF7FB),
                                    child: Icon(
                                      Icons.person,
                                      size: 25,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                ),
                              ),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10)),
                              contentPadding:
                                  EdgeInsets.symmetric(horizontal: 5),
                              title: Text(snapshot.data!.data()!['name'] ?? "N/a"),
                              subtitle: Text(snapshot.data!.data()!['email'] ?? "N/a"),
                              trailing: Container(
                                  height: 30,
                                  width: 100,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                      border: Border.all(),
                                      borderRadius: BorderRadius.circular(5)),
                                  child: InkWell(
                                    onTap: () async {
                                      final confirm = await showDialog<bool>(
                                        context: context,
                                        builder: (context) => AlertDialog(
                                          shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(15)),
                                          backgroundColor: Colors.white,
                                          content: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Icon(Icons.abc,
                                                      size: 20,
                                                      color: Colors.white),
                                                  Container(
                                                    padding: EdgeInsets.all(20),
                                                    decoration: BoxDecoration(
                                                        shape: BoxShape.circle,
                                                        color:
                                                            AppColors.primary),
                                                    child: Image.asset(
                                                        AppAssets
                                                            .iconWarningOctagon,
                                                        height: 40,
                                                        width: 40),
                                                  ),
                                                  InkWell(
                                                    onTap: () => Navigator.pop(
                                                        context, false),
                                                    child: Icon(Icons.cancel,
                                                        size: 20,
                                                        color:
                                                            AppColors.primary),
                                                  )
                                                ],
                                              ),
                                              Text(
                                                'Are you Sure ?',
                                                textAlign: TextAlign.center,
                                                style: TextStyle(fontSize: 20),
                                              ),
                                              SizedBox(height: 10),
                                              Text(
                                                'Are you sure you want to unblock ${snapshot.data?["name"]} from your account?',
                                                textAlign: TextAlign.center,
                                                style: TextStyle(fontSize: 15),
                                              ),
                                              SizedBox(height: 10),
                                              InkWell(
                                                onTap: () => Navigator.pop(
                                                    context, true),
                                                child: Container(
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: 10,
                                                      horizontal: 30),
                                                  decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10),
                                                      color: AppColors.primary),
                                                  child: Text(
                                                    'Unblock',
                                                    style: TextStyle(
                                                        fontSize: 15,
                                                        fontWeight:
                                                            FontWeight.w700,
                                                        color: Colors.white),
                                                  ),
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                      );

                                      if (confirm == true) {
                                        await FirebaseFirestore.instance
                                            .collection('users')
                                            .doc(userId)
                                            .collection('blocked')
                                            .doc(blockedsnapshot
                                                .data!.docs[index].id)
                                            .delete();

                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                              content: Text('User unblocked')),
                                        );
                                      }
                                    },
                                    child: const Text(
                                      'Unblock',
                                      style: TextStyle(
                                          fontSize: 14, color: Colors.black),
                                    ),
                                  )),
                            );
                          }),
                      separatorBuilder: (context, index) =>
                          SizedBox(height: 10),
                    );
                  }
                });
          }),
    );
  }
}
