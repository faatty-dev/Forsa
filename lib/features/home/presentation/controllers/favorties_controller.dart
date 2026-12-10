
import 'package:forsa_plus/features/home/data/models/job_model.dart';
import 'package:get/get.dart';

class FavortiesController extends GetxController {
  RxMap<String, JobModel> jobs = <String, JobModel>{}.obs;

  void updateJobs({required JobModel job}) {
    if (jobs.keys.contains(job.id)) {
      jobs.remove(job.id);
    } else {
      jobs.addAll({job.id: job});
    }
  }
}
