import 'package:flutter/material.dart';
import 'package:forsa_plus/features/home/data/models/job_model.dart';
import 'package:forsa_plus/features/home/presentation/views/widgets/cusotm_tab_bar_view.dart';
import 'package:forsa_plus/features/home/presentation/views/widgets/job_details_tab_bar_header.dart';
import 'package:gap/gap.dart';

class JobDetailsTabBar extends StatelessWidget {
  const JobDetailsTabBar({super.key, required this.jobModel});
  final JobModel jobModel;
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          const JobDetailsTabBarHeader(),
          const Gap(24),
          CusotmTabBarView(jobModel: jobModel),
          const Gap(40),
        ],
      ),
    );
  }
}
