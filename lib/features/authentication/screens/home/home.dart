import 'package:ecomm_flutter/common/widgets/customShape/containers/primary_header_container.dart';
import 'package:ecomm_flutter/common/widgets/customShape/containers/search_container.dart';
import 'package:ecomm_flutter/features/authentication/screens/home/widget/home_app_bar.dart';
import 'package:ecomm_flutter/features/authentication/screens/home/widget/home_categories.dart';
import 'package:ecomm_flutter/features/authentication/screens/home/widget/promo_slider.dart';
import 'package:ecomm_flutter/utils/constants/image_strings.dart';
import 'package:ecomm_flutter/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            HPrimaryHeaderContainer(
              child: Column(
                children: [
                  // App Bar
                  HAppBar(),
                  SizedBox(height: HSizes.spaceBetSections),
                  //search bar
                  HSearchBar(text: 'Search Items'),
                  SizedBox(height: HSizes.spaceBetSections),

                  //Home Categories
                  Padding(
                    padding: EdgeInsets.only(left: 0),
                    child: Column(
                      children: [
                        //categories
                        HHomeCategories(),
                      ],
                    ),
                  ),

                  //Body content
                ],
              ),
            ),

            Padding(
              padding: EdgeInsets.only(top: HSizes.spaceBetweenItemes),
              child: HPromoSlider(
                promoImages: [
                  HImageStrings.homeImage1,
                  HImageStrings.homeImage2,
                  HImageStrings.homeImage3,
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
