import 'package:flutter/material.dart';
import 'package:forsa_plus/core/utils/custom_snackbar.dart';
import 'package:forsa_plus/core/widgets/custom_button.dart';
import 'package:forsa_plus/features/profile/profile/presentation/controllers/information_profile_controller.dart';
import 'package:forsa_plus/features/profile/profile/presentation/controllers/profile_controller.dart';
import 'package:forsa_plus/features/profile/profile/presentation/views/widgets/adress_information_section.dart';
import 'package:forsa_plus/features/profile/profile/presentation/views/widgets/personal_information_section.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class InformationProfileSection extends StatelessWidget {
  InformationProfileSection({
    super.key,
    required this.profileController,
  });

  final ProfileController profileController;
  final GlobalKey<FormState> formKey = GlobalKey();

  final InformationProfileController informationProfileController = Get.put(
    InformationProfileController(),
  );

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Form(
        key: formKey,
        autovalidateMode: informationProfileController.autovalidateMode.value,
        child: Column(
          children: [
            PersonalInformationSection(
              informationProfileController: informationProfileController,
            ),
            const Gap(40),
            AdressInformationSection(
              informationProfileController: informationProfileController,
            ),
            const Gap(35),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: SizedBox(
                height: 56,
                child: CustomButton(
                  ontap: () {
                    if (formKey.currentState!.validate()) {
                      formKey.currentState!.save();
                      if (informationProfileController
                              .selectedCounryIndex.value ==
                          -1) {
                        CustomSnackBar.showError(
                          title: "Selection Required",
                          message: "Please select your country to proceed.",
                        );
                      } else if (informationProfileController
                              .selectedGouvernoratIndex.value ==
                          -1) {
                        CustomSnackBar.showError(
                          title: "Selection Required",
                          message:
                              "Please select your governorate to continue.",
                        );
                      } else {
                        profileController.navigateToNextPage();
                        profileController.incrementPercentageBar();
                      }

                      informationProfileController.autovalidateMode.value =
                          AutovalidateMode.disabled;
                    } else {
                      informationProfileController.autovalidateMode.value =
                          AutovalidateMode.always;
                    }
                  },
                  text: "Save & Continue",
                ),
              ),
            ),
            const Gap(20),
          ],
        ),
      ),
    );
  }
}
