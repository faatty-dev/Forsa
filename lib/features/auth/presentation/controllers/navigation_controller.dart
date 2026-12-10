import 'package:flutter/material.dart';
import 'package:forsa_plus/features/home/presentation/views/favorites_view.dart';
import 'package:forsa_plus/features/home/presentation/views/widgets/home_view_body.dart';
import 'package:forsa_plus/features/profile/profile/presentation/views/set_up_profile_view.dart';
import 'package:forsa_plus/features/search/presentation/views/search_view.dart';
import 'package:get/get.dart';

class NavigationController extends GetxController {
  RxInt currentPageIndex = 0.obs;
  bool haveProfile = false;

  final List<Widget> screens = const [
    HomeViewBody(),
    SearchView(),
    FavoritesView(),
    SetUpProfileView(),
  ];
}
