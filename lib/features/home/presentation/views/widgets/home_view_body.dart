import 'package:flutter/material.dart';
import 'package:forsa_plus/features/home/presentation/views/widgets/custom_home_app_bar.dart';
import 'package:forsa_plus/features/home/presentation/views/widgets/custom_home_banner.dart';
import 'package:forsa_plus/features/home/presentation/views/widgets/home_section_title.dart';
import 'package:forsa_plus/features/home/presentation/views/widgets/popular_jobs_list.dart';
import 'package:forsa_plus/features/home/presentation/views/widgets/recent_jobs_list_view.dart';
import 'package:gap/gap.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child: CustomScrollView(
        physics: BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              children: [
                Gap(10),
                CustomHomeAppBar(),
                Gap(25),
                CustomHomeBanner(),
                Gap(25),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.0),
                  child: HomeSectionTitle(title: "Popular Jobs"),
                ),
                Gap(25),
                PopularJobsList(),
                Gap(25),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.0),
                  child: HomeSectionTitle(title: "Recent Jobs"),
                ),
                Gap(25),
              ],
            ),
          ),
          RecentJobsListView(),
        ],
      ),
    );
  }
}
