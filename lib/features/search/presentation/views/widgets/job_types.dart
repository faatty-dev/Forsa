import 'package:flutter/material.dart';
import 'package:forsa_plus/core/constants/filters_options.dart';
import 'package:forsa_plus/core/widgets/tapper.dart';
import 'package:forsa_plus/features/search/presentation/controllers/filter_controller.dart';
import 'package:forsa_plus/features/search/presentation/views/widgets/job_type_item.dart';
import 'package:get/get.dart';

class JobTypes extends StatelessWidget {
  const JobTypes({super.key});

  @override
  Widget build(BuildContext context) {
    FilterController filterController = Get.find();
    return Obx(
      () {
        return Wrap(
          children: kJobTypes.asMap().entries.map(
            (ele) {
              return Padding(
                padding: const EdgeInsets.only(right: 8.0, top: 14),
                child: Tapper(
                  onTap: () => filterController.updateSelectedJobTypes(ele.key),
                  child: JobTypeItem(
                    isSelected:
                        filterController.selectedJobTypes.contains(ele.key),
                    value: ele.value,
                  ),
                ),
              );
            },
          ).toList(),
        );
      },
    );
  }
}
