import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:forsa_plus/core/utils/app_router.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';
import 'package:forsa_plus/core/utils/assets.dart';
import 'package:forsa_plus/core/widgets/custom_button.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class SucessPopUp extends StatelessWidget {
  const SucessPopUp({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 45),
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        color: Colors.white,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(Assets.imagesSucessMark),
          Text(
            "Congratulations !",
            style: AppStyles.style18Bold(context).copyWith(
              color: Theme.of(context).colorScheme.onPrimaryFixed,
            ),
          ),
          const Gap(10),
          Text(
            "Your account creation was successful.",
            textAlign: TextAlign.center,
            style: AppStyles.style14Regular(context),
          ),
          const Gap(20),
          SizedBox(
            height: 45,
            child: CustomButton(
              ontap: () {
                Get.offNamed(AppRouter.home);
              },
              text: "Continue",
            ),
          )
        ],
      ),
    );
  }
}
