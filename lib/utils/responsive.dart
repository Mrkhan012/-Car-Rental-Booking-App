import 'package:flutter/material.dart';

class Responsive {
  static late MediaQueryData _mediaQueryData;
  static late double screenWidth;
  static late double screenHeight;
  static late double blockSizeHorizontal;
  static late double blockSizeVertical;
  static late double safeAreaHorizontal;
  static late double safeAreaVertical;
  static late double safeBlockHorizontal;
  static late double safeBlockVertical;
  static late TextScaler textScaler;

  static void init(BuildContext context) {
    _mediaQueryData = MediaQuery.of(context);
    screenWidth = _mediaQueryData.size.width;
    screenHeight = _mediaQueryData.size.height;
    blockSizeHorizontal = screenWidth / 100;
    blockSizeVertical = screenHeight / 100;

    safeAreaHorizontal = _mediaQueryData.padding.left + _mediaQueryData.padding.right;
    safeAreaVertical = _mediaQueryData.padding.top + _mediaQueryData.padding.bottom;
    safeBlockHorizontal = (screenWidth - safeAreaHorizontal) / 100;
    safeBlockVertical = (screenHeight - safeAreaVertical) / 100;
    textScaler = _mediaQueryData.textScaler;
  }

  // Device type checks
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 600;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= 600 &&
      MediaQuery.of(context).size.width < 1200;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= 1200;

  // Responsive width
  static double width(BuildContext context, double percentage) {
    return MediaQuery.of(context).size.width * (percentage / 100);
  }

  // Responsive height
  static double height(BuildContext context, double percentage) {
    return MediaQuery.of(context).size.height * (percentage / 100);
  }

  // Responsive font size
  static double fontSize(BuildContext context, double size) {
    final width = MediaQuery.of(context).size.width;
    if (width < 360) return size * 0.85;
    if (width < 400) return size * 0.9;
    if (width < 600) return size;
    if (width < 900) return size * 1.1;
    return size * 1.2;
  }

  // Responsive padding
  static double padding(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < 360) return 12;
    if (width < 400) return 16;
    if (width < 600) return 20;
    if (width < 900) return 24;
    return 32;
  }

  // Responsive spacing
  static double spacing(BuildContext context, {double multiplier = 1}) {
    final width = MediaQuery.of(context).size.width;
    double base;
    if (width < 360) {
      base = 6;
    } else if (width < 400) {
      base = 8;
    } else if (width < 600) {
      base = 10;
    } else {
      base = 12;
    }
    return base * multiplier;
  }

  // Responsive icon size
  static double iconSize(BuildContext context, {double base = 24}) {
    final width = MediaQuery.of(context).size.width;
    if (width < 360) return base * 0.85;
    if (width < 400) return base * 0.9;
    if (width < 600) return base;
    return base * 1.1;
  }

  // Responsive border radius
  static double borderRadius(BuildContext context, {double base = 16}) {
    final width = MediaQuery.of(context).size.width;
    if (width < 360) return base * 0.8;
    if (width < 600) return base;
    return base * 1.2;
  }

  // Get number of grid columns based on screen width
  static int gridColumns(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < 600) return 1;
    if (width < 900) return 2;
    if (width < 1200) return 3;
    return 4;
  }

  // Get card width for grid layout
  static double cardWidth(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final padding = Responsive.padding(context);
    final columns = gridColumns(context);
    return (width - (padding * 2) - ((columns - 1) * 16)) / columns;
  }
}

// Extension for easier access
extension ResponsiveExtension on BuildContext {
  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;

  bool get isMobile => screenWidth < 600;
  bool get isTablet => screenWidth >= 600 && screenWidth < 1200;
  bool get isDesktop => screenWidth >= 1200;

  double responsiveWidth(double percentage) => screenWidth * (percentage / 100);
  double responsiveHeight(double percentage) => screenHeight * (percentage / 100);

  double get responsivePadding => Responsive.padding(this);
  double responsiveFontSize(double size) => Responsive.fontSize(this, size);
  double responsiveSpacing({double multiplier = 1}) =>
      Responsive.spacing(this, multiplier: multiplier);
}
