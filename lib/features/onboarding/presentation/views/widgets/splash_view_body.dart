import 'package:flutter/material.dart';
import 'package:forsa_plus/core/utils/app_router.dart';
import 'package:forsa_plus/core/utils/assets.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashViewBody extends StatefulWidget {
  const SplashViewBody({super.key});

  @override
  State<SplashViewBody> createState() => _SplashViewBodyState();
}

class _SplashViewBodyState extends State<SplashViewBody> {
  @override
  void initState() {
    super.initState();
    _navigateToNextPage();
  }

  Future<void> _navigateToNextPage() async {
    final SharedPreferences sharedPreferences =
        await SharedPreferences.getInstance();

    final bool isFirstTime = sharedPreferences.getBool("isFirstTime") ?? true;

    await Future.delayed(const Duration(seconds: 2));

    if (isFirstTime) {
      Get.offNamed(AppRouter.onboarding);
    } else {
      Get.offNamed(AppRouter.loginView);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Image.asset(
        Assets.imagesLogo,
        width: 185,
      ),
    );
  }
}
