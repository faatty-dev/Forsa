import 'package:flutter/material.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';
import 'package:forsa_plus/core/utils/assets.dart';
import 'package:forsa_plus/features/auth/presentation/views/widgets/custom_form.dart';
import 'package:forsa_plus/features/profile/profile/data/enums/gender.dart';
import 'package:forsa_plus/features/profile/profile/presentation/controllers/information_profile_controller.dart';
import 'package:forsa_plus/features/search/presentation/views/widgets/custom_drop_down_menu.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class PersonalInformationSection extends StatelessWidget {
  const PersonalInformationSection({
    super.key,
    required this.informationProfileController,
  });

  final InformationProfileController informationProfileController;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 22,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Gap(35),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              "Personal Informations",
              style: AppStyles.style18SemiBold(context),
            ),
          ),
          const Gap(20),
          CustomForm(
            hint: "Enter First Name",
            icon: Assets.iconsSmallPerson,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'First name is required';
              }
              return null;
            },
            onSaved: (value) {
              informationProfileController.personalInformationModel.firstName =
                  value!;
            },
          ),
          const Gap(16),
          CustomForm(
            hint: "Enter Last Name",
            icon: Assets.iconsSmallPerson,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Last name is required';
              }
              return null;
            },
            onSaved: (value) {
              informationProfileController.personalInformationModel.lastName =
                  value!;
            },
          ),
          const Gap(16),
          Row(
            children: [
              Expanded(
                child: CustomForm(
                  hint: "Enter Age",
                  keyboardtype: TextInputType.number,
                  icon: Assets.iconsSmallPerson,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Age is required';
                    }
                    if (int.tryParse(value) == null) {
                      return 'Enter a valid number';
                    }
                    if (int.parse(value) < 0) {
                      return 'Age must be positive';
                    }
                    return null;
                  },
                  onSaved: (value) {
                    informationProfileController.personalInformationModel.age =
                        int.parse(value!);
                  },
                ),
              ),
              const Gap(10),
              Obx(
                () => Expanded(
                  child: CustomDropDownMenu(
                    items: informationProfileController.gendersList,
                    backgroundColor: Theme.of(context).colorScheme.onSurface,
                    hint: "Gender",
                    icon: Assets.iconsGender,
                    value: informationProfileController.genderMenuValue.value,
                    borderRaduis: 12,
                    onChanged: (value) {
                      informationProfileController.genderMenuValue.value =
                          value!;
                      informationProfileController
                              .personalInformationModel.gender =
                          value == "Male" ? Gender.male : Gender.female;
                    },
                  ),
                ),
              ),
            ],
          ),
          const Gap(16),
          CustomForm(
            hint: "Enter Mobile Number",
            keyboardtype: TextInputType.number,
            icon: Assets.iconsCall,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Mobile number is required';
              }
              if (!RegExp(r'^[0-9]{8}$').hasMatch(value)) {
                return 'Enter a valid 8-digit Tunisian mobile number';
              }
              return null;
            },
            onSaved: (value) {
              informationProfileController
                  .personalInformationModel.phoneNumber = value!;
            },
          ),
          const Gap(16),
          CustomForm(
            hint: "Enter Email Address",
            icon: Assets.iconsEmail,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Email address is required';
              }
              if (!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$')
                  .hasMatch(value)) {
                return 'Enter a valid email address';
              }
              return null;
            },
            onSaved: (value) {
              informationProfileController.personalInformationModel.email =
                  value!;
            },
          ),
        ],
      ),
    );
  }
}
