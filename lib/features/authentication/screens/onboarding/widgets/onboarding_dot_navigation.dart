import 'package:ecomm_flutter/features/authentication/controllers/onboarding_controller.dart';
import 'package:ecomm_flutter/utils/constants/sizes.dart';
import 'package:ecomm_flutter/utils/device/device_utility.dart';
import 'package:ecomm_flutter/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:ecomm_flutter/utils/constants/colors.dart';

class OnBoardingDotNavigation extends StatelessWidget {
  const OnBoardingDotNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = OnboardingController.instance;
    final dark = HHelperFunctions.isDarkModeEnabled(context);
    return Positioned(
      bottom: HDeviceUtility.getBottomNavBarHeight(context) + 25,
      left: HSizes.defaultSpace,

      child: SmoothPageIndicator(
        controller: controller.pageController,
        onDotClicked: (index) => controller.dotNavigationClick,
        count: 3,
        effect: ExpandingDotsEffect(
          activeDotColor: dark
              ? HColors.backgroundLight
              : HColors.backgroundDark,
          dotHeight: 6,
        ),
      ),
    );
  }
}
