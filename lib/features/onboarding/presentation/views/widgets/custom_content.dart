import 'package:flutter/material.dart';
import 'package:forsa_plus/core/constants/onboarding_text.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';
import 'package:gap/gap.dart';

class CustomContent extends StatelessWidget {
  const CustomContent({
    super.key,
    required this.index,
  });
  final int index;

  @override
  Widget build(BuildContext context) {
    var data = kOnboardingText[index];
    return Column(
      children: [
        Text(
          data.entries.first.key,
          style: AppStyles.style26SemiBold(context),
        ),
        const Gap(11),
        Text(
          data.entries.first.value,
          style: AppStyles.style14Regular(context),
        ),
      ],
    );
  }
}
