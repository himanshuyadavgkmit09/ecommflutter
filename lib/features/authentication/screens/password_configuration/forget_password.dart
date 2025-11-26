import 'package:ecomm_flutter/features/authentication/screens/password_configuration/reset_password.dart';
import 'package:ecomm_flutter/utils/constants/sizes.dart';
import 'package:ecomm_flutter/utils/constants/text_string.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class ForgetPassword extends StatelessWidget {
  const ForgetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(HSizes.defaultSpace),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //Headings
            Text(
              HTextStrings.forgotPassword,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: HSizes.spaceBetweenItemes),
            Text(
              HTextStrings.forgotPassword,
              style: Theme.of(context).textTheme.labelMedium,
            ),
            const SizedBox(height: HSizes.spaceBetSections * 2),

            //Text Fields
            TextFormField(
              decoration: InputDecoration(
                labelText: HTextStrings.emailHint,
                prefixIcon: const Icon(Iconsax.direct_right),
              ),
            ),
            const SizedBox(height: HSizes.spaceBetSections),

            //Submit button
            ElevatedButton(
              onPressed: () =>
                  Get.off(() => ResetPassword(title: HTextStrings.resendMail)),
              child: Text(HTextStrings.submit),
            ),
          ],
        ),
      ),
    );
  }
}
