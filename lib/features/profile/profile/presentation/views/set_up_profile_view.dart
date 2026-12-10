import 'package:flutter/material.dart';
import 'package:forsa_plus/features/profile/profile/presentation/controllers/profile_controller.dart';
import 'package:forsa_plus/features/profile/profile/presentation/views/widgets/set_up_profile_view_body.dart';
import 'package:get/get.dart';

class SetUpProfileView extends StatelessWidget {
  const SetUpProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ProfileController());
    return const SafeArea(
      child: Scaffold(
        body: SetUpProfileViewBody(),
      ),
    );
  }
}
