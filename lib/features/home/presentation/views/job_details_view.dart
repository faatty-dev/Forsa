import 'package:flutter/material.dart';
import 'package:forsa_plus/features/home/data/models/job_model.dart';
import 'package:forsa_plus/features/home/presentation/views/widgets/job_detail_view_body.dart';
import 'package:forsa_plus/core/widgets/custom_button.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class JobDetailsView extends StatelessWidget {
  const JobDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    JobModel jobModel = Get.arguments;

    return SafeArea(
      child: Scaffold(
        body: JobDetailViewBody(jobModel: jobModel),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButton: Container(
          height: 56,
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: CustomButton(
            ontap: () {
              launchUrl(Uri.parse(jobModel.jobLink));
            },
            text: "Apply Now",
          ),
        ),
      ),
    );
  }
}
