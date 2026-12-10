import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';
import 'package:forsa_plus/core/utils/assets.dart';
import 'package:forsa_plus/features/search/presentation/controllers/filter_controller.dart';
import 'package:get/get.dart';

class CustomSearchField extends StatelessWidget {
  const CustomSearchField({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    FilterController controller = Get.find();
    return TextField(
      style: AppStyles.style14Medium(context).copyWith(
        color: Theme.of(context).colorScheme.onPrimary,
      ),
      onChanged: (value) {
        controller.searchByTitle(value: value);
      },
      decoration: InputDecoration(
        prefixIcon: SvgPicture.asset(
          Assets.iconsSearch,
          fit: BoxFit.scaleDown,
          colorFilter: ColorFilter.mode(
            Theme.of(context).colorScheme.primary,
            BlendMode.srcIn,
          ),
        ),
        fillColor: Theme.of(context).colorScheme.onSurface,
        filled: true,
        hintStyle: AppStyles.style14Regular(context).copyWith(
          color: Theme.of(context).colorScheme.tertiary,
        ),
        hintText: "Search Job or company...",
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
