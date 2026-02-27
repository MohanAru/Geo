import 'package:flutter/material.dart';

class ScreenUtils {
  width(context) => MediaQuery.of(context).size.width;
  height(context) => MediaQuery.of(context).size.height;
}

final screenUtils = ScreenUtils();



class ResponsiveUtils {
  // Calculate width as a percentage of screen width
  static double calculateWidth(BuildContext context, double percentage) {
    return MediaQuery.of(context).size.width * percentage;
  }

  // Calculate height as a percentage of screen height
  static double calculateHeight(BuildContext context, double percentage) {
    return MediaQuery.of(context).size.height * percentage;
  }
}