import 'package:flutter/material.dart';
import 'package:forsa_plus/features/home/presentation/views/widgets/favorties_view_body.dart';

class FavoritesView extends StatelessWidget {
  const FavoritesView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: FavortiesViewBody(),
    );
  }
}
