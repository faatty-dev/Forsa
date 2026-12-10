import 'package:flutter/material.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';

class JobCardListItem extends StatelessWidget {
  const JobCardListItem({
    super.key,
    required this.tag,
  });

  final String tag;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Theme.of(context).colorScheme.surface,
      ),
      child: Text(
        tag,
        style: AppStyles.style10Bold(context),
      ),
    );
  }
}
