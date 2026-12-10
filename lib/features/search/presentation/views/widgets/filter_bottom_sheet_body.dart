import 'package:flutter/material.dart';
import 'package:forsa_plus/core/constants/filters_options.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';
import 'package:forsa_plus/core/utils/assets.dart';
import 'package:forsa_plus/features/search/presentation/controllers/filter_controller.dart';
import 'package:forsa_plus/features/search/presentation/views/widgets/custom_drop_down_menu.dart';
import 'package:forsa_plus/features/search/presentation/views/widgets/filter_buttons.dart';
import 'package:forsa_plus/features/search/presentation/views/widgets/job_types.dart';
import 'package:forsa_plus/features/search/presentation/views/widgets/list_of_company_title.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class FilterBottomSheetBody extends StatelessWidget {
  const FilterBottomSheetBody({super.key});

  @override
  Widget build(BuildContext context) {
    FilterController controller = Get.find();
    return Obx(
      () {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Gap(21),
            _buildDivider(context),
            const Gap(21),
            Text(
              "Category",
              style: AppStyles.style14Medium(context),
            ),
            const Gap(8),
            CustomDropDownMenu(
              value: controller.category.value,
              hint: "choose category",
              items: kFilterCategories,
              icon: Assets.iconsCategory,
              onChanged: controller.updateCategory,
            ),
            const Gap(21),
            Text(
              "Type contract",
              style: AppStyles.style14Medium(context),
            ),
            const Gap(8),
            CustomDropDownMenu(
              value: controller.contractType.value,
              hint: "choose type contract",
              items: kJobContractTypes,
              icon: Assets.iconsContractType,
              onChanged: controller.updateContractType,
            ),
            const Gap(21),
            Text(
              "Location",
              style: AppStyles.style14Medium(context),
            ),
            const Gap(8),
            CustomDropDownMenu(
              value: controller.location.value,
              hint: "Location",
              items: kGovernorates,
              icon: Assets.iconsMapPin,
              onChanged: controller.updateLocation,
            ),
            const Gap(21),
            _buildDivider(context),
            const ListOfCompanyTitle(),
            _buildDivider(context),
            const Gap(21),
            Text(
              "Job Type",
              style: AppStyles.style14Medium(context),
            ),
            const JobTypes(),
            const Gap(21),
            _buildDivider(context),
            const Gap(21),
            const FilterButtons(),
            const Gap(21),
          ],
        );
      },
    );
  }

  Divider _buildDivider(BuildContext context) {
    return Divider(
      thickness: 1.5,
      color: Theme.of(context).colorScheme.surface,
    );
  }
}
