import 'package:flutter/material.dart';

extension FontSizeExtension on BuildContext {
  double responsiveFontSize(double baseSize) {
    double screenWidth = MediaQuery.of(this).size.width;
    double screenHeight = MediaQuery.of(this).size.height;

    double scaleFactor = (screenWidth + screenHeight) / 2;
    return baseSize * (scaleFactor / 1000);
  }
}
