import 'package:flutter/material.dart';
import 'package:parkochi/core/constants/Ui_Colors.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

enum ButtonShape { rectangular, circular, rounded, semiRounded }

class CustomButton extends StatelessWidget {
  final String text;
  final Color color;
  final Color textColor;
  final String? iconPath;
  final VoidCallback? onPressed;
  final ButtonShape shape;
  final bool disabled;
  final double width;
  final double height;

  const CustomButton({
    required this.text,
    required this.color,
    required this.textColor,
    this.iconPath,
    this.onPressed,
    this.shape = ButtonShape.rectangular,
    this.disabled = false,
    this.width = double.infinity,
    this.height = 50.0,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: TextButton(
        onPressed: disabled ? null : onPressed,
        style: ButtonStyle(
          backgroundColor: MaterialStateProperty.all<Color>(color),
          shape: MaterialStateProperty.all<OutlinedBorder>(
            _getButtonShape(),
          ),
          side: color == booking_white
              ? MaterialStateProperty.all<BorderSide>(
                  BorderSide(color: booking_grey))
              : null,
        ),
        child: _buildButtonContent(),
      ),
    );
  }

  Widget _buildButtonContent() {
    if (iconPath != null) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            iconPath!,
            width: 24,
            height: 24,
          ),
          const SizedBox(width: 8),
          Text(
            text,
            style: TextStyle(
                color: textColor,
                fontSize: 16.0,
                fontWeight: FontWeight.w400,
                letterSpacing: 1.0,fontFamily: 'Segoe UI'),
          ),
        ],
      );
    } else {
      return Text(
        text,
        style: TextStyle(
            color: textColor,
            fontSize: 16.0,
            fontWeight: FontWeight.w400,fontFamily: 'Segoe UI',
            letterSpacing: 1.0),
      );
    }
  }

  OutlinedBorder _getButtonShape() {
    switch (shape) {
      case ButtonShape.circular:
        return const CircleBorder();
      case ButtonShape.rectangular:
        return const RoundedRectangleBorder(
          borderRadius: BorderRadius.zero,
        );
      case ButtonShape.rounded:
        return RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
        );
      case ButtonShape.semiRounded:
        return RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        );
    }
  }
}
