import 'package:ecomm_flutter/features/authentication/controllers/onboarding_controller.dart';
import 'package:ecomm_flutter/utils/constants/sizes.dart';
import 'package:ecomm_flutter/utils/device/device_utility.dart';
import 'package:flutter/material.dart';

class OnBoardingSkip extends StatelessWidget {
  const OnBoardingSkip({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: HDeviceUtility.getAppBarHeight(),
      right: HSizes.defaultSpace,
      child: TextButton(
        onPressed: () => OnboardingController.instance,
        child: Text('Skip'),
      ),
    );
  }
}
