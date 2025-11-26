import 'package:ecomm_flutter/features/authentication/screens/signup/verify_email.dart';
import 'package:ecomm_flutter/utils/constants/colors.dart';
import 'package:ecomm_flutter/utils/constants/sizes.dart';
import 'package:ecomm_flutter/utils/constants/text_string.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class SignupForm extends StatelessWidget {
  const SignupForm({super.key, required this.dark});

  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Column(
        children: [
          //First and Last Name
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  expands: false,
                  decoration: InputDecoration(
                    labelText: HTextStrings.firstName,
                    prefixIcon: Icon(Iconsax.user),
                  ),
                ),
              ),
              SizedBox(width: HSizes.spaceBetweenInputFields),
              Expanded(
                child: TextFormField(
                  expands: false,
                  decoration: InputDecoration(
                    labelText: HTextStrings.lastName,
                    prefixIcon: Icon(Iconsax.user),
                  ),
                ),
              ),

              //userName
            ],
          ),
          SizedBox(height: HSizes.spaceBetweenInputFields),

          TextFormField(
            expands: false,
            decoration: InputDecoration(
              labelText: HTextStrings.userName,
              prefixIcon: Icon(Iconsax.user_edit),
            ),
          ),
          const SizedBox(height: HSizes.spaceBetweenInputFields),
          TextFormField(
            expands: false,
            decoration: InputDecoration(
              labelText: HTextStrings.emailHint,
              prefixIcon: Icon(Iconsax.direct),
            ),
          ),
          const SizedBox(height: HSizes.spaceBetweenInputFields),

          TextFormField(
            expands: false,
            decoration: InputDecoration(
              labelText: HTextStrings.phone,
              prefixIcon: Icon(Iconsax.call),
            ),
          ),
          const SizedBox(height: HSizes.spaceBetweenInputFields),
          TextFormField(
            expands: false,
            decoration: InputDecoration(
              labelText: HTextStrings.passwordHint,
              prefixIcon: Icon(Iconsax.password_check),
              suffixIcon: Icon(Iconsax.eye_slash),
            ),
          ),
          const SizedBox(height: HSizes.spaceBetSections),

          //terms and condition checkbox
          Row(
            children: [
              SizedBox(
                width: 24,
                height: 24,
                child: Checkbox(value: true, onChanged: (value) {}),
              ),
              const SizedBox(width: HSizes.spaceBetweenItemes),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: HTextStrings.iAgreeTo,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    TextSpan(
                      text: HTextStrings.privacyPolicy,
                      style: Theme.of(context).textTheme.bodyMedium!.apply(
                        color: dark ? HColors.white : HColors.primaryColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: HSizes.spaceBetSections),

          //SignUp Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Get.to(() => VerifyEmailSCreen()),
              child: const Text(HTextStrings.createAccount),
            ),
          ),
        ],
      ),
    );
  }
}
