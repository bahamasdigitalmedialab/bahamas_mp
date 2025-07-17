import 'dart:developer';
import 'package:bahamas_connect/components/Bahamas_modal.dart';
import 'package:bahamas_connect/components/bahamas_text_field.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/components/sizes_box.dart';
import 'package:bahamas_connect/core/routes/routes.dart';
import 'package:bahamas_connect/core/utils/app_assets.dart';
import 'package:bahamas_connect/modules/home/provider/dashboard_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/services/local/local_config.dart';
import '../../../core/utils/app_colors.dart';
import 'package:bahamas_connect/modules/mp_team/provider/mp_team_provider.dart';
import 'package:bahamas_connect/modules/mp_team/widgets/mp_team_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:provider/provider.dart';

import '../../../core/utils/utils.dart';
import '../../../main.dart';

class MPTeamScreen extends StatefulWidget {
  const MPTeamScreen({super.key});

  @override
  State<MPTeamScreen> createState() => _MPTeamScreenState();
}

class _MPTeamScreenState extends State<MPTeamScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final roles = sp?.getStringList(LocalConfig.roles);
      roles!.contains("Team Manager") ? 
      context.read<MpTeamProvider>().fetchMpTeam() : null;
      final mpTeamProvider = context.read<MpTeamProvider>();
      mpTeamProvider.clearController();
      // mpTeamProvider.nameController.clear();
      // mpTeamProvider.roleController.clear();
      // mpTeamProvider.emailController.clear();
      // context.read<ProfileProvider>().fetchProfile();
    });
  }
  @override
  Widget build(BuildContext context) {
    var role = sp?.getStringList(LocalConfig.roles);
    final mpTeamProvider = context.watch<MpTeamProvider>();
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        final provider = Provider.of<DashboardProvider>(context, listen: false);
        provider.setSelectedIndex(0);

      },
      child: Scaffold(

        appBar: PreferredSize(
          preferredSize: Size.fromHeight(90),
          child: Container(
              height: 90,
              padding: EdgeInsets.only(top: 30, left: 15, right: 15),
              decoration: BoxDecoration(
                color: AppColors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.4),
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: BahamasTextWidget(
                      textAlign: TextAlign.start,
                      text: "Manage MP Team",
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      role!.contains("Team Manager") ?
                      Navigator.pushNamed(
                        context,
                        AppRoutes.addMember,
                      ) : Utils.toastMessage("You Are Not Authorised");
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        color: AppColors.secondaryLight,
                      ),
                      child: Row(
                        children: [
                          Image(image: AssetImage(AppAssets.iconAddBox), height: 22.sp, width: 22.sp,),
                          // Icon(
                          //   Icons.add_box,
                          //   size: 15,
                          // ),
                          wSizedBox,
                          BahamasTextWidget(

                            textAlign: TextAlign.start,
                            text: "Add Member",
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w600,
                          )
                        ],
                      ),
                    ),
                  )
                ],
              )),
        ),
        body:  role!.contains("Team Manager") ? Column(mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              margin: EdgeInsets.symmetric(vertical: 10),
              padding: EdgeInsets.symmetric(horizontal: 10),
                child: BahamasTextFormField(
                  isValidator: false,
                  controller: mpTeamProvider.filterKeyController,
                  suffixIcon: mpTeamProvider.filterKeyController.text != "" ? InkWell(
                      onTap: () {
                        FocusManager.instance.primaryFocus?.unfocus();
                        mpTeamProvider.filterKeyController.clear();
                        mpTeamProvider.filterMembers("");
                      },
                      child: Icon(Icons.cancel_outlined)) : SizedBox(),

                  hintText: "Search by name, email or role",
                  prefixIcon: Icon(Icons.search),
                  onChanged: (value) {
                    mpTeamProvider.filterMembers(value);
                  },
                ),
            ),
            Expanded(
              child: Consumer<MpTeamProvider>(
                builder: (context, mpTeamProvider, _) {
                  log('${mpTeamProvider.filteredMpTeamList?.data.docs}');
                  if (mpTeamProvider.isLoading) {
                    return Center(child: CircularProgressIndicator());
                  }
                  else if (mpTeamProvider.filteredMpTeamList?.data.docs.isNotEmpty == true) {
                    final teams = mpTeamProvider.filteredMpTeamList!.data.docs;

                    return RefreshIndicator(
                      onRefresh: () async {
                        role!.contains("Team Manager") ?
                        mpTeamProvider.fetchMpTeam() : Utils.toastMessage("Your Are Not Authorized");

                      },
                      child: ListView.builder(

                        itemCount: teams.length,
                        itemBuilder: (context, index) {
                          final member = teams[index];
                          return Padding(
                            padding: EdgeInsets.only(bottom: 20, ),
                            child: Slidable(

                              closeOnScroll: true,
                              key: ValueKey(member.email + index.toString()),
                              endActionPane: ActionPane(
                                extentRatio: 0.30,
                                motion: const DrawerMotion(),
                                children: [
                                  CustomSlidableAction(
                            autoClose: true,
                                      backgroundColor: Colors.red,
                                      // foregroundColor: Colors.white,
                                      onPressed:role!.contains("Team Manager") ?
                                      (value) {
                                showDialog(   context: context,
                                  barrierDismissible: false,

                                  builder: (context) => BahamasModal(

                                    title: 'Are you sure?',
                                    message:
                                    'Do you really want to permanently remove this member?',
                                    buttonText: 'Yes, Confirm',
                                    // topColor: AppColors.red,
                                    iconImage: AppAssets.delete,
                                    iconData: Icons.delete,
                                    onButtonPressed: () {
                                      mpTeamProvider.deleteTeamMember(member.id);

                                      Navigator.pop(context);
                                    },
                                  ),
                                );
                                // Show delete dialog

                              }: (val){ Utils.unAuthtoastMessage();},
                                      child: Image.asset(AppAssets.delete, height: 29.h,width: 29.h,)),
                                  // SlidableAction(
                                  //
                                  //
                                  //   onPressed:role.contains("Team Manager") ? (value) {
                                  //     showDialog(   context: context,
                                  //       barrierDismissible: false,
                                  //
                                  //       builder: (context) => BahamasModal(
                                  //
                                  //         title: 'Are you sure?',
                                  //         message:
                                  //         'Do you really want to permanently remove this member?',
                                  //         buttonText: 'Yes, Confirm',
                                  //         topColor: AppColors.red,
                                  //         iconImage: AppAssets.delete,
                                  //         iconData: Icons.delete,
                                  //         onButtonPressed: () {
                                  //           mpTeamProvider.deleteTeamMember(member.id);
                                  //
                                  //           Navigator.pop(context);
                                  //         },
                                  //       ),
                                  //     );
                                  //     // Show delete dialog
                                  //
                                  //   }: (val){ Utils.unAuthtoastMessage();},
                                  //   // icon: Icons.delete,
                                  //
                                  //   label: '',
                                  //   backgroundColor: Colors.red,
                                  //   foregroundColor: Colors.white,
                                  // ),
                                ],
                              ),
                              child: Container(
                                decoration: BoxDecoration(
                                  // color: AppColors.red
                                ),
                                // padding: EdgeInsets.symmetric(vertical: 5),
                                child: MpTeamWidget(
                                  lastLogin: member.lastLogin ,
                                  member: member,
                                  isActivated: member.isActive,
                                  title: member.name,
                                  role: member.type,
                                  mail: member.email,
                                  memberId: member.id,
                                ),
                              ),
                            ),
                          );
                        },
                      )
                    );
                  } else {
                    return RefreshIndicator(
                      onRefresh: () async {
                        await mpTeamProvider.fetchMpTeam();
                      },

                      child: Center(
                        child: ListView(
                          children: [
                            SizedBox(height: 20,),
                             Center(child: Text("No team members found")),
                            SizedBox(height: 20,),
                            ]
                        ),
                      ),
                    );
                  }

                },
              ),
            ),
          ],
        ) : Center(child: BahamasTextWidget(text: "You Are Not Authorized To Manage Team Member"),),
      ),
    );
  }
}
