import 'package:flutter/material.dart';
import 'package:forsa_plus/core/utils/app_router.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';
import 'package:get/get.dart';

class LoginBottomSection extends StatelessWidget {
  const LoginBottomSection({super.key});

  @override
  Widget build(BuildContext context) {
    // return RichText(
    //   text: TextSpan(
    //     children: [
    //       TextSpan(
    //         text: "You don't have an account yet? ",
    //         style: AppStyles.style14Regular(context).copyWith(
    //           color: Theme.of(context).colorScheme.onPrimary,
    //         ),
    //       ),
    //       TextSpan(
    //         text: " Sign up",
    //         style: AppStyles.style14Regular(context).copyWith(
    //           color: Theme.of(context).colorScheme.primary,
    //           decoration: TextDecoration.underline,
    //           decorationColor: Theme.of(context).colorScheme.primary,
    //         ),
    //       ),
    //     ],
    //   ),
    // );
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
          flex: 3,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              "You don't have an account yet? ",
              style: AppStyles.style14Regular(context).copyWith(
                color: Theme.of(context).colorScheme.onPrimary,
              ),
            ),
          ),
        ),
        Flexible(
          child: GestureDetector(
            onTap: () => Get.toNamed(AppRouter.registerView),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                " Sign up",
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
