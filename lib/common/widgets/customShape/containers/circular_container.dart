import 'package:ecomm_flutter/utils/constants/colors.dart';
import 'package:flutter/material.dart';

class HCircularContainer extends StatelessWidget {
  const HCircularContainer({
    super.key,
    this.backgroundColor = HColors.white,
    this.child,
    this.height = 400,
    this.width = 400,
    this.padding = 0,
    this.radius = 400,
    this.margin = EdgeInsets.zero,
  });

  final double? width;
  final double? height;
  final double radius;
  final double padding;
  final Widget? child;
  final Color backgroundColor;
  final EdgeInsets? margin;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      margin: margin,
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        // ignore: deprecated_member_use
        color: HColors.textWhite.withOpacity(0.1),
      ),
    );
  }
}
