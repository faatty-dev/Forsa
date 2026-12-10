import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';

class CustomForm extends StatelessWidget {
  const CustomForm({
    super.key,
    required this.hint,
    required this.icon,
    this.controller,
    this.onSaved,
    this.keyboardtype,
    this.validator,
  });
  final String hint;
  final String icon;
  final TextEditingController? controller;
  final void Function(String?)? onSaved;
  final TextInputType? keyboardtype;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: keyboardtype,
      onSaved: onSaved,
      controller: controller,
      validator: validator,
      style: AppStyles.style14Medium(context).copyWith(
        color: Theme.of(context).colorScheme.onPrimary,
      ),
      decoration: InputDecoration(
        fillColor: Theme.of(context).colorScheme.onSurface,
        filled: true,
        hintStyle: AppStyles.style14Regular(context).copyWith(
          color: Theme.of(context).colorScheme.tertiary,
        ),
        hintText: hint,
        prefixIcon: SvgPicture.asset(
          icon,
          fit: BoxFit.scaleDown,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
    );
  }
}
