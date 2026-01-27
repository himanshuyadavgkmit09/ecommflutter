import 'package:ecomm_flutter/common/widgets/app_bar/app_bar.dart';
import 'package:ecomm_flutter/common/widgets/products.cart/cart_icon.dart';
import 'package:ecomm_flutter/utils/constants/colors.dart';
import 'package:ecomm_flutter/utils/constants/text_string.dart';
import 'package:flutter/material.dart';

class HAppBar extends StatelessWidget {
  const HAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomAppBar(
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            HTextStrings.homeAppbarTitle,
            style: Theme.of(
              context,
            ).textTheme.labelMedium!.apply(color: HColors.grey),
          ),
          Text(
            HTextStrings.homeAppBarSubtitle,
            style: Theme.of(
              context,
            ).textTheme.headlineSmall!.apply(color: HColors.white),
          ),
        ],
      ),
      actions: [HCartCounterIcon(onPressed: () {}, iconColor: HColors.white)],
    );
  }
}
