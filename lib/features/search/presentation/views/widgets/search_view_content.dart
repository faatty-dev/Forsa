import 'package:flutter/material.dart';
import 'package:forsa_plus/features/home/presentation/views/widgets/custom_job_card.dart';
import 'package:forsa_plus/features/search/presentation/controllers/filter_controller.dart';
import 'package:forsa_plus/features/search/presentation/views/widgets/empty_search.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class SearchViewContent extends StatelessWidget {
  const SearchViewContent({super.key});

  @override
  Widget build(BuildContext context) {
    final FilterController controller = Get.find();
    return Obx(() {
      if (controller.findedJobs.isEmpty) {
        return const SliverToBoxAdapter(
          child: EmptySerch(
            description: "Sorry, the keyword you entered could not be found.",
          ),
        );
      } else {
        return SliverList.separated(
          itemCount: controller.findedJobs.length,
          separatorBuilder: (context, index) => const Gap(16),
          itemBuilder: (context, index) {
            return CustomJobCard(jobModel: controller.findedJobs[index]);
          },
        );
      }
    });
  }
}
