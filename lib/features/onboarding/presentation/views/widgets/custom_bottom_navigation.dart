import 'package:flutter/material.dart';
import 'package:forsa_plus/core/constants/onboarding_text.dart';
import 'package:forsa_plus/core/utils/app_router.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';
import 'package:forsa_plus/core/widgets/custom_button.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CustomBottomNavigation extends StatelessWidget {
  const CustomBottomNavigation({
    super.key,
    required PageController pageController,
    required this.index,
  }) : _pageController = pageController;

  final PageController _pageController;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () {
            if (_pageController.page != kOnboardingText.length - 1) {
              _pageController.animateToPage(
                duration: const Duration(seconds: 1),
                curve: Curves.easeInOut,
                kOnboardingText.length - 1,
              );
            }
          },
          child: Text(
            "Skip",
            style: AppStyles.style14Medium(context).copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const Spacer(),
        Expanded(
          child: CustomButton(
            ontap: index == kOnboardingText.length - 1
                ? () async {
                    Get.offNamed(AppRouter.loginView);
                    final SharedPreferences sharedPreferences =
                        await SharedPreferences.getInstance();
                    sharedPreferences.setBool("isFirstTime", false);
                  }
                : () {
                    _pageController.nextPage(
                      duration: const Duration(seconds: 1),
                      curve: Curves.easeInOut,
                    );
                  },
            text: index == kOnboardingText.length - 1 ? "Get Started" : "Next",
          ),
        ),
      ],
    );
  }
}
