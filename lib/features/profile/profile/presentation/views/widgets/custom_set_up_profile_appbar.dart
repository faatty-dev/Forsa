import 'package:flutter/material.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';
import 'package:forsa_plus/core/widgets/tapper.dart';
import 'package:forsa_plus/features/profile/profile/presentation/controllers/profile_controller.dart';
import 'package:get/get.dart';

class CustomSetUpProfileAppbar extends StatelessWidget {
  const CustomSetUpProfileAppbar({super.key, this.title});

  final String? title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          Tapper(
            onTap: () {
              ProfileController profileController =
                  Get.find<ProfileController>();
              if (profileController.selectedProfileSection > 0) {
                profileController.navigateToPrevouisPage();
                profileController.decrementPercentageBar();
              } else {
                Get.back();
              }
            },
            child: Icon(
              Icons.arrow_back,
              color: Theme.of(context).colorScheme.onPrimary,
            ),
          ),
          const Spacer(),
          Expanded(
            flex: 6,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                title ?? "Setup Your Profile",
                style: AppStyles.style18Bold(context),
              ),
            ),
          ),
          const Spacer(),
          const SizedBox(
            width: 10,
          )
        ],
      ),
    );
  }
}
