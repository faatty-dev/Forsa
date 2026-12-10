import 'package:flutter/material.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';
import 'package:forsa_plus/features/profile/profile/data/models/select_information_model.dart';
import 'package:forsa_plus/features/search/presentation/views/widgets/companies_list_item_check_box.dart';

// ignore: must_be_immutable
class SelectInformationWidget extends StatelessWidget {
  SelectInformationWidget({
    super.key,
    required this.selectInformationModel,
    required this.isSelected,
  });
  final SelectInformationModel selectInformationModel;
  bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
      height: 66,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(7),
        color: Theme.of(context).colorScheme.onSurface,
      ),
      child: Row(
        children: [
          selectInformationModel.image == null
              ? const SizedBox()
              : Container(
                  height: 46,
                  width: 46,
                  margin: const EdgeInsets.only(right: 18),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Image.asset(
                    selectInformationModel.image!,
                    fit: BoxFit.contain,
                  ),
                ),
          Text(
            selectInformationModel.title,
            style: AppStyles.style16Bold(context),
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
