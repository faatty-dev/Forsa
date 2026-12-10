import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:forsa_plus/core/utils/assets.dart';
import 'package:forsa_plus/core/widgets/tapper.dart';
import 'package:forsa_plus/features/home/data/models/job_model.dart';
import 'package:forsa_plus/features/home/presentation/controllers/favorties_controller.dart';
import 'package:get/get.dart';

class JobDetailsAppBar extends StatelessWidget {
  const JobDetailsAppBar({super.key, required this.jobModel});
  final JobModel jobModel;

  @override
  Widget build(BuildContext context) {
    FavortiesController controller = Get.find();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Row(
        children: [
          Tapper(
            onTap: () => Get.back(),
            child: Icon(
              Icons.arrow_back,
              color: Theme.of(context).colorScheme.onPrimary,
            ),
          ),
          const Spacer(),
          Obx(() {
            return Tapper(
              onTap: () {
                controller.updateJobs(job: jobModel);
              },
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
            );
          }),
        ],
      ),
    );
  }
}
