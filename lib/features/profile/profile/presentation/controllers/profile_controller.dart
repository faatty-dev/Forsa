
import 'package:get/get.dart';

class ProfileController extends GetxController {
  RxDouble percent = 0.2.obs;
  RxInt selectedProfileSection = 0.obs;

  
  void incrementPercentageBar() {
    percent.value += 0.2;
  }

  void decrementPercentageBar() {
    percent.value -= 0.2;
  }

  void navigateToNextPage() {
    selectedProfileSection.value++;
  }

  void navigateToPrevouisPage() {
    selectedProfileSection.value--;
  }

}
