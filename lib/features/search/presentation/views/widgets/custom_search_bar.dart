import 'package:flutter/material.dart';
import 'package:forsa_plus/features/search/presentation/views/widgets/custom_search_field.dart';
import 'package:forsa_plus/features/search/presentation/views/widgets/filter_button.dart';
import 'package:gap/gap.dart';

class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(
          child: CustomSearchField(),
        ),
        Gap(6),
        FilterButton(),
      ],
    );
  }
}
