import 'package:flutter/material.dart';
import 'package:forsa_plus/core/utils/app_router.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';
import 'package:forsa_plus/core/utils/assets.dart';
import 'package:forsa_plus/core/utils/custom_snackbar.dart';
import 'package:forsa_plus/features/auth/presentation/views/widgets/custom_form.dart';
import 'package:forsa_plus/features/profile/profile/presentation/controllers/information_profile_controller.dart';
import 'package:forsa_plus/features/profile/profile/presentation/views/widgets/choose_information_widget.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class AdressInformationSection extends StatelessWidget {
  const AdressInformationSection({
    super.key,
    required this.informationProfileController,
  });

  final InformationProfileController informationProfileController;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              "Address",
              style: AppStyles.style18SemiBold(context),
            ),
          ),
          const Gap(20),
          Obx(
            () => ChooseInformationWidget(
              text: informationProfileController.country.value.isEmpty
                  ? "Choose country"
                  : informationProfileController.country.value,
              isFilled: informationProfileController.country.value.isNotEmpty,
              image: Assets.iconsMapPin,
              onTap: () {
                Get.toNamed(
                  AppRouter.selectInformationView,
                  arguments: [
                    InformationProfileController.countrysList,
                    informationProfileController.selectedCounryIndex,
                    () {
                      if (informationProfileController
                              .selectedCounryIndex.value ==
                          -1) {
                        CustomSnackBar.showError(
                          title: "Choose an Option",
                          message:
                              "Please select the option that best suits your needs.",
                        );
                      } else {
                        informationProfileController.setCounryValue();
                        Get.back();
                      }
                    },
                    "Select your Country",
                  ],
                );
              },
            ),
          ),
          const Gap(16),
          Obx(
            () => ChooseInformationWidget(
              text: informationProfileController.gouvernorat.value.isEmpty
                  ? "Choose location"
                  : informationProfileController.gouvernorat.value,
              isFilled:
                  informationProfileController.gouvernorat.value.isNotEmpty,
              image: Assets.iconsBuilding,
              onTap: () {
                Get.toNamed(
                  AppRouter.selectInformationView,
                  arguments: [
                    InformationProfileController.gouverneratList,
                    informationProfileController.selectedGouvernoratIndex,
                    () {
                      if (informationProfileController
                              .selectedGouvernoratIndex.value ==
                          -1) {
                        CustomSnackBar.showError(
                          title: "Choose an Option",
                          message:
                              "Please select the option that best suits your needs.",
                        );
                      } else {
                        informationProfileController.setGouvernoratValue();
                        Get.back();
                      }
                    },
                    "Select your Location",
                  ],
                );
              },
            ),
          ),
          const Gap(16),
          CustomForm(
            hint: "Enter Flat no., Street name, Area name..",
            icon: Assets.iconsStreet,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Street is required';
              }
              return null;
            },
            onSaved: (value) {
              informationProfileController.adressModel.street = value!;
            },
          )
        ],
      ),
    );
  }
}
