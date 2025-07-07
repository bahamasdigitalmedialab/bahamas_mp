import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import '../../../core/utils/app_colors.dart';
import 'package:bahamas_connect/modules/onBoarding/models/on_boarding_model.dart';
import 'package:bahamas_connect/modules/onBoarding/provider/on_boarding_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class OnBoarding extends StatelessWidget {
  const OnBoarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.white,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              flex: 2,
              child: Consumer<OnBoardingProvider>(
                  builder: (context, onBoardingProvider, child) {
                return PageView.builder(
                    controller: onBoardingProvider.pageController,
                    itemCount: onBoardingProvider.onBoarding.length,
                    onPageChanged: onBoardingProvider.onPageChange,
                    itemBuilder: (context, pageIndex) {
                      OnBoardingModel onBoardingData =
                          onBoardingProvider.onBoarding[pageIndex];
                      return Column(
                        children: [
                          Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(1000),
                                  bottomRight: Radius.circular(1000),
                                ),
                                child: Image.asset(
                                  onBoardingData.image,
                                  fit: BoxFit.cover,
                                  width: MediaQuery.of(context).size.width,
                                ),
                              ),
                              Positioned(
                                right: 16.w,
                                top: 60.h,
                                child: onBoardingProvider.currentPage != 2
                                    ? InkWell(
                                        onTap: () {
                                          onBoardingProvider.onSkip(context);
                                        },
                                        child: Container(
                                          height: 30.h,
                                          width: 70.w,
                                          // padding: EdgeInsets.symmetric(horizontal: 19.w,vertical: 6.h),
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(30.r),
                                              color: AppColors.white
                                                  .withOpacity(.3)),
                                          child: Center(
                                            child: Text("Skip",
                                                style: GoogleFonts.montserrat(
                                                    fontSize: 14.sp,
                                                    fontWeight: FontWeight.w600,
                                                    color: AppColors.white)),
                                          ),
                                        ),
                                      )
                                    : SizedBox(),
                              )
                            ],
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 15),
                            child: Column(
                              children: [
                                SizedBox(height: 30),
                                BahamasTextWidget(
                                  text: onBoardingData.heading ?? "",
                                  textAlign: TextAlign.center,
                                  fontSize: 30,
                                  height: 1.3,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.blackBlue,
                                ),
                                SizedBox(height: 10),
                                BahamasTextWidget(
                                  text: onBoardingData.title,
                                  textAlign: TextAlign.center,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.grey,
                                  height: 1.5,
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    });
              }),
            ),
            Container(
              color: AppColors.white,
              padding: const EdgeInsets.symmetric(horizontal: 30.0),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  const SizedBox(height: 20),
                  Consumer<OnBoardingProvider>(
                      builder: (context, onBoardingProvider, child) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Visibility(
                          visible: onBoardingProvider.currentPage != 2,
                          child: Container(
                            height: 64,
                            padding: EdgeInsets.symmetric(horizontal: 20),
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Row(
                              children: [
                                IconButton(
                                  onPressed: () {
                                    onBoardingProvider.onBackClicked();
                                  },
                                  icon: Padding(
                                    padding: const EdgeInsets.only(right: 30),
                                    child: Icon(
                                      Icons.arrow_back_rounded,
                                      color: AppColors.white,
                                      size: 25,
                                    ),
                                  ),
                                ),
                                BahamasTextWidget(
                                  text: "|",
                                  textAlign: TextAlign.center,
                                  fontSize: 25,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.white,
                                ),
                                IconButton(
                                  onPressed: () {
                                    onBoardingProvider.onNextClicked();
                                  },
                                  icon: Padding(
                                    padding: const EdgeInsets.only(left: 30),
                                    child: Icon(
                                      Icons.arrow_forward_rounded,
                                      color: AppColors.white,
                                      size: 25,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Visibility(
                          visible: onBoardingProvider.currentPage == 2,
                          child: BahamasButton(
                            height: 64,
                            radius: BorderRadius.circular(98),
                            width: MediaQuery.of(context).size.width - 100,
                            onTap: () {
                              onBoardingProvider.signupRedirection();
                            },
                            buttonText: "Get Started",
                          ),
                        )
                      ],
                    );
                  }),
                  SizedBox(height: MediaQuery.of(context).padding.bottom),
                ],
              ),
            )
          ],
        ));
  }
}
