import 'package:ecomm_flutter/common/widgets/text/section_heading.dart';
import 'package:ecomm_flutter/common/widgets/verticalListView/vertical_image_text.dart';
import 'package:ecomm_flutter/utils/constants/colors.dart';
import 'package:ecomm_flutter/utils/constants/image_strings.dart';
import 'package:ecomm_flutter/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class HHomeCategories extends StatelessWidget {
  const HHomeCategories({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: HSizes.defaultSpace),
      child: Column(
        children: [
          //heading
          HSectionHeading(
            title: "Popular Categories",
            showActionButton: false,
            textColor: HColors.white,
          ),
          SizedBox(height: HSizes.spaceBetweenItemes),
          SizedBox(
            height: 100,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: 6,
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                return HVerticalImageText(
                  image: HImageStrings.lightLogoo,
                  title: 'Chelsea',
                  textColor: HColors.black,
                  imagePath: HImageStrings.lightLogoo,
                  onTap: () {},
                  backgroundColor: HColors.white,
                );
              },
            ),
          ),

          //categories list
          //categories
        ],
      ),
    );
  }
}
