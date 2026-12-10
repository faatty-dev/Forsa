import 'package:flutter/material.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';

class JobTypeItem extends StatelessWidget {
  const JobTypeItem({
    super.key,
    required this.isSelected,
    required this.value,
  });
  final bool isSelected;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: isSelected
            ? Theme.of(context).colorScheme.primary
            : Theme.of(context).colorScheme.surface,
      ),
      child: Text(
        value,
        style: AppStyles.style12Regular(context).copyWith(
          color: isSelected
              ? Theme.of(context).colorScheme.onPrimary
              : Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }
}
