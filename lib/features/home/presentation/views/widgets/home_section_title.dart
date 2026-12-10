import 'package:flutter/material.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';

class HomeSectionTitle extends StatelessWidget {
  const HomeSectionTitle({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return  Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title,style: AppStyles.style16Bold(context)),
        Text("See All",style: AppStyles.style12Medium(context)),
      ],
    );
  }
}
