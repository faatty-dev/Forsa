import 'package:flutter/material.dart';
import 'package:forsa_plus/core/widgets/custom_button.dart';
import 'package:forsa_plus/features/search/presentation/controllers/filter_controller.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class FilterButtons extends StatelessWidget {
  const FilterButtons({super.key});

  @override
  Widget build(BuildContext context) {
    final FilterController controller = Get.find();

    return SizedBox(
      height: 56,
      child: Row(
        children: [
          Expanded(
            child: CustomButton(
              ontap: () {
                controller.clearAll();
                Get.back();
              },
              text: "Clear All",
              reverse: true,
            ),
          ),
          const Gap(10),
          Expanded(
            child: CustomButton(
              ontap: () {
                controller.applyFilters();
              },
              text: "Apply Filters",
            ),
          ),
        ],
      ),
    );
  }
}
