import 'package:flutter/material.dart';
import 'package:forsa_plus/features/home/data/models/job_model.dart';
import 'package:forsa_plus/features/home/presentation/views/widgets/job_details_app_bar.dart';
import 'package:forsa_plus/features/home/presentation/views/widgets/job_preview.dart';
import 'package:gap/gap.dart';

class JobDetailViewBody extends StatelessWidget {
  const JobDetailViewBody({super.key, required this.jobModel});
  final JobModel jobModel;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          const Gap(12),
          JobDetailsAppBar(jobModel: jobModel),
          const Gap(28),
          Expanded(child: JobPreview(jobModel: jobModel)),
        ],
      ),
    );
  }
}
