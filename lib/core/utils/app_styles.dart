import 'package:flutter/material.dart';

abstract class AppStyles {
  static TextStyle style12Regular(BuildContext context) {
    return TextStyle(
      color: Theme.of(context).colorScheme.secondary,
      fontSize: getResponsiveFontSize(context, fontSize: 12),
    );
  }

  static TextStyle style10Bold(BuildContext context) {
    return TextStyle(
      color: Theme.of(context).colorScheme.primary,
      fontWeight: FontWeight.bold,
      fontSize: getResponsiveFontSize(context, fontSize: 10),
    );
  }

  static TextStyle style16Bold(BuildContext context) {
    return TextStyle(
      color: Theme.of(context).colorScheme.onPrimary,
      fontWeight: FontWeight.bold,
      fontSize: getResponsiveFontSize(context, fontSize: 16),
    );
  }

  static TextStyle style14Medium(BuildContext context) {
    return TextStyle(
      color: Theme.of(context).colorScheme.onPrimary,
      fontWeight: FontWeight.w500,
      fontSize: getResponsiveFontSize(context, fontSize: 14),
    );
  }

  static TextStyle style18Bold(BuildContext context) {
    return TextStyle(
      color: Theme.of(context).colorScheme.onPrimary,
      fontWeight: FontWeight.bold,
      fontSize: getResponsiveFontSize(context, fontSize: 18),
    );
  }
  static TextStyle style18SemiBold(BuildContext context) {
    return TextStyle(
      color: Theme.of(context).colorScheme.onPrimary,
      fontWeight: FontWeight.w600,
      fontSize: getResponsiveFontSize(context, fontSize: 18),
    );
  }

  static TextStyle style14Regular(BuildContext context) {
    return TextStyle(
      color: Theme.of(context).colorScheme.secondary,
      fontSize: getResponsiveFontSize(context, fontSize: 14),
    );
  }

  static TextStyle style10Regular(BuildContext context) {
    return TextStyle(
      color: Theme.of(context).colorScheme.onPrimary,
      fontSize: getResponsiveFontSize(context, fontSize: 10),
    );
  }

  static TextStyle style12Medium(BuildContext context) {
    return TextStyle(
      color: Theme.of(context).colorScheme.secondary,
      fontWeight: FontWeight.w500,
      fontSize: getResponsiveFontSize(context, fontSize: 12),
    );
  }

  static TextStyle style26SemiBold(BuildContext context) {
    return TextStyle(
      color: Theme.of(context).colorScheme.onPrimary,
      fontWeight: FontWeight.w600,
      fontSize: getResponsiveFontSize(context, fontSize: 26),
    );
  }

  static TextStyle style13SemiBoldItalic(BuildContext context) {
    return TextStyle(
      color: Theme.of(context).colorScheme.onPrimary,
      fontWeight: FontWeight.w600,
      fontStyle: FontStyle.italic,
      fontSize: getResponsiveFontSize(context, fontSize: 13),
    );
  }
}

double getResponsiveFontSize(BuildContext context, {required double fontSize}) {
  double scaleFactor = getScaleFactor(context);
  double responsiveFontSize = fontSize * scaleFactor;
  return responsiveFontSize.clamp(fontSize * 0.8, fontSize * 1.2);
}

double getScaleFactor(BuildContext context) {
  var width = MediaQuery.sizeOf(context).width;
  if (width < 600) {
    return width / 390;
  } else {
    return width / 800;
  }
}
