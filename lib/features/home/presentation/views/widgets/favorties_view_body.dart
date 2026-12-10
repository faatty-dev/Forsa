import 'package:flutter/material.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';
import 'package:forsa_plus/features/home/presentation/controllers/favorties_controller.dart';
import 'package:forsa_plus/features/home/presentation/views/widgets/custom_job_card.dart';
import 'package:forsa_plus/features/search/presentation/views/widgets/empty_search.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class FavortiesViewBody extends StatelessWidget {
  const FavortiesViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    FavortiesController controller = Get.find();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Obx(() {
        if (controller.jobs.isEmpty) {
          return const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              EmptySerch(
                description:
                    "No bookmarks available right now. Add some to see them here!",
              ),
            ],
          );
        }
        return CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                children: [
                  const Gap(24),
                  Text(
                    "Saved Jobs ",
                    style: AppStyles.style18Bold(context),
                  ),
                  const Gap(18),
                ],
              ),
            ),
            SliverList.builder(
              itemCount: controller.jobs.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: CustomJobCard(
                    jobModel: controller.jobs.values.toList()[index],
                  ),
                );
              },
            ),
          ],
        );
      }),
    );
  }
}
