import 'package:flutter/material.dart';

class DragButton extends StatelessWidget {
  const DragButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 3,
      width: 33,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.onPrimary,
        borderRadius: BorderRadius.circular(80),
      ),
    );
  }
}