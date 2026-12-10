import 'package:flutter/material.dart';
import 'package:forsa_plus/core/constants/onboarding_text.dart';
import 'package:forsa_plus/features/onboarding/presentation/views/widgets/custom_background_image.dart';
import 'package:forsa_plus/features/onboarding/presentation/views/widgets/custom_bottom_navigation.dart';
import 'package:forsa_plus/features/onboarding/presentation/views/widgets/custom_content.dart';
import 'package:forsa_plus/features/onboarding/presentation/views/widgets/navigation_points_indicator.dart';
import 'package:gap/gap.dart';

class OnboardingViewBody extends StatefulWidget {
  const OnboardingViewBody({super.key});

  @override
  State<OnboardingViewBody> createState() => _OnboardingViewBodyState();
}

class _OnboardingViewBodyState extends State<OnboardingViewBody> {
  late PageController _pageController;
  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    super.dispose();
    _pageController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      itemCount: kOnboardingText.length,
      controller: _pageController,
      itemBuilder: (context, index) => Stack(
        children: [
          Align(
            alignment: Alignment.topCenter,
            child: CustomBackgroundImage(index: index),
          ),
          Align(child: NavigationPointsIndicator(current: index)),
          Align(
            alignment: Alignment.bottomCenter,
            child: ColoredBox(
              color: Theme.of(context).colorScheme.surface,
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CustomContent(index: index),
                      const Gap(50),
                      CustomBottomNavigation(
                        pageController: _pageController,
                        index: index,
                      ),
                      const Gap(32),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
