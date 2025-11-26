import 'package:ecomm_flutter/features/authentication/controllers/onboarding_controller.dart';
import 'package:ecomm_flutter/utils/constants/sizes.dart';
import 'package:ecomm_flutter/utils/device/device_utility.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class OnBoardCircularButton extends StatelessWidget {
  const OnBoardCircularButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: HSizes.defaultSpace,
      bottom: HDeviceUtility.getBottomNavBarHeight(context),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(shape: CircleBorder()),
        onPressed: () => OnboardingController.instance.nextPage(context),
        child: Icon(Iconsax.arrow_right_3),
      ),
    );
  }
}
