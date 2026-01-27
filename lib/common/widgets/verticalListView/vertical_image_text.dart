import 'package:ecomm_flutter/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class HVerticalImageText extends StatelessWidget {
  const HVerticalImageText({
    super.key,
    required this.image,
    required this.title,
    required this.textColor,
    this.backgroundColor,
    this.onTap,
    required this.imagePath,
  });
  final String image, title;
  final String imagePath;
  final Color textColor;
  final Color? backgroundColor;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: HSizes.spaceBetweenItemes),
      child: Column(
        children: [
          //circular image container
          Container(
            width: 56,
            height: 56,
            padding: const EdgeInsets.all(HSizes.iconSizeSmall),
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(100),
            ),
            child: Center(
              child: Image(
                image: AssetImage(imagePath),
                fit: BoxFit.cover,
                color: textColor,
              ),
            ),
          ),
          //text
          const SizedBox(height: HSizes.spaceBetweenItemes),
          SizedBox(
            width: 60,
            child: Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium!.apply(color: backgroundColor),

              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
