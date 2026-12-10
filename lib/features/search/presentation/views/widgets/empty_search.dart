import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';
import 'package:forsa_plus/core/utils/assets.dart';
import 'package:gap/gap.dart';

class EmptySerch extends StatelessWidget {
  const EmptySerch({super.key, required this.description});
  final String description;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        children: [
          SvgPicture.asset(Assets.imagesEmptyJobsSearch),
          Text(
            "No results found",
            style: AppStyles.style18SemiBold(context),
          ),
          const Gap(7),
          Text(
            description,
            textAlign: TextAlign.center,
            style: AppStyles.style12Regular(context),
          ),
        ],
      ),
    );
  }
}
