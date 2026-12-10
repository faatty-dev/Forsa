import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:forsa_plus/core/enums/register_states.dart';
import 'package:forsa_plus/core/utils/app_router.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';
import 'package:forsa_plus/core/utils/assets.dart';
import 'package:forsa_plus/features/auth/presentation/controllers/auth_controller.dart';
import 'package:forsa_plus/features/auth/presentation/views/widgets/register_bottom_section.dart';
import 'package:forsa_plus/features/auth/presentation/views/widgets/register_form.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class RegisterViewBody extends StatelessWidget {
  const RegisterViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    AuthController controller = Get.find();

    return Obx(
      () {
        if (controller.registerState.value == RegisterStates.success) {
          WidgetsBinding.instance.addPostFrameCallback(
            (_) {
              if (Get.currentRoute != AppRouter.loginView) {
                Get.back();
                controller.registerState.value = RegisterStates.initial;
              }
            },
          );
        }

        return Stack(
          fit: StackFit.expand,
          children: [
            _buildBody(context),
            // Handle loading state
            if (controller.registerState.value == RegisterStates.loading)
              Positioned.fill(
                child: Stack(
                  children: [
                    BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 3.0, sigmaY: 3.0),
                      child: Container(
                        color: Theme.of(context)
                            .colorScheme
                            .surface
                            .withOpacity(0.2),
                      ),
                    ),
                    Center(
                      child: LoadingAnimationWidget.hexagonDots(
                        color: Theme.of(context).colorScheme.primary,
                        size: 52,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }

  Padding _buildBody(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28.0),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Gap(20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  Assets.imagesLogo,
                  width: 185,
                ),
              ],
            ),
            const Gap(30),
            Text(
              "Register Now !",
              style: AppStyles.style18Bold(context),
            ),
            const Gap(6),
            Text(
              "Enter your informations below",
              style: AppStyles.style14Regular(context),
            ),
            const Gap(45),
            const RegisterForm(),
            const Gap(45),
            const RegisterBottomSection(),
            const Gap(15),
          ],
        ),
      ),
    );
  }
}
