import 'package:flutter/material.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';

class CustomButton extends StatelessWidget {
  final VoidCallback ontap;
  final String text;
  final bool reverse;
  const CustomButton({
    super.key,
    required this.ontap,
    required this.text,
    this.reverse = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontap,
      child: Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.all(8),
        width: double.infinity,
        decoration: BoxDecoration(
          color: reverse ? null : Theme.of(context).colorScheme.primary,
          borderRadius: BorderRadius.circular(12),
          border: reverse
              ? Border.all(
                  color: Theme.of(context).colorScheme.primary,
                  width: 1.5,
                )
              : null,
        ),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: AppStyles.style16Bold(context).copyWith(
            color:
                reverse ? Theme.of(context).colorScheme.primary : Colors.white,
          ),
        ),
      ),
    );
  }
}
