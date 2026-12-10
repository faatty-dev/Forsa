import 'package:flutter/material.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';
import 'package:forsa_plus/features/search/data/models/search_company_model.dart';
import 'package:forsa_plus/features/search/presentation/views/widgets/companies_list_item_check_box.dart';
import 'package:gap/gap.dart';

class CompaniesListViewItem extends StatelessWidget {
  const CompaniesListViewItem({
    super.key,
    required this.companyModel,
    required this.isSelected,
  });
  final SearchCompanyModel companyModel;
  final bool isSelected;


  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(7),
        color: Theme.of(context).colorScheme.surface,
      ),
      child: Row(
        children: [
          Container(
            height: 40,
            width: 40,
            padding: const EdgeInsets.all(6),
            child: Image.asset(
              companyModel.logo,
            ),
          ),
          const Gap(18),
          Column(
            children: [
              Text(
                companyModel.name,
                style: AppStyles.style16Bold(context),
              ),
              Text(
                companyModel.website,
                style: AppStyles.style10Regular(context),
              ),
            ],
          ),
          const Spacer(),
          CompaniesListItemCheckBox(
            isSelected: isSelected,
          ),
        ],
      ),
    );
  }
}
