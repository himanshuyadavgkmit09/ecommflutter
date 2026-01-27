import 'package:ecomm_flutter/utils/constants/colors.dart';
import 'package:ecomm_flutter/utils/constants/sizes.dart';
import 'package:ecomm_flutter/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

class HSearchBar extends StatelessWidget {
  const HSearchBar({
    super.key,
    required this.text,
    this.icon,
    this.showBackground = true,
    this.showBorder = true,
    this.onTap,
  });
  final String text;
  final IconData? icon;
  final VoidCallback? onTap;
  final bool showBackground, showBorder;

  @override
  Widget build(BuildContext context) {
    final dark = HHelperFunctions.isDarkModeEnabled(context);
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: HSizes.defaultSpace),
        child: Container(
          width: MediaQuery.of(context).size.width,
          padding: const EdgeInsets.all(HSizes.marginMedium),
          decoration: BoxDecoration(
            color: showBackground
                ? dark
                      ? HColors.backgroundDark
                      : HColors.backgroundLight
                : Colors.transparent,
            borderRadius: BorderRadius.circular(HSizes.cardRadiusLarge),
            border: showBorder ? Border.all(color: HColors.greyLight) : null,
          ),
          child: Row(
            children: [
              Icon(Icons.search, color: HColors.grey),
              SizedBox(width: HSizes.paddingSmall),
              Text(
                text,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium!.apply(color: HColors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
