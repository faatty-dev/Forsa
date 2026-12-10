import 'package:flutter/material.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';
import 'package:get/get.dart';

class RegisterBottomSection extends StatelessWidget {
  const RegisterBottomSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
          flex: 3,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              "You already have an account ? ",
              style: AppStyles.style14Regular(context).copyWith(
                color: Theme.of(context).colorScheme.onPrimary,
              ),
            ),
          ),
        ),
        Flexible(
          child: GestureDetector(
            onTap: () => Get.back(),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                " Login",
                style: AppStyles.style14Regular(context).copyWith(
                  color: Theme.of(context).colorScheme.primary,
                  decoration: TextDecoration.underline,
                  decorationColor: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}