import 'package:flutter/widgets.dart';

class ResponsiveHelper {
  // Define breakpoints for responsive design
  static double getWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  static double getHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

  // Get the screen's width as a fraction of a reference width (useful for scaling)
  static double scaleWidth(BuildContext context, double referenceWidth) {
    return getWidth(context) / referenceWidth;
  }

  // Get the screen's height as a fraction of a reference height (useful for scaling)
  static double scaleHeight(BuildContext context, double referenceHeight) {
    return getHeight(context) / referenceHeight;
  }
}
