import 'package:flutter/material.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';
import 'package:forsa_plus/core/widgets/custom_button.dart';
import 'package:forsa_plus/features/search/presentation/controllers/companies_controller.dart';
import 'package:forsa_plus/features/search/presentation/views/widgets/choose_company_header.dart';
import 'package:forsa_plus/features/search/presentation/views/widgets/companies_list_view.dart';
import 'package:forsa_plus/features/search/presentation/views/widgets/drag_button.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class ChooseCompanyBottomSheet extends StatelessWidget {
  const ChooseCompanyBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final CompaniesController controller = Get.find();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 21.0),
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              children: [
                const Gap(12),
                const DragButton(),
                const Gap(21),
                const ChooseCompanyHeader(),
                _buildDivider(context),
                const Gap(21),
                Row(
                  children: [
                    Text(
                      "Companies",
                      style: AppStyles.style14Medium(context),
                    ),
                  ],
                ),
                const Gap(8),
              ],
            ),
          ),
          const CompaniesListView(),
          SliverToBoxAdapter(
            child: Column(
              children: [
                const Gap(21),
                _buildDivider(context),
                const Gap(21),
                SizedBox(
                  height: 56,
                  child: Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                          ontap: () {
                            controller.clearAll();
                          },
                          text: "Clear All",
                          reverse: true,
                        ),
                      ),
                      const Gap(10),
                      Expanded(
                        child: CustomButton(
                          ontap: () {},
                          text: "Apply Filters",
                        ),
                      ),
                    ],
                  ),
                ),
                const Gap(40),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Divider _buildDivider(BuildContext context) {
    return Divider(
      thickness: 1.5,
      color: Theme.of(context).colorScheme.surface,
    );
  }
}
