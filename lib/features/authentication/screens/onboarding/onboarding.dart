import 'package:ecomm_flutter/features/authentication/controllers/onboarding_controller.dart';
import 'package:ecomm_flutter/features/authentication/screens/onboarding/widgets/onboarding_circular_button.dart';
import 'package:ecomm_flutter/features/authentication/screens/onboarding/widgets/onboarding_dot_navigation.dart';
import 'package:ecomm_flutter/features/authentication/screens/onboarding/widgets/onboarding_page.dart';
import 'package:ecomm_flutter/features/authentication/screens/onboarding/widgets/onboarding_skip.dart';
import 'package:ecomm_flutter/utils/constants/image_strings.dart';
import 'package:ecomm_flutter/utils/constants/text_string.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.isRegistered<OnboardingController>()
        ? Get.find<OnboardingController>()
        : Get.put(OnboardingController());
    return Scaffold(
      body: Stack(
        //horizontal scrollable pages
        children: [
          PageView(
            controller: controller.pageController,
            onPageChanged: controller.updatepageIndicator,
            children: const [
              OnBoradingPage(
                image: HImageStrings.onBoardingImage1,
                title: HTextStrings.onBoardingTitle1,
                subtitle: HTextStrings.onBoardingSubtitle1,
              ),
              OnBoradingPage(
                image: HImageStrings.onBoardingImage2,
                title: HTextStrings.onBoardingTitle2,
                subtitle: HTextStrings.onBoardingSubtitle2,
              ),
              OnBoradingPage(
                image: HImageStrings.onBoardingImage3,
                title: HTextStrings.onBoardingTitle3,
                subtitle: HTextStrings.onBoardingSubtitle3,
              ),
            ],
          ),
          //skip button
          OnBoardingSkip(),

          //dot navigation smooth page indicator
          OnBoardingDotNavigation(),

          //circular button
          OnBoardCircularButton(),
        ],
      ),
    );
  }
}
