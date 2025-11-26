import 'package:ecomm_flutter/common/widgets/success_screen/sucess_screen.dart';
import 'package:ecomm_flutter/features/authentication/screens/login/login.dart';
import 'package:ecomm_flutter/utils/constants/image_strings.dart';
import 'package:ecomm_flutter/utils/constants/sizes.dart';
import 'package:ecomm_flutter/utils/constants/text_string.dart';
import 'package:ecomm_flutter/utils/helpers/helper_functions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class VerifyEmailSCreen extends StatelessWidget {
  const VerifyEmailSCreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () => Get.offAll(() => LoginScreen()),
            icon: const Icon(CupertinoIcons.clear),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(HSizes.defaultSpace),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ///Image
              Image(
                image: AssetImage(HImageStrings.emailDelivered),
                width: HHelperFunctions.screenWidth(context) * 0.6,
                height: 150,
              ),
              const SizedBox(height: HSizes.spaceBetSections),

              ///Title and SUbtitle
              Text(
                HTextStrings.confirmEmail,
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: HSizes.spaceBetweenItemes),
              Text(
                'support@hy.com',
                style: Theme.of(context).textTheme.labelLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: HSizes.spaceBetweenItemes),
              Text(
                HTextStrings.confirmEmailAndSubtitle,
                style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: HSizes.spaceBetweenItemes),

              ///Buttons
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Get.to(
                    () => SucessScreen(
                      image: HImageStrings.deliveredIllustarion,
                      title: HTextStrings.accountCreated,
                      subTitle: HTextStrings.accountCreatedSubTitle,
                      onPressed: () => Get.to(() => LoginScreen()),
                    ),
                  ),
                  child: const Text(HTextStrings.cont),
                ),
              ),

              SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: () {},
                  child: Text(HTextStrings.resendMail),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
