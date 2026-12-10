import 'package:flutter/material.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';
import 'package:forsa_plus/features/search/presentation/views/widgets/drag_button.dart';
import 'package:forsa_plus/features/search/presentation/views/widgets/filter_bottom_sheet_body.dart';
import 'package:gap/gap.dart';

class FilterBottomSheet extends StatelessWidget {
  const FilterBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 21.0),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            const Gap(12),
            const DragButton(),
            const Gap(21),
            Text("Set Fiters", style: AppStyles.style18Bold(context)),
            const FilterBottomSheetBody(),
          ],
        ),
      ),
    );
  }
}
