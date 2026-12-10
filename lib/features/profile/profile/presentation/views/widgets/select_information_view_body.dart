import 'package:flutter/material.dart';
import 'package:forsa_plus/core/widgets/custom_button.dart';
import 'package:forsa_plus/features/profile/profile/data/models/select_information_model.dart';
import 'package:forsa_plus/features/profile/profile/presentation/views/widgets/custom_set_up_profile_appbar.dart';
import 'package:forsa_plus/features/profile/profile/presentation/views/widgets/select_information_list_view.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class SelectInformationViewBody extends StatelessWidget {
  const SelectInformationViewBody({
    super.key,
    required this.items,
    required this.index,
    required this.onTap,
    required this.title,
  });

  final List<SelectInformationModel> items;
  final RxInt index;
  final VoidCallback onTap;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Gap(20),
        CustomSetUpProfileAppbar(
          title: title,
        ),
        const Gap(24),
        SelectInformationListView(
          informationsList: items,
          currentIndex: index,
        ),
        const Gap(12),
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
          ),
          child: SizedBox(
            height: 56,
            child: CustomButton(
              ontap: onTap,
              text: "Save & Continue",
            ),
          ),
        ),
        const SizedBox(
          height: 50,
        ),
      ],
    );
  }
}
