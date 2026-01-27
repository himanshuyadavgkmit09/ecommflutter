import 'package:ecomm_flutter/common/widgets/customShape/containers/circular_container.dart';
import 'package:ecomm_flutter/common/widgets/images/h_rounded_image.dart';
import 'package:ecomm_flutter/features/shop/controllers/home_controller.dart';
import 'package:ecomm_flutter/utils/constants/colors.dart';
import 'package:ecomm_flutter/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:get/get.dart';

class HPromoSlider extends StatelessWidget {
  const HPromoSlider({super.key, required this.promoImages});

  final List<String> promoImages;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());
    return Column(
      children: [
        CarouselSlider(
          options: CarouselOptions(
            viewportFraction: 1,
            onPageChanged: (index, _) => controller.selectedIndex(index),
          ),
          items: promoImages
              .map(
                (image) => HRoundedImage(
                  imageUrl: image,
                  height: 180,
                  width: double.infinity,
                  borderRadius: HSizes.borderRadiusLarge,
                ),
              )
              .toList(),
        ),
        SizedBox(height: HSizes.spaceBetweenItemes),
        Center(
          child: Obx(
            () => Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (int i = 0; i < 3; i++)
                  HCircularContainer(
                    height: 4,
                    width: 20,
                    margin: const EdgeInsets.only(right: 10),
                    backgroundColor: controller.selectedIndex.value == i
                        ? HColors.primaryColor
                        : HColors.secondaryColor,
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
