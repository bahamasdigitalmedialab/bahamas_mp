import 'package:bahamas_connect/components/Bahamas_modal.dart';
import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/components/sizes_box.dart';
import 'package:bahamas_connect/core/routes/routes.dart';
import 'package:bahamas_connect/core/utils/app_assets.dart';
import 'package:bahamas_connect/core/utils/app_date_time_formatter.dart';
import 'package:bahamas_connect/modules/mp_team/provider/mp_team_add_edit_model.dart';
import 'package:bahamas_connect/modules/mp_team/provider/mp_team_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../core/services/local/local_config.dart';
import '../../../core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../components/bahamas_text_widget.dart';
import '../../../core/utils/utils.dart';
import '../../../main.dart';
import '../mp_team_list_model.dart';

class MpTeamWidget extends StatelessWidget {
  final MpTeam member;
  final bool isActivated;
  final String? title;
  final String? role;
  final String? mail;
final String memberId;
final String? lastLogin;
  final String? time;
   const MpTeamWidget(
      {super.key,
        required this.member,
      required this.isActivated,
      this.title,
      required this.memberId,
       this.lastLogin,
      this.role,
      this.mail,
      this.time});

  @override
  Widget build(BuildContext context) {
    var roles = sp?.getStringList(LocalConfig.roles);
    final mpProvider = context.watch<MpTeamProvider>();
    return Container(
      width: w,
      // margin: EdgeInsets.only(bottom: 10, top: 10),
      padding: EdgeInsets.symmetric(horizontal: 13, vertical: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
        boxShadow: [BoxShadow(blurRadius: 4, color: AppColors.shadow)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BahamasTextWidget(
                      text: title ?? "-",
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                    BahamasTextWidget(
                      text: role ?? "-",
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: AppColors.grey,
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(vertical: 2, horizontal: 10),
                decoration: BoxDecoration(
                  color: isActivated ? AppColors.green : AppColors.grey,
                  borderRadius: BorderRadius.circular(28),
                ),
                child: BahamasTextWidget(
                  text: isActivated ? "Activate" : "Deactivate",
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: AppColors.white,
                ),
              )
            ],
          ),
          hSizedBox1,
          Container(
            padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              color: isActivated ? AppColors.secondaryLight: AppColors.white,
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(5),
                  height: 30,
                  width: 30,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.white,
                  ),
                  child: Image.asset(AppAssets.iconMail, height: 17.sp, width: 17.sp,)
                  // Icon(
                  //   Icons.mail,
                  //   size: 18,
                  // ),
                ),
                wSizedBox1,
                Expanded(
                  child: BahamasTextWidget(
                    textAlign: TextAlign.start,
                    text: mail ?? "-",
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          hSizedBox1,
          lastLogin == null ? SizedBox.shrink(): RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: "Last Login : ",
                  style: GoogleFonts.montserrat(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: AppColors.black,
                      height: 1.5),
                ),
                TextSpan(
                    text: lastLogin != null ? changeDateFormatLastLogin(lastLogin) : "N/a",
                    style: GoogleFonts.montserrat(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: AppColors.grey,
                        height: 1.5)),
              ],
            ),
          ),
          hSizedBox1,
          Row(
            children: [
              Expanded(
                child: BahamasButton(
                  height: 35,
                  textSize: 12,
                  radius: BorderRadius.circular(5),
                  onTap: () {
                    roles!.contains("Team Manager") ?{
                    if (isActivated) {
                      showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (context) => BahamasModal(
                          title: 'Are you sure?',
                          message: 'Do you want to Deativate this member now?',
                          buttonText: 'Yes, Confirm',
                          topColor: AppColors.grey,

                          iconData: Icons.power_settings_new_rounded,
                          onButtonPressed: () {
                            mpProvider.memberStatusChange(memberId).then((value) {
                              mpProvider.fetchMpTeam().then((value) {
                                Future.delayed(Duration(seconds: 2));

                                Navigator.pop(context);
                              },);
                            },);


                          },
                        ),
                      )
                    }
                    else {
                      showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (context) => BahamasModal(
                          title: 'Are you sure?',
                          message:'Do you really want to Activate this member?',
                          buttonText: 'Yes, Confirm',
                          topColor: AppColors.green,
                          iconData: Icons.power_settings_new_rounded,
                          onButtonPressed: () {
                          mpProvider.memberStatusChange(memberId).then((value) {
                            mpProvider.fetchMpTeam().then((value) {
                              Future.delayed(Duration(seconds: 2));
                              Navigator.pop(context);
                              },);
                            },);


                          },
                        ),
                      )
                    }
                  } : Utils.unAuthtoastMessage();
                  },
                  buttonColor:
                      isActivated ?  AppColors.primary : AppColors.green ,
                  buttonText: isActivated ? "Deactivate" :"Activate" ,
                  fontWeight: FontWeight.w700,
                ),
              ),
              wSizedBox1,
              Expanded(
                child: BahamasButton(
                  height: 35,
                  textSize: 12,
                  radius: BorderRadius.circular(5),
                  onTap: roles!.contains("Team Manager") ?() {

                    Navigator.pushNamed(context, AppRoutes.editMember, arguments: {"model" : member});
                  } : ()=> Utils.unAuthtoastMessage(),
                  buttonText: "Edit",
                  fontWeight: FontWeight.w700,
                  textColor: AppColors.black,
                  buttonColor: AppColors.transparent,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
