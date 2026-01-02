import 'package:flutter/material.dart';

/// Responsive helper utility for handling different screen sizes
class ResponsiveHelper {
  /// Breakpoint for tablets (600dp is a common tablet breakpoint)
  static const double tabletBreakpoint = 600;

  /// Check if the current device is a tablet or iPad
  static bool isTablet(BuildContext context) {
    final shortestSide = MediaQuery.of(context).size.shortestSide;
    return shortestSide >= tabletBreakpoint;
  }

  /// Check if the current device is mobile
  static bool isMobile(BuildContext context) {
    return !isTablet(context);
  }

  /// Get responsive padding based on device type
  static EdgeInsets getPadding(BuildContext context) {
    if (isTablet(context)) {
      return const EdgeInsets.all(32);
    }
    return const EdgeInsets.all(16);
  }

  /// Get responsive horizontal padding
  static EdgeInsets getHorizontalPadding(BuildContext context) {
    if (isTablet(context)) {
      return const EdgeInsets.symmetric(horizontal: 48);
    }
    return const EdgeInsets.symmetric(horizontal: 24);
  }

  /// Get responsive vertical padding
  static EdgeInsets getVerticalPadding(BuildContext context) {
    if (isTablet(context)) {
      return const EdgeInsets.symmetric(vertical: 32);
    }
    return const EdgeInsets.symmetric(vertical: 16);
  }

  /// Get responsive font size multiplier
  static double getFontSizeMultiplier(BuildContext context) {
    if (isTablet(context)) {
      return 1.3;
    }
    return 1.0;
  }

  /// Get responsive icon size
  static double getIconSize(BuildContext context, {double baseSize = 48}) {
    if (isTablet(context)) {
      return baseSize * 1.5;
    }
    return baseSize;
  }

  /// Get responsive spacing
  static double getSpacing(BuildContext context, {double baseSpacing = 16}) {
    if (isTablet(context)) {
      return baseSpacing * 1.5;
    }
    return baseSpacing;
  }

  /// Get max content width for tablets
  static double getMaxContentWidth(BuildContext context) {
    if (isTablet(context)) {
      return 1000;
    }
    return double.infinity;
  }

  /// Get grid cross axis count
  static int getGridCrossAxisCount(BuildContext context) {
    if (isTablet(context)) {
      return 3;
    }
    return 2;
  }
}
