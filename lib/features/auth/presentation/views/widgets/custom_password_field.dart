import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';
import 'package:forsa_plus/core/utils/assets.dart';

class CustomPasswordField extends StatefulWidget {
  const CustomPasswordField({super.key, required this.controller});
  final TextEditingController controller;

  @override
  State<CustomPasswordField> createState() => _CustomPasswordFieldState();
}

class _CustomPasswordFieldState extends State<CustomPasswordField> {
  bool showPassword = false;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      child: TextFormField(
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return '* Field is Required';
          }
          return null;
        },
        controller: widget.controller,
        obscureText: !showPassword,
        obscuringCharacter: '*',
        style: AppStyles.style14Medium(context).copyWith(
          color: Theme.of(context).colorScheme.onPrimary,
        ),
        decoration: InputDecoration(
          suffixIcon: GestureDetector(
            onTap: () {
              showPassword = !showPassword;
              setState(() {});
            },
            child: Icon(
              showPassword ? Icons.visibility : Icons.visibility_off,
              color: Theme.of(context).colorScheme.tertiary,
            ),
          ),
          fillColor: Theme.of(context).colorScheme.onSurface,
          filled: true,
          hintStyle: AppStyles.style14Regular(context).copyWith(
            color: Theme.of(context).colorScheme.tertiary,
          ),
          hintText: "Enter Password",
          prefixIcon: SvgPicture.asset(
            Assets.iconsLock,
            fit: BoxFit.scaleDown,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }
}
