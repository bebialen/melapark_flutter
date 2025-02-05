import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:parkochi/core/constants/Ui_Colors.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class DashedLinePainter extends CustomPainter {
  final double dashWidth; // Width of each dash
  final double dashSpace; // Space between each dash

  DashedLinePainter({required this.dashWidth, required this.dashSpace});

  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = booking_offgrey // Set the color for the dashed line
      ..strokeWidth = 1.0; // Thickness of the dashed line

    // Define the starting point and ending point of the line
    Offset start = Offset(0, size.height / 2);
    Offset end = Offset(size.width, size.height / 2);

    // Draw the dashed line
    double currentPosition = 0;
    while (currentPosition < size.width) {
      double startX = currentPosition;
      double endX = currentPosition + dashWidth;

      if (endX > size.width) {
        endX = size.width; // Limit the end of the dash to the canvas width
      }

      // Draw a dash
      canvas.drawLine(Offset(startX, size.height / 2), Offset(endX, size.height / 2), paint);

      // Move the current position forward by dash width and dash space
      currentPosition += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return false; // Return false since this painter does not need to repaint
  }
}