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
  });

  final double? width;
  final double? height;
  final double radius;
  final double padding;
  final Widget? child;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 400,
      height: 400,
      padding: const EdgeInsets.all(0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(400),
        // ignore: deprecated_member_use
        color: HColors.textWhite.withOpacity(0.1),
      ),
    );
  }
}
