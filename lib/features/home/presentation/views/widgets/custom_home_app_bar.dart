import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';
import 'package:forsa_plus/core/utils/assets.dart';
import 'package:forsa_plus/features/auth/presentation/controllers/auth_controller.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CustomHomeAppBar extends StatelessWidget {
  const CustomHomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    AuthController controller = Get.find();
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 10.0,
        horizontal: 24,
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 21.5,
            backgroundColor: Theme.of(context).colorScheme.onPrimary,
            child: const CircleAvatar(
              radius: 21,
              backgroundImage: AssetImage(Assets.imagesProfile),
            ),
          ),
          const Gap(12),
          FutureBuilder(
            future: controller.getUserData(), // Use the cached future
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Skeletonizer(
                  enabled: snapshot.connectionState == ConnectionState.waiting,
                  child: const Text("data loading ..."),
                );
              }
              var data = snapshot.data;
              if (data != null) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Welcome!",
                      style: AppStyles.style14Regular(context),
                    ),
                    Text(
                      data,
                      style: AppStyles.style18Bold(context),
                    ),
                  ],
                );
              }
              return const SizedBox.shrink();
            },
          ),
          const Spacer(),
          GestureDetector(
            onTap: () {
              // show the notification here
            },
            child: SvgPicture.asset(
              Assets.iconsBell,
              colorFilter: ColorFilter.mode(
                Theme.of(context).colorScheme.onPrimary,
                BlendMode.srcIn,
              ),
            ),
          )
        ],
      ),
    );
  }
}
