import 'package:ecomm_flutter/features/authentication/screens/password_configuration/forget_password.dart';
import 'package:ecomm_flutter/features/authentication/screens/signup/signup.dart';
import 'package:ecomm_flutter/navigation_menu.dart';
import 'package:ecomm_flutter/utils/constants/sizes.dart';
import 'package:ecomm_flutter/utils/constants/text_string.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:get/get.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: HSizes.spaceBetSections),
        child: Column(
          children: [
            //Email
            TextFormField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Iconsax.direct_right),
                labelText: HTextStrings.emailHint,
              ),
            ),
            SizedBox(height: HSizes.spaceBetweenInputFields),

            //password
            TextFormField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Iconsax.password_check),
                labelText: HTextStrings.passwordHint,
                suffixIcon: Icon(Iconsax.eye_slash),
              ),
            ),
            SizedBox(height: HSizes.spaceBetweenInputFields / 2),

            //remember me and forget password
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                //remeber me
                Row(
                  children: [
                    Checkbox(value: true, onChanged: (value) {}),
                    const Text(HTextStrings.rmemberMe),
                  ],
                ),

                //forget password
                TextButton(
                  onPressed: () => Get.to(() => ForgetPassword()),
                  child: const Text(HTextStrings.forgotPassword),
                ),
              ],
            ),
            const SizedBox(height: HSizes.spaceBetSections),

            //Signin Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Get.to(() => NavigationMenu()),
                child: Text(HTextStrings.login),
              ),
            ),
            const SizedBox(height: HSizes.spaceBetweenItemes),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => Get.to(() => SignUpScreen()),
                child: Text(HTextStrings.createAccount),
              ),
            ),
            const SizedBox(height: HSizes.spaceBetweenItemes),
          ],
        ),
      ),
    );
  }
}
