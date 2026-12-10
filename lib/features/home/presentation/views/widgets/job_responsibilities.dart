import 'package:flutter/material.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';
import 'package:gap/gap.dart';

class JobResponsibilities extends StatelessWidget {
  const JobResponsibilities({super.key, required this.responsibilities});
  final String responsibilities;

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
          responsibilities,
          style: AppStyles.style12Regular(context),
        ),
        const Gap(80),
      ],
    );
  }
}
