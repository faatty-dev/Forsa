import 'package:flutter/material.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';
import 'package:forsa_plus/features/home/data/models/job_model.dart';
import 'package:forsa_plus/features/home/presentation/views/widgets/job_card_tag_list.dart';
import 'package:forsa_plus/features/home/presentation/views/widgets/job_details_tab_bar.dart';
import 'package:forsa_plus/features/home/presentation/views/widgets/logo_card.dart';
import 'package:gap/gap.dart';

class JobPreview extends StatelessWidget {
  const JobPreview({super.key, required this.jobModel});
  final JobModel jobModel;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: _buildDecoration(context),
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              children: [
                const Gap(32),
                LogoCard(side: 72, image: jobModel.entrepriseLogo),
                const Gap(18),
                Text(
                  jobModel.title,
                  style: AppStyles.style18Bold(context),
                ),
                const Gap(32),
                JobCardTagList(
                  tagsList: jobModel.tags,
                  alignment: MainAxisAlignment.center,
                ),
                const Gap(32),
                Divider(
                  height: 0,
                  thickness: 1,
                  color: Theme.of(context).colorScheme.surface,
                ),
                const Gap(24),
                JobDetailsTabBar(jobModel: jobModel),
              ],
            ),
          ),
        ],
      ),
    );
  }

  BoxDecoration _buildDecoration(BuildContext context) {
    return BoxDecoration(
      color: Theme.of(context).colorScheme.onSurface,
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(32),
        topRight: Radius.circular(32),
      ),
    );
  }
}
