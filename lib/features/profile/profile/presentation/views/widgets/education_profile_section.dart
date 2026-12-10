import 'package:flutter/material.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';
import 'package:forsa_plus/core/utils/assets.dart';
import 'package:forsa_plus/core/widgets/custom_button.dart';
import 'package:forsa_plus/core/widgets/tapper.dart';
import 'package:forsa_plus/features/profile/profile/presentation/controllers/profile_controller.dart';
import 'package:gap/gap.dart';

class EducationProfileSection extends StatelessWidget {
  EducationProfileSection({super.key, required this.profileController});

  final ProfileController profileController;
  final GlobalKey<FormState> formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Gap(35),
            Center(
              child: Image.asset(
                Assets.iconsCasket,
              ),
            ),
            const Gap(11),
            Text(
              "Education",
              style: AppStyles.style26SemiBold(context),
              textAlign: TextAlign.center,
            ),
            const Gap(35),
            SizedBox(
              height: 56,
              child: CustomButton(
                ontap: () {
                  formKey.currentState!.save();
                },
                text: "Save & Continue",
              ),
            ),
            const Gap(10),
            SizedBox(
              height: 56,
              child: CustomButton(
                ontap: () {},
                text: "Skip For Now",
                reverse: true,
              ),
            ),
            const Gap(10),
            Tapper(
              onTap: () {},
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.add,
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
                  const Gap(5),
                  Text(
                    "Add Another Graduation",
                    style: AppStyles.style16Bold(context),
                  ),
                ],
              ),
            ),
            const Gap(24),
          ],
        ),
      ),
    );
  }
}
