import 'package:flutter/material.dart';

class NavigationPointsIndicator extends StatelessWidget {
  final int? current;
  const NavigationPointsIndicator({
    super.key,
    required this.current,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        3,
        (index) {
          return Padding(
            padding: const EdgeInsets.only(left: 7),
            child: CircleAvatar(
              backgroundColor: index == current
                  ? Colors.white
                  : Colors.white.withOpacity(.6),
              radius: 4,
            ),
          );
        },
      ),
    );
  }
}
