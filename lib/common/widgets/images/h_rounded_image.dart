import 'package:ecomm_flutter/utils/constants/colors.dart';
import 'package:ecomm_flutter/utils/constants/image_strings.dart';
import 'package:ecomm_flutter/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class HRoundedImage extends StatelessWidget {
  const HRoundedImage({
    super.key,
    this.border,
    this.padding,
    this.onTap,
    this.width,
    this.height,
    required this.imageUrl,
    this.applyImageRadius = false,
    this.fit = BoxFit.contain,
    this.backgroundColor = HColors.backgroundLight,
    this.isNetworkImage = false,
    this.borderRadius = HSizes.borderRadiusMedium,
  });

  final double? width, height;
  final String imageUrl;
  final bool applyImageRadius;
  final BoxBorder? border;
  final Color backgroundColor;
  final BoxFit? fit;
  final EdgeInsetsGeometry? padding;
  final bool isNetworkImage;
  final VoidCallback? onTap;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: padding,

      decoration: BoxDecoration(
        border: border,
        color: backgroundColor,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: ClipRRect(
        borderRadius: applyImageRadius
            ? BorderRadius.circular(borderRadius)
            : BorderRadius.zero,
        child: Image(
          fit: fit,
          image: isNetworkImage
              ? NetworkImage(imageUrl) as ImageProvider
              : AssetImage(imageUrl),
        ),
      ),
    );
  }
}
