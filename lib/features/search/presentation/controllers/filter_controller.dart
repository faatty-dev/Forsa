
import 'package:forsa_plus/core/constants/jobs_data.dart';
import 'package:forsa_plus/features/home/data/models/job_model.dart';
import 'package:get/get.dart';

class FilterController extends GetxController {
  RxnString category = RxnString();
  RxnString contractType = RxnString();
  RxnString location = RxnString();

  RxList<JobModel> findedJobs = <JobModel>[].obs;

  RxList<int> selectedJobTypes = <int>[].obs;

  void applyFilters() {
    findedJobs.value = kPopularjobs.where((job) {
      bool matchesCategory =
          category.value == null || job.category == category.value!;
      bool matchesContractType =
          contractType.value == null || job.type.contains(contractType.value!);
      bool matchesLocation =
          location.value == null || job.location.contains(location.value!);

      return matchesCategory && matchesContractType && matchesLocation;
    }).toList();
  }

  void searchByTitle({required String value}) {
    findedJobs.value = kPopularjobs.where((job) {
      return job.title.toLowerCase().contains(value.toLowerCase());
    }).toList();
  }

  void updateSelectedJobTypes(int index) {
    if (selectedJobTypes.contains(index)) {
      selectedJobTypes.remove(index);
    } else {
      selectedJobTypes.add(index);
    }
  }

  void clearAll() {
    category.value = null;
    contractType.value = null;
    location.value = null;
    selectedJobTypes.clear();
  }

  void updateCategory(String? selectedCategory) {
    category.value = selectedCategory;
  }

  void updateContractType(String? type) {
    contractType.value = type;
  }

  void updateLocation(String? value) {
    location.value = value;
  }
}
