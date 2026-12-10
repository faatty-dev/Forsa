import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';
import 'package:forsa_plus/core/utils/assets.dart';
import 'package:forsa_plus/features/home/data/models/job_model.dart';
import 'package:forsa_plus/features/home/presentation/controllers/favorties_controller.dart';
import 'package:forsa_plus/features/home/presentation/views/widgets/logo_card.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class JobCardHeader extends StatelessWidget {
  const JobCardHeader({
    super.key,
    required this.jobModel,
  });

  final JobModel jobModel;

  @override
  Widget build(BuildContext context) {
    FavortiesController controller = Get.find();
    return Obx(() {
      return Row(
        children: [
          LogoCard(
            side: 40,
            image: jobModel.entrepriseLogo,
          ),
          const Gap(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  jobModel.title,
                  style: AppStyles.style16Bold(context),
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  jobModel.entrepriseName,
                  style: AppStyles.style10Regular(context),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const Gap(16),
          GestureDetector(
            onTap: () {},
            child: SvgPicture.asset(
              controller.jobs.keys.contains(jobModel.id)
                  ? Assets.iconsBookmarkFilled
                  : Assets.iconsBookmark,
              colorFilter: ColorFilter.mode(
                controller.jobs.keys.contains(jobModel.id)
                    ? Theme.of(context).colorScheme.primary
                    : Theme.of(context).colorScheme.onPrimary,
                BlendMode.srcIn,
              ),
            ),
          )
        ],
      );
    });
  }
}
