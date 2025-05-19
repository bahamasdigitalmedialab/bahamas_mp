import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/components/sizes_box.dart';
import 'package:bahamas_connect/core/routes/routes.dart';
import 'package:flutter/material.dart';
import '../../../core/utils/app_colors.dart';

class AccountSuccessfullyScreen extends StatefulWidget {
  const AccountSuccessfullyScreen({super.key});

  @override
  State<AccountSuccessfullyScreen> createState() =>
      _AccountSuccessfullyScreenState();
}

class _AccountSuccessfullyScreenState extends State<AccountSuccessfullyScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 100,
                width: 100,
                decoration: BoxDecoration(
                    color: AppColors.brightGreen, shape: BoxShape.circle),
                child: Icon(
                  Icons.check_rounded,
                  color: AppColors.white,
                  size: 60,
                ),
              ),
              hSizedBox2,
              BahamasTextWidget(
                text: "Your account has been successfully created ",
                fontSize: 32,
                fontWeight: FontWeight.w600,
              ),
              hSizedBox1,
              BahamasTextWidget(
                text:
                    "Please Wait for the Admin Approval, When Approved you will receive an mail on your registered mail",
                fontSize: 15,
                fontWeight: FontWeight.w400,
                color: AppColors.grey,
              ),
              hSizedBox3,
              BahamasButton(
                height: 64,
                radius: BorderRadius.circular(98),
                width: MediaQuery.of(context).size.width,
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    AppRoutes.signin,
                  );
                },
                buttonText: "Continue",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
