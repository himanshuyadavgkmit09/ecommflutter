import 'package:ecomm_flutter/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class HCartCounterIcon extends StatelessWidget {
  const HCartCounterIcon({
    super.key,
    required this.onPressed,
    required this.iconColor,
  });

  final VoidCallback onPressed;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        IconButton(
          onPressed: () {},
          icon: const Icon(Iconsax.shopping_bag, color: HColors.white),
        ),
        Positioned(
          right: 6,
          top: 6,
          child: Container(
            padding: const EdgeInsets.all(4),
            decoration: const BoxDecoration(
              color: HColors.black,
              shape: BoxShape.circle,
            ),
            child: Text(
              '3',
              style: Theme.of(context).textTheme.bodySmall!.apply(
                color: HColors.white,
                fontWeightDelta: 2,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
