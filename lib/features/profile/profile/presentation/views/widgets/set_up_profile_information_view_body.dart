import 'package:flutter/material.dart';
import 'package:forsa_plus/features/profile/profile/presentation/controllers/profile_controller.dart';
import 'package:forsa_plus/features/profile/profile/presentation/views/widgets/custom_set_up_profile_appbar.dart';
import 'package:forsa_plus/features/profile/profile/presentation/views/widgets/education_profile_section.dart';
import 'package:forsa_plus/features/profile/profile/presentation/views/widgets/information_profile_section.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

class SetUpProfileInformationViewBody extends StatelessWidget {
  SetUpProfileInformationViewBody({super.key});

  final ProfileController profileController = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Gap(20),
          const CustomSetUpProfileAppbar(),
          const Gap(24),
          Obx(
            () => LinearPercentIndicator(
              lineHeight: 14.0,
              percent: profileController.percent.value,
              animation: true,
              padding: const EdgeInsets.symmetric(horizontal: 35),
              backgroundColor: const Color(0xffEFEFF1),
              progressColor: Theme.of(context).colorScheme.primary,
              barRadius: const Radius.circular(11),
            ),
          ),
          Obx(
            () => AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              switchInCurve: Curves.easeIn,
              switchOutCurve: Curves.easeOut,
              transitionBuilder: (Widget child, Animation<double> animation) {
                return FadeTransition(opacity: animation, child: child);
              },
              child: _getProfileSection(
                profileController.selectedProfileSection.value,
                key: ValueKey<int>(
                  profileController.selectedProfileSection.value,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _getProfileSection(int index, {Key? key}) {
    switch (index) {
      case 0:
        // add validatores
        return InformationProfileSection(
          key: key,
          profileController: profileController,
        );
      case 1:
        return EducationProfileSection(
          key: key,
          profileController: profileController,
        );
      default:
        return const SizedBox();
    }
  }
}
