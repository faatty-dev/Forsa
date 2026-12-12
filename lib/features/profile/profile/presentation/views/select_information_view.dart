import 'package:flutter/material.dart';
import 'package:forsa_plus/features/profile/profile/data/models/select_information_model.dart';
import 'package:forsa_plus/features/profile/profile/presentation/views/widgets/select_information_view_body.dart';
import 'package:get/get.dart';

class SelectInformationView extends StatelessWidget {
  const SelectInformationView({super.key});

  @override
  Widget build(BuildContext context) {
    var args = Get.arguments;
    List<SelectInformationModel> items = args[0];
    RxInt index = args[1];
    VoidCallback onTap = args[2];
    String title = args[3];
    return SafeArea(
      child: Scaffold(
        body: SelectInformationViewBody(
          items: items,
          index: index,
          onTap: onTap,
          title: title,
        ),
      ),
    );
  }
}
