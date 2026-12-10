import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';
import 'package:gap/gap.dart';

class ChooseInformationWidget extends StatelessWidget {
  const ChooseInformationWidget({
    super.key,
    required this.text,
    required this.image,
    this.onTap,
    this.isFilled = false,
  });

  final String text, image;
  final VoidCallback? onTap;
  final bool isFilled;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 52,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.onSurface,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            SvgPicture.asset(
              image,
            ),
            const Gap(15),
            Expanded(
              child: Text(
                text,
                style: isFilled
                    ? AppStyles.style14Regular(context).copyWith(
                        color: Theme.of(context).colorScheme.onPrimary,
                      )
                    : AppStyles.style14Regular(context).copyWith(
                        color: Theme.of(context).colorScheme.tertiary),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const Gap(5),
            Icon(
              Icons.arrow_forward_ios_rounded,
              color: Theme.of(context).colorScheme.onPrimary,
              size: 16,
            )
          ],
        ),
      ),
    );
  }
}
