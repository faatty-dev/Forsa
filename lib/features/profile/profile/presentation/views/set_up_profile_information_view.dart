import 'package:flutter/material.dart';
import 'package:forsa_plus/features/profile/profile/presentation/views/widgets/set_up_profile_information_view_body.dart';

class SetUpProfileInformationView extends StatelessWidget {
  const SetUpProfileInformationView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SetUpProfileInformationViewBody(),
      ),
    );
  }
}
