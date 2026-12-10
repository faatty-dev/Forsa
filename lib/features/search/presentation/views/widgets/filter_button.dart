import 'package:flutter/material.dart';
import 'package:forsa_plus/core/widgets/tapper.dart';
import 'package:forsa_plus/features/search/presentation/controllers/companies_controller.dart';
import 'package:forsa_plus/features/search/presentation/views/widgets/filter_bottom_sheet.dart';
import 'package:get/get.dart';

class FilterButton extends StatelessWidget {
  const FilterButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Tapper(
      onTap: () {
        Get.put(CompaniesController());
        showModalBottomSheet(
          backgroundColor: Theme.of(context).colorScheme.onSurface,
          isScrollControlled: true,
          context: context,
          builder: (context) {
            return SizedBox(
              height: MediaQuery.sizeOf(context).height * .88,
              child: const FilterBottomSheet(),
            );
          },
        );
      },
      child: Container(
        height: 48,
        width: 48,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primary,
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(
          Icons.filter_list_rounded,
          color: Colors.white,
        ),
      ),
    );
  }
}
