import "package:ecomm_flutter/utils/constants/colors.dart";
import "package:flutter/material.dart";

class HSectionHeading extends StatelessWidget {
  const HSectionHeading({
    super.key,
    this.textColor,
    required this.title,
    this.buttonTitle = "View All",
    this.onPressed,
    this.showActionButton = true,
  });

  final bool showActionButton;
  final Color? textColor;
  final String title, buttonTitle;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.headlineMedium!.apply(color: HColors.white),
        ),
        showActionButton
            ? TextButton(onPressed: onPressed, child: Text(buttonTitle))
            : const SizedBox.shrink(),
      ],
    );
  }
}
