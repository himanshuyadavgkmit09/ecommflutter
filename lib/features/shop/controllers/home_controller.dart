import 'package:get/get.dart';

class HomeController extends GetxController {
  static HomeController get instance => Get.find<HomeController>();

  final selectedIndex = 0.obs;

  get carouselCurrentIndex => null;

  void updateIndex(index) {
    selectedIndex.value = index;
  }
}
