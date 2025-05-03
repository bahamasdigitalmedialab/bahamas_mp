import 'package:bahamas_connect/components/Bahamas_modal.dart';
import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/components/bahamas_text_field.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/components/sizes_box.dart';
import 'package:bahamas_connect/core/routes/routes.dart';
import 'package:bahamas_connect/generated/app_colors.dart';
import 'package:bahamas_connect/modules/mp_team/provider/mp_team_provider.dart';
import 'package:bahamas_connect/modules/mp_team/widgets/mp_team_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class MPTeamScreen extends StatefulWidget {
  const MPTeamScreen({super.key});

  @override
  State<MPTeamScreen> createState() => _MPTeamScreenState();
}

class _MPTeamScreenState extends State<MPTeamScreen> {
  @override
  Widget build(BuildContext context) {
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
      body: Consumer<MpTeamProvider>(builder: (context, mpTeamProvider, child) {
        return ListView(
          children: [
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                children: [
                  BahamasTextFormField(
                    hintText: "Search by name, email or role",
                    prefixIcon: Icon(Icons.search),
                  ),
                  hSizedBox1,
                  ...List.generate(mpTeamProvider.teamList.length, (index) {
                    final item = mpTeamProvider.teamList[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4.0),
                      child: Slidable(
                        key: ValueKey(item.mail + index.toString()),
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
                                      Navigator.pop(context);
                                    },
                                  ),
                                );
                              },
                              icon: Icons.delete,
                              label: 'Delete',
                              backgroundColor: Colors.red,
                              foregroundColor: Colors.white,
                            ),
                          ],
                        ),
                        child: MpTeamWidget(
                          isActivated: item.isActivated,
                          title: item.title,
                          role: item.role,
                          mail: item.mail,
                        ),
                      ),
                    );
                  }),
                ],
              ),
            )
          ],
        );
      }),
    );
  }
}
