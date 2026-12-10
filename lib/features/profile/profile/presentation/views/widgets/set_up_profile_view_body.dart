import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:forsa_plus/core/utils/app_router.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';
import 'package:forsa_plus/core/utils/assets.dart';
import 'package:forsa_plus/core/widgets/custom_button.dart';
import 'package:forsa_plus/features/profile/profile/presentation/views/widgets/custom_set_up_profile_appbar.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class SetUpProfileViewBody extends StatelessWidget {
  const SetUpProfileViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Gap(20),
        const CustomSetUpProfileAppbar(),
        const Gap(10),
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 22,
          ),
          child: Text(
            "Please complete your profile so we can provide you with the best experience possible.",
            style: AppStyles.style14Regular(context),
          ),
        ),
        const Spacer(),
        Expanded(
          flex: 2,
          child: SvgPicture.asset(Assets.imagesSetUpProfilesvg),
        ),
        const Spacer(),
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 22,
          ),
          child: SizedBox(
            height: 56,
            child: CustomButton(
              ontap: () {
                Get.toNamed(
                  AppRouter.setUpProfileDetailsView,
                );
              },
              text: "Continue",
            ),
          ),
        ),
        const Gap(10),
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 22,
          ),
          child: SizedBox(
            height: 56,
            child: CustomButton(
              ontap: () {},
              text: "Skip For Now",
              reverse: true,
            ),
          ),
        ),
        const Spacer(),
      ],
    );
  }
}
