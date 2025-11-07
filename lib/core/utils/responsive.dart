import 'package:flutter/material.dart';

/// Utility class for responsive UI sizing.
class Responsive {
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 600;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= 600 &&
      MediaQuery.of(context).size.width < 1024;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= 1024;

  static double horizontalPadding(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < 400) return 12;
    if (width < 800) return 24;
    return 48;
  }

  static double verticalPadding(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    if (height < 600) return 12;
    if (height < 900) return 20;
    return 32;
  }

  /// Responsive font size
  static double fontSize(BuildContext context, double base) {
    final width = MediaQuery.of(context).size.width;
    if (width < 400) return base * 0.85;
    if (width < 800) return base;
    return base * 1.2;
  }

  /// Responsive button height
  static double buttonHeight(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < 400) return 60;
    if (width < 800) return 50;
    return 70;
  }


  /// Responsive icon box size (container)
static double iconBoxSize(BuildContext context) {
  final width = MediaQuery.of(context).size.width;
  if (width < 400) return 50; // small phones
  if (width < 800) return 60; // normal phones/tablets
  return 80; // large screens
}

/// Responsive icon size
static double iconSize(BuildContext context) {
  final width = MediaQuery.of(context).size.width;
  if (width < 400) return 22;
  if (width < 800) return 28;
  return 36;
}

}
