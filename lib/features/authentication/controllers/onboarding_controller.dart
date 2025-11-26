import 'package:ecomm_flutter/features/authentication/screens/login/login.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnboardingController extends GetxController {
  static OnboardingController get instance => Get.find();

  late PageController pageController;
  Rx<int> currentPageIndex = 0.obs;

  void get dotNavigationClick => null;

  @override
  void onInit() {
    super.onInit();
    pageController = PageController();
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  void updatepageIndicator(int index) {
    currentPageIndex.value = index;
  }

  void nextPage(BuildContext context) {
    if (currentPageIndex.value == 2) {
      // Navigate to login screen on last page
      Get.offAll(
        () => const LoginScreen(),
      ); // Use appropriate login screen path
    } else {
      // Move to next page
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void skipPage(BuildContext context) {
    currentPageIndex.value = 2;
    pageController.jumpToPage(2);
  }
}
