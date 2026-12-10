import 'package:flutter/material.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';
import 'package:forsa_plus/features/search/presentation/views/widgets/filter_bottom_sheet.dart';
import 'package:get/get.dart';

class ChooseCompanyHeader extends StatelessWidget {
  const ChooseCompanyHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: () {
            Get.back();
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
          icon: Icon(
            Icons.arrow_back,
            color: Theme.of(context).colorScheme.onPrimary,
          ),
        ),
        const Spacer(),
        Text("Choose Companies", style: AppStyles.style18Bold(context)),
        const Spacer(),
        const SizedBox(width: 48),
      ],
    );
  }
}
