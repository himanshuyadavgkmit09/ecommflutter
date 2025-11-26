import 'package:ecomm_flutter/utils/constants/colors.dart';
import 'package:ecomm_flutter/utils/constants/image_strings.dart';
import 'package:ecomm_flutter/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class SocialButtons extends StatelessWidget {
  const SocialButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: HColors.grey),
            borderRadius: BorderRadius.circular(100),
          ),

          child: IconButton(
            onPressed: () {},
            icon: const Image(
              image: AssetImage(HImageStrings.googleLogo),
              width: HSizes.iconSizeMedium,
              height: HSizes.iconSizeMedium,
            ),
          ),
        ),
        const SizedBox(width: HSizes.spaceBetweenItemes),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: HColors.grey),
            borderRadius: BorderRadius.circular(100),
          ),

          child: IconButton(
            onPressed: () {},
            icon: const Image(
              image: AssetImage(HImageStrings.facebookLogo),
              width: HSizes.iconSizeMedium,
              height: HSizes.iconSizeMedium,
            ),
          ),
        ),
      ],
    );
  }
}
