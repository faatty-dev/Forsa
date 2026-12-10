import 'package:flutter/material.dart';
import 'package:forsa_plus/features/home/data/models/job_model.dart';
import 'package:forsa_plus/features/home/presentation/controllers/tab_bar_controller.dart';
import 'package:forsa_plus/features/home/presentation/views/widgets/job_description_body.dart';
import 'package:forsa_plus/features/home/presentation/views/widgets/job_responsibilities.dart';
import 'package:get/get.dart';

class CusotmTabBarView extends StatelessWidget {
  const CusotmTabBarView({super.key, required this.jobModel});
  final JobModel jobModel;

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<TabBarController>();
    return Obx(
      () {
        if (controller.tabViewIndex.value == 0) {
          return JobDescriptionBody(description: jobModel.description);
        } else {
          return JobResponsibilities(
            responsibilities: jobModel.responsibilities,
          );
        }
      },
    );
  }
}
