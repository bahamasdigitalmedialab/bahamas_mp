import 'dart:developer';
import 'package:bahamas_connect/components/Bahamas_modal.dart';
import 'package:bahamas_connect/components/bahamas_text_field.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/components/sizes_box.dart';
import 'package:bahamas_connect/core/routes/routes.dart';
import '../../../core/utils/app_colors.dart';
import 'package:bahamas_connect/modules/mp_team/provider/mp_team_provider.dart';
import 'package:bahamas_connect/modules/mp_team/widgets/mp_team_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:provider/provider.dart';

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
      context.read<MpTeamProvider>().fetchMpTeam();
      // context.read<ProfileProvider>().fetchProfile();
    });
  }
  @override
  Widget build(BuildContext context) {
    final mpTeamProvider = context.watch<MpTeamProvider>();
    return Scaffold(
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
                    Navigator.pushNamed(
                      context,
                      AppRoutes.addMember,
                    );
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      color: AppColors.secondaryLight,
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.add_box_outlined,
                          size: 15,
                        ),
                        wSizedBox,
                        BahamasTextWidget(
                          textAlign: TextAlign.start,
                          text: "Add Member",
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        )
                      ],
                    ),
                  ),
                )
              ],
            )),
      ),
      body:  Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: BahamasTextFormField(
              isValidator: false,
              controller: mpTeamProvider.filterKeyController,
              suffixIcon: InkWell(
                  onTap: () {
                    FocusManager.instance.primaryFocus?.unfocus();
                    mpTeamProvider.filterKeyController.clear();
                    mpTeamProvider.filterMembers("");
                  },
                  child: Icon(Icons.cancel_outlined)),

              hintText: "Search by name or email",
              prefixIcon: Icon(Icons.search),
              onChanged: (value) {
                mpTeamProvider.filterMembers(value);
              },
            ),
          ),
          Expanded(
            child: RefreshIndicator(

              onRefresh: () async {
                await mpTeamProvider.fetchMpTeam();
              },
              child: Consumer<MpTeamProvider>(
                builder: (context, mpTeamProvider, _) {
                  log('${mpTeamProvider.filteredMpTeamList?.data.docs}');
                  if (mpTeamProvider.isLoading) {
                    return Center(child: CircularProgressIndicator());
                  }
                  else if (mpTeamProvider.filteredMpTeamList?.data.docs.isNotEmpty == true) {
                    final teams = mpTeamProvider.filteredMpTeamList!.data.docs;

                    return ListView.builder(
                      itemCount: teams.length,
                      itemBuilder: (context, index) {
                        final member = teams[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4.0),
                          child: Slidable(
                            key: ValueKey(member.email + index.toString()),
                            endActionPane: ActionPane(
                              motion: const DrawerMotion(),
                              children: [
                                SlidableAction(
                                  onPressed: (value) {
                                    showDialog(
                                      context: context,
                                      barrierDismissible: false,
                                      builder: (context) => BahamasModal(
                                        title: 'Are you sure?',
                                        message:
                                        'Do you really want to permanently remove this member?',
                                        buttonText: 'Yes, Confirm',
                                        topColor: AppColors.red,
                                        iconData: Icons.delete_outlined,
                                        onButtonPressed: () {
                                          mpTeamProvider.deleteTeamMember(member.id);

                                          Navigator.pop(context);
                                        },
                                      ),
                                    );
                                    // Show delete dialog

                                  },
                                  icon: Icons.delete,
                                  label: 'Delete',
                                  backgroundColor: Colors.red,
                                  foregroundColor: Colors.white,
                                ),
                              ],
                            ),
                            child: MpTeamWidget(
                              isActivated: member.isActive,
                              title: member.name,
                              role: member.type,
                              mail: member.email,
                              memberId: member.id,
                            ),
                          ),
                        );
                      },
                    );
                  } else {
                    return Center(
                      child: Text("No team members found"),
                    );
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
