import 'package:flutter/material.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';

class SearchAppBar extends StatelessWidget {
  const SearchAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Search",
          style: AppStyles.style18Bold(context),
        )
      ],
    );
  }
}
