import 'package:flutter/material.dart';
import 'package:forsa_plus/features/auth/presentation/controllers/navigation_controller.dart';
import 'package:forsa_plus/features/home/presentation/controllers/favorties_controller.dart';
import 'package:forsa_plus/features/home/presentation/views/widgets/custom_bottom_navigation_bar.dart';
import 'package:get/get.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NavigationController());
    Get.put(FavortiesController());
    return SafeArea(
      child: Obx(
        () {
          return Scaffold(
            body: controller.screens[controller.currentPageIndex.value],
            bottomNavigationBar: const CustomBottomNavigationBar(),
          );
        },
      ),
    );
  }
}