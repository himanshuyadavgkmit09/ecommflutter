import 'package:ecomm_flutter/common/styles/spacing_styles.dart';
import 'package:ecomm_flutter/common/widgets.login_signup/form_divider.dart';
import 'package:ecomm_flutter/common/widgets.login_signup/social_buttons.dart';
import 'package:ecomm_flutter/features/authentication/screens/login/widgets/login_form.dart';
import 'package:ecomm_flutter/features/authentication/screens/login/widgets/login_title.dart';
import 'package:ecomm_flutter/utils/constants/sizes.dart';
import 'package:ecomm_flutter/utils/constants/text_string.dart';
import 'package:ecomm_flutter/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = HHelperFunctions.isDarkModeEnabled(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: HSpacingStyle.paddingWithAppBarHeight,
          child: Column(
            children: [
              ///Logo, title and subtitle
              LoginTitle(dark: dark),

              //form
              LoginForm(),

              //Divider
              FormDivider(
                dark: dark,
                dividerText: HTextStrings.orSigninWith.capitalize!,
              ),

              SizedBox(height: HSizes.spaceBetSections),

              //footer
              SocialButtons(),
            ],
          ),
        ),
      ),
    );
  }
}
