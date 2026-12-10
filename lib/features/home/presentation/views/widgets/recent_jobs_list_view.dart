import 'package:flutter/material.dart';
import 'package:forsa_plus/core/constants/jobs_data.dart';
import 'package:forsa_plus/features/home/presentation/views/widgets/custom_job_card.dart';
import 'package:gap/gap.dart';

class RecentJobsListView extends StatelessWidget {
  const RecentJobsListView({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverList.separated(
      itemCount: kPopularjobs.length,
      separatorBuilder: (context, index) => const Gap(16),
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: CustomJobCard(jobModel: kPopularjobs[index]),
        );
      },
    );
  }
}
