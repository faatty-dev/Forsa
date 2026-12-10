import 'package:flutter/material.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';
import 'package:forsa_plus/features/home/presentation/controllers/tab_bar_controller.dart';
import 'package:get/get.dart';

class JobDetailsTabBarHeader extends StatelessWidget {
  const JobDetailsTabBarHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(TabBarController());
    return Container(
      height: 40,
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 5),
      decoration: _buildDecoration(context),
      child: TabBar(
        onTap: (value) {
          controller.tabViewIndex.value = value;
        },
        indicatorSize: TabBarIndicatorSize.tab,
        dividerHeight: 0,
        indicatorPadding: EdgeInsets.zero,
        labelPadding: EdgeInsets.zero,
        indicator: BoxDecoration(
          color: Theme.of(context).colorScheme.primary,
          borderRadius: BorderRadius.circular(8),
        ),
        unselectedLabelStyle: AppStyles.style12Regular(context).copyWith(
          color: Theme.of(context).colorScheme.tertiary,
        ),
        labelStyle: AppStyles.style12Regular(context).copyWith(
          color: Theme.of(context).colorScheme.onPrimary,
        ),
        tabs: ["Descriptions", "Responsibilities"].map(
          (e) {
            return Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 25,
                vertical: 8,
              ),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(e),
              ),
            );
          },
        ).toList(),
      ),
    );
  }

  BoxDecoration _buildDecoration(BuildContext context) {
    return BoxDecoration(
      color: Theme.of(context).colorScheme.surface,
      borderRadius: BorderRadius.circular(12),
    );
  }
}
