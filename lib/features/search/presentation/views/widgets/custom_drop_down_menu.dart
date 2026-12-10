import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';
import 'package:gap/gap.dart';

class CustomDropDownMenu extends StatelessWidget {
  const CustomDropDownMenu({
    super.key,
    required this.items,
    required this.hint,
    required this.icon,
    required this.value,
    required this.onChanged,
    this.backgroundColor,
    this.borderRaduis = 7,
  });

  final List<String> items;
  final String hint;
  final String icon;
  final String? value;
  final void Function(String?) onChanged;
  final Color? backgroundColor;
  final double borderRaduis;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonHideUnderline(
      child: DropdownButton2<String>(
        value: value,
        isExpanded: true,
        hint: Row(
          children: [
            SvgPicture.asset(icon),
            const Gap(12),
            Text(
              hint,
              style: AppStyles.style14Regular(context).copyWith(
                color: Theme.of(context).colorScheme.tertiary,
              ),
            ),
          ],
        ),
        iconStyleData: IconStyleData(
          icon: Icon(
            Icons.keyboard_arrow_down,
            color: Theme.of(context).colorScheme.onPrimary,
          ),
        ),
        items: items
            .map(
              (String item) => DropdownMenuItem<String>(
                value: item,
                child: Text(
                  item,
                  style: AppStyles.style14Regular(context),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            )
            .toList(),
        onChanged: onChanged,
        buttonStyleData: _buildButtonStyle(context),
        dropdownStyleData: _buildDropDownStyle(),
      ),
    );
  }

  DropdownStyleData _buildDropDownStyle() {
    return DropdownStyleData(
      maxHeight: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
      ),
      offset: const Offset(0, -10),
      scrollbarTheme: const ScrollbarThemeData(
        radius: Radius.circular(11),
      ),
    );
  }

  ButtonStyleData _buildButtonStyle(BuildContext context) {
    return ButtonStyleData(
      height: 53,
      width: 10,
      padding: const EdgeInsets.symmetric(
        vertical: 12,
        horizontal: 17,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRaduis),
        color: backgroundColor,
      ),
    );
  }
}
