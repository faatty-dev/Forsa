import 'package:flutter/material.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';
import 'package:forsa_plus/features/auth/presentation/controllers/auth_controller.dart';
import 'package:get/get.dart';

class CustomCheckBox extends StatelessWidget {
  const CustomCheckBox({super.key});

  @override
  Widget build(BuildContext context) {
    AuthController loginController = Get.find();
    return Row(
      children: [
        Obx(() {
          return Checkbox(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
            side: BorderSide(
              color: Theme.of(context).colorScheme.primary,
            ),
            value: loginController.isChecked.value,
            onChanged: (value) {
              loginController.updateCheckBox();
            },
          );
        }),
        Text(
          "Remember me",
          style: AppStyles.style14Regular(context),
        )
      ],
    );
  }
}
