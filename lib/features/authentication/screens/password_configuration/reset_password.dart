import 'package:ecomm_flutter/utils/constants/image_strings.dart';
import 'package:ecomm_flutter/utils/constants/sizes.dart';
import 'package:ecomm_flutter/utils/constants/text_string.dart';
import 'package:ecomm_flutter/utils/helpers/helper_functions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ResetPassword extends StatelessWidget {
  const ResetPassword({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(CupertinoIcons.clear),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(HSizes.defaultSpace),
          child: Column(
            children: [
              //Image
              Image(
                image: const AssetImage(HImageStrings.lightLogoo),
                width: HHelperFunctions.screenWidth(context) * 0.6,
              ),
              const SizedBox(height: HSizes.spaceBetSections),

              //Title and subtitle
              const SizedBox(height: HSizes.spaceBetweenItemes),
              Text(
                title,
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: HSizes.spaceBetweenItemes),
  
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {},
                  child: const Text(HTextStrings.done),
                ),
              ),
              const SizedBox(height: HSizes.spaceBetSections),
              SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: () {},
                  child: const Text(HTextStrings.resendMail),
                ),
              ),
              const SizedBox(height: HSizes.spaceBetSections),
            ],
          ),
        ),
      ),
    );
  }
}
