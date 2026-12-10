import 'package:flutter/material.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';
import 'package:gap/gap.dart';

class JobDescriptionBody extends StatelessWidget {
  const JobDescriptionBody({super.key, required this.description});
  final String description;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Job Descriptions",
          style: AppStyles.style14Medium(context),
        ),
        const Gap(12),
        Text(
          description,
          style: AppStyles.style12Regular(context),
        ),
        const Gap(80),
      ],
    );
  }
}
