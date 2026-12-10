import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:forsa_plus/core/enums/login_sates.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';
import 'package:forsa_plus/core/utils/assets.dart';
import 'package:forsa_plus/features/auth/presentation/controllers/auth_controller.dart';
import 'package:forsa_plus/features/auth/presentation/views/widgets/login_bottom_section.dart';
import 'package:forsa_plus/features/auth/presentation/views/widgets/login_form.dart';
import 'package:forsa_plus/features/auth/presentation/views/widgets/sucess_pop_up.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class LoginViewBody extends StatelessWidget {
  const LoginViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AuthController(),permanent: true);

    return Obx(
      () {
        return Stack(
          fit: StackFit.expand,
          children: [
            _buildBody(context),
            if (controller.loginState.value == LoginSates.loading ||
                controller.loginState.value == LoginSates.success)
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
                      child: controller.loginState.value == LoginSates.success
                          ? const SucessPopUp()
                          : LoadingAnimationWidget.hexagonDots(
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
              "let’s get you login !",
              style: AppStyles.style18Bold(context),
            ),
            const Gap(6),
            Text(
              "Enter your informations below",
              style: AppStyles.style14Regular(context),
            ),
            const Gap(45),
            const LoginForm(),
            const Gap(45),
            const LoginBottomSection(),
            const Gap(15),
          ],
        ),
      ),
    );
  }
}
