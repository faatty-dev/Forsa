import 'package:flutter/material.dart';

class Tapper extends StatelessWidget {
  final Widget child;
  final GestureTapCallback onTap;
  final BorderRadiusGeometry? borderRadius;
  final Color? backgroundColor;
  final Color? rippleColor;
  final ShapeBorder? shape;

  const Tapper({
    required this.child,
    required this.onTap,
    this.borderRadius,
    this.backgroundColor,
    this.rippleColor,
    super.key,
    this.shape,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius ?? const BorderRadius.all(Radius.circular(0)),
      child: Material(
        color: backgroundColor ?? Colors.transparent,
        shape: shape,
        child: InkWell(
          customBorder: shape,
          splashColor: rippleColor ??
              Theme.of(context).colorScheme.primary.withOpacity(0.2),
          onTap: onTap,
          child: child,
        ),
      ),
    );
  }
}