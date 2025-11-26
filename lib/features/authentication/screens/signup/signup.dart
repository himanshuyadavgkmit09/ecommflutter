import 'package:ecomm_flutter/common/widgets.login_signup/form_divider.dart';
import 'package:ecomm_flutter/common/widgets.login_signup/social_buttons.dart';
import 'package:ecomm_flutter/features/authentication/screens/signup/widget/signup_form.dart';
import 'package:ecomm_flutter/utils/constants/sizes.dart';
import 'package:ecomm_flutter/utils/constants/text_string.dart';
import 'package:ecomm_flutter/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = HHelperFunctions.isDarkModeEnabled(context);
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(HSizes.defaultSpace),
          child: Column(
            children: [
              //Title
              Text(
                HTextStrings.signUp,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: HSizes.spaceBetSections),

              //Form
              SignupForm(dark: dark),
              const SizedBox(height: HSizes.spaceBetSections),

              ///Divider
              FormDivider(
                dark: dark,
                dividerText: HTextStrings.orSigninWith.capitalize!,
              ),
              const SizedBox(height: HSizes.spaceBetweenInputFields),

              ///social icons
              SocialButtons(),
            ],
          ),
        ),
      ),
    );
  }
}
