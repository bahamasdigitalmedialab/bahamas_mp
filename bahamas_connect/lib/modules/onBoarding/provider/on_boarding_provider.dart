import 'package:bahamas_connect/core/routes/routes.dart';
import 'package:bahamas_connect/core/utils/app_assets.dart';
import 'package:bahamas_connect/main.dart';
import 'package:bahamas_connect/modules/onBoarding/models/on_boarding_model.dart';
import 'package:flutter/material.dart';

class OnBoardingProvider extends ChangeNotifier {
  int currentPage = 0;

  final PageController pageController = PageController();

  onPageChange(int currentPage) {
    this.currentPage = currentPage;
    notifyListeners();
  }

  signupRedirection() {
    Navigator.pushNamedAndRemoveUntil(
        navKey.currentState!.context, AppRoutes.signup, (route) => false);
  }

  onNextClicked() {
    if (currentPage != 2) {
      pageController.nextPage(
          duration: const Duration(microseconds: 300), curve: Curves.bounceIn);
    } else {
      signupRedirection();
    }
    notifyListeners();
  }

  void onSkip(BuildContext context) {
    Navigator.pushNamedAndRemoveUntil(
        context, AppRoutes.signin, (route) => false);
  }

  onBackClicked() {
    if (currentPage != 0) {
      pageController.previousPage(
          duration: const Duration(microseconds: 300), curve: Curves.bounceIn);
    } else {
      // signupRedirection();
    }
    notifyListeners();
  }

  final List<OnBoardingModel> onBoarding = [
    OnBoardingModel(
      image: AppAssets.onBoarding1,
      title:
          'Effortlessly assign roles, tasks, and permissions to your team members — all from one secure platform designed for Members of Parliament.',
      heading: 'Empower Your Parliamentary Team',
    ),
    OnBoardingModel(
      image: AppAssets.onBoarding2,
      title:
          "Define what each team member can access and do. Maintain transparency, reduce errors, and ensure accountability through smart role control.",
      heading: 'Control Access with Precision',
    ),
    OnBoardingModel(
      image: AppAssets.onBoarding3,
      title:
          "Get a clear view of activities and responsibilities within your office. Promote efficiency and build trust through transparent delegation.",
      heading: 'Transparency at Every Step',
    ),
  ];
}
