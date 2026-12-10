import 'package:flutter/material.dart';
import 'package:forsa_plus/core/utils/app_router.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';
import 'package:forsa_plus/features/home/data/models/job_model.dart';
import 'package:forsa_plus/features/home/presentation/views/widgets/job_card_header.dart';
import 'package:forsa_plus/features/home/presentation/views/widgets/job_card_tag_list.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class CustomJobCard extends StatelessWidget {
  final JobModel jobModel;
  const CustomJobCard({
    super.key,
    required this.jobModel,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Get.toNamed(
        AppRouter.jobDetailView,
        arguments: jobModel,
      ),
      child: Container(
        width: 270,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.onSurface,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            JobCardHeader(jobModel: jobModel),
            const Gap(20),
            Row(
              children: [
                Icon(
                  Icons.place_outlined,
                  color: Theme.of(context).colorScheme.secondary,
                  size: 18,
                ),
                const Gap(4),
                Expanded(
                  child: Text(
                    jobModel.location,
                    overflow: TextOverflow.ellipsis,
                    style: AppStyles.style12Regular(context),
                  ),
                ),
              ],
            ),
            const Gap(12),
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: JobCardTagList(
                    tagsList: jobModel.tags,
                    alignment: MainAxisAlignment.start,
                  ),
                ),
                const Gap(16),
                Expanded(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      "12 Minute Ago",
                      textAlign: TextAlign.center,
                      style: AppStyles.style10Regular(context),
                    ),
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
