import 'package:flutter/material.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';

class BannerButton extends StatelessWidget {
  const BannerButton({
    super.key,
    required this.ontap,
    required this.text,
  });
  final VoidCallback ontap;
  final String text;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: AppStyles.style10Bold(context),
        ),
      ),
    );
  }
}
