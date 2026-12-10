import 'package:get/get.dart';

class CompaniesController extends GetxController {
  RxList selectedCompanies = [].obs;

  void handleSelectedCompanies({required int index}) {
    if (selectedCompanies.contains(index)) {
      selectedCompanies.remove(index);
    } else {
      selectedCompanies.add(index);
    }
  }

  void clearAll() {
    selectedCompanies.value = [];
  }
}
