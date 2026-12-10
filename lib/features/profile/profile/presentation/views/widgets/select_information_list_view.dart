import 'package:flutter/material.dart';
import 'package:forsa_plus/features/profile/profile/data/models/select_information_model.dart';
import 'package:forsa_plus/features/profile/profile/presentation/views/widgets/select_information_widget.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class SelectInformationListView extends StatelessWidget {
  const SelectInformationListView({
    super.key,
    required this.informationsList,
    required this.currentIndex,
  });

  final List<SelectInformationModel> informationsList;
  final RxInt currentIndex;

  @override
  Widget build(BuildContext context) {
    List<SelectInformationWidget> items = informationsList
        .map(
          (e) => SelectInformationWidget(
            selectInformationModel: e,
            isSelected: false,
          ),
        )
        .toList();
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: ListView.separated(
          itemBuilder: (context, index) {
            if (currentIndex.value == index) {
              items[index].isSelected = true;
            }
            return GestureDetector(
              onTap: () {
                currentIndex.value = index;
              },
              child: informationsList
                  .map(
                    (e) => Obx(
                      () => SelectInformationWidget(
                        selectInformationModel: e,
                        isSelected: currentIndex.value == index,
                      ),
                    ),
                  )
                  .toList()[index],
            );
          },
          itemCount: items.length,
          separatorBuilder: (context, index) => const Gap(8),
        ),
      ),
    );
  }
}
