
import 'package:flutter/material.dart';
import 'package:forsa_plus/core/utils/assets.dart';
import 'package:forsa_plus/core/widgets/custom_button.dart';
import 'package:forsa_plus/features/auth/presentation/views/widgets/custom_form.dart';
import 'package:forsa_plus/features/auth/presentation/views/widgets/custom_password_field.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../controllers/auth_controller.dart';

class RegisterForm extends StatefulWidget {
  const RegisterForm({super.key});

  @override
  State<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  final formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  @override
  void dispose() {
    super.dispose();
    emailController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    AuthController controller = Get.find();
    return Form(
      key: formKey,
      child: Column(
        children: [
          CustomForm(
            hint: " Enter First Name",
            icon: Assets.iconsSmallPerson,
            controller: firstNameController,
          ),
          const Gap(16),
          CustomForm(
            hint: " Enter Last Name",
            icon: Assets.iconsSmallPerson,
            controller: lastNameController,
          ),
          const Gap(16),
          CustomForm(
            hint: " Enter Email ",
            icon: Assets.iconsEmail,
            controller: emailController,
          ),
          const Gap(16),
          CustomPasswordField(controller: passwordController),
          const Gap(45),
          SizedBox(
            height: 48,
            child: CustomButton(
              ontap: () async {
                await controller.signUp(
                  firstName: firstNameController.text,
                  lName: lastNameController.text,
                  email: emailController.text,
                  password: passwordController.text,
                );
              },
              text: "Register",
            ),
          ),
        ],
      ),
    );
  }
}
