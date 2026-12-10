import 'package:flutter/material.dart';

class LogoCard extends StatelessWidget {
  const LogoCard({
    super.key,
    required this.side,
    required this.image,
  });
  final double side;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: side,
      width: side,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Theme.of(context).colorScheme.surface,
      ),
      child: Image.asset(
        image,
        fit: BoxFit.fill,
      ),
    );
  }
}
