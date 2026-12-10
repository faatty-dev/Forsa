import 'package:flutter/material.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';
import 'package:forsa_plus/core/utils/assets.dart';
import 'package:forsa_plus/features/auth/presentation/views/widgets/custom_form.dart';
import 'package:forsa_plus/features/profile/profile/data/models/education_model.dart';
import 'package:gap/gap.dart';

class EducationForm extends StatelessWidget {
  const EducationForm({
    super.key,
    required this.educationModel,
    this.isFirst = false,
    this.onTap,
  });

  final EducationModel educationModel;
  final bool isFirst;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Gap(40),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            children: [
              Text(
                "Enter Details",
                style: AppStyles.style18SemiBold(context),
              ),
              const Spacer(),
              isFirst
                  ? const SizedBox()
                  : IconButton(
                      onPressed: onTap,
                      icon: Icon(
                        Icons.remove,
                        color: Theme.of(context).colorScheme.onPrimary,
                      ),
                    )
            ],
          ),
        ),
        Gap(isFirst ? 20 : 10),
        CustomForm(
          hint: "Enter University Name",
          icon: Assets.iconsUniversity,
          onSaved: (value) {
            educationModel.univerity = value!;
          },
        ),
        const Gap(16),
        CustomForm(
          hint: "Enter your specialty",
          icon: Assets.iconsSpecialite,
          onSaved: (value) {
            educationModel.specialty = value!;
          },
        ),
        const Gap(16),
        CustomForm(
          hint: "Enter your start year",
          icon: Assets.iconsCalender,
          keyboardtype: TextInputType.number,
          onSaved: (value) {
            educationModel.startYear = int.tryParse(value!) ?? 0;
          },
        ),
        const Gap(16),
        CustomForm(
          hint: "Enter your completion year",
          icon: Assets.iconsCalender,
          keyboardtype: TextInputType.number,
          onSaved: (value) {
            educationModel.endYear = int.tryParse(value!) ?? 0;
          },
        ),
      ],
    );
  }
}
