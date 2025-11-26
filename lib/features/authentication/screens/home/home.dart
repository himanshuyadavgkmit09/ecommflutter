import 'package:ecomm_flutter/common/widgets/app_bar/app_bar.dart';
import 'package:ecomm_flutter/common/widgets/customShape/containers/primary_header_container.dart';
import 'package:ecomm_flutter/utils/constants/colors.dart';
import 'package:ecomm_flutter/utils/constants/text_string.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: HPrimaryHeaderContainer(
          child: Column(
            children: [
              CustomAppBar(
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      HTextStrings.homeAppbarTitle,
                      style: Theme.of(
                        context,
                      ).textTheme.labelMedium!.apply(color: HColors.grey),
                    ),
                    Text(
                      HTextStrings.homeAppBarSubtitle,
                      style: Theme.of(
                        context,
                      ).textTheme.headlineSmall!.apply(color: HColors.white),
                    ),
                  ],
                ),
                actions: [
                  Stack(
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Iconsax.shopping_bag,
                          color: HColors.white,
                        ),
                      ),
                      Positioned(
                        right: 6,
                        top: 6,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: HColors.black,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            '3',
                            style: Theme.of(context).textTheme.bodySmall!.apply(
                              color: HColors.white,
                              fontWeightDelta: 2,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
