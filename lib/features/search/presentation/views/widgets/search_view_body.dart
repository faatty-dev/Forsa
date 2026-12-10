import 'package:flutter/material.dart';
import 'package:forsa_plus/features/search/presentation/controllers/filter_controller.dart';
import 'package:forsa_plus/features/search/presentation/views/widgets/custom_search_bar.dart';
import 'package:forsa_plus/features/search/presentation/views/widgets/search_app_bar.dart';
import 'package:forsa_plus/features/search/presentation/views/widgets/search_view_content.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class SearchViewBody extends StatelessWidget {
  const SearchViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(FilterController());
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.0),
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              children: [
                Gap(34),
                SearchAppBar(),
                Gap(24),
                CustomSearchBar(),
                Gap(120),
              ],
            ),
          ),
          SearchViewContent()
        ],
      ),
    );
  }
}
