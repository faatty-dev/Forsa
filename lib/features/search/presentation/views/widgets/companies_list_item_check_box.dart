import 'package:flutter/material.dart';

class CompaniesListItemCheckBox extends StatelessWidget {
  const CompaniesListItemCheckBox({super.key, required this.isSelected});
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 12,
      backgroundColor: Theme.of(context).colorScheme.onPrimary,
      child: CircleAvatar(
        radius: 10,
        backgroundColor: Theme.of(context).colorScheme.surface,
        child: isSelected
            ? CircleAvatar(
                radius: 7,
                backgroundColor: Theme.of(context).colorScheme.onPrimary,
              )
            : null,
      ),
    );
  }
}
