import 'package:flutter/material.dart';

class ResponsiveHelper {
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 600;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= 600 &&
      MediaQuery.of(context).size.width < 1024;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= 1024;

  static double loginWidth(BuildContext context) {
    if (isDesktop(context)) {
      return 450;
    } else if (isTablet(context)) {
      return 500;
    }
    return double.infinity;
  }

  static double horizontalPadding(BuildContext context) {
    if (isDesktop(context)) {
      return 40;
    } else if (isTablet(context)) {
      return 30;
    }
    return 16;
  }

  static double verticalPadding(BuildContext context) {
    if (isDesktop(context)) {
      return 80;
    } else if (isTablet(context)) {
      return 60;
    }
    return 40;
  }

  static double titleFontSize(BuildContext context) {
    if (isDesktop(context)) {
      return 32;
    } else if (isTablet(context)) {
      return 28;
    }
    return 26;
  }
}