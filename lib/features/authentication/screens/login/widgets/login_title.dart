import 'package:ecomm_flutter/utils/constants/image_strings.dart';
import 'package:ecomm_flutter/utils/constants/text_string.dart';
import 'package:flutter/material.dart';

class LoginTitle extends StatelessWidget {
  const LoginTitle({super.key, required this.dark});

  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image(
          image: AssetImage(
            dark ? HImageStrings.lightLogoo : HImageStrings.darkLogo,
          ),
          width: 200,
          height: 200,
        ),
        Text(
          HTextStrings.homeTitle,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        Text(HTextStrings.homeAppBarSubtitle),
      ],
    );
  }
}
