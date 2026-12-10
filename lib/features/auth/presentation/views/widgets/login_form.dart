import 'package:flutter/material.dart';
import 'package:forsa_plus/core/enums/login_sates.dart';
import 'package:forsa_plus/core/utils/assets.dart';
import 'package:forsa_plus/core/widgets/custom_button.dart';
import 'package:forsa_plus/features/auth/presentation/controllers/auth_controller.dart';
import 'package:forsa_plus/features/auth/presentation/views/widgets/custom_check_box.dart';
import 'package:forsa_plus/features/auth/presentation/views/widgets/custom_form.dart';
import 'package:forsa_plus/features/auth/presentation/views/widgets/custom_password_field.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    AuthController controller = Get.find();
    return Form(
      key: formKey,
      child: Column(
        children: [
          CustomForm(
            hint: " Enter Email ",
            icon: Assets.iconsEmail,
            controller: emailController,
          ),
          const Gap(16),
          CustomPasswordField(controller: passwordController),
          const Gap(16),
          const CustomCheckBox(),
          const Gap(45),
          SizedBox(
            height: 48,
            child: AbsorbPointer(
              absorbing: controller.loginState.value == LoginSates.loading,
              child: CustomButton(
                ontap: () async {
                  await controller.loginUser(
                    email: emailController.text,
                    password: passwordController.text,
                  );
                },
                text: "Login",
              ),
            ),
          ),
        ],
      ),
    );
  }
}
