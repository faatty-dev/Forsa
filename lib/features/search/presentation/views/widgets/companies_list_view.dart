import 'package:flutter/material.dart';
import 'package:forsa_plus/core/utils/assets.dart';
import 'package:forsa_plus/core/widgets/tapper.dart';
import 'package:forsa_plus/features/search/data/models/search_company_model.dart';
import 'package:forsa_plus/features/search/presentation/controllers/companies_controller.dart';
import 'package:forsa_plus/features/search/presentation/views/widgets/companies_list_view_item.dart';
import 'package:get/get.dart';

class CompaniesListView extends StatelessWidget {
  const CompaniesListView({
    super.key,
  });

  static List<SearchCompanyModel> items = [
    SearchCompanyModel(
      name: "Altasian",
      logo: Assets.imagesEntrepriseLogo,
      website: "Altasian.com",
    ),
    SearchCompanyModel(
      name: "Altasian",
      logo: Assets.imagesEntrepriseLogo,
      website: "Altasian.com",
    ),
    SearchCompanyModel(
      name: "Altasian",
      logo: Assets.imagesEntrepriseLogo,
      website: "Altasian.com",
    ),
    SearchCompanyModel(
      name: "Altasian",
      logo: Assets.imagesEntrepriseLogo,
      website: "Altasian.com",
    ),
    SearchCompanyModel(
      name: "Altasian",
      logo: Assets.imagesEntrepriseLogo,
      website: "Altasian.com",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    CompaniesController controller = Get.find();
    return SliverList.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        return Obx(
          () {
            return Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Tapper(
                onTap: () {
                  controller.handleSelectedCompanies(index: index);
                },
                child: CompaniesListViewItem(
                  companyModel: items[index],
                  isSelected: controller.selectedCompanies.contains(index),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
