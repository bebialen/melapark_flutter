import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:parkochi/core/constants/Ui_Colors.dart';
import 'package:parkochi/widgets/Custom_list.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class RibbonButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  RibbonButton({Key? key, required this.text, required this.onTap}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.fromLTRB(10, 0, 65, 0),
        //height: 22,
        decoration: BoxDecoration(
          color: booking_green,
          borderRadius: BorderRadius.only(topLeft: Radius.circular(15)),
          border: Border.all(color:booking_green ),
        ),
        child: Center(
          child: Text(text ,style: TextStyle(color: booking_white),
      //      textAlign: TextAlign.right, // Align text to the right
            overflow: TextOverflow.clip, // Handle overflow
             maxLines: 1, // Ensure the text stays on one line
          ),
        ),
      ),
    );
  }
}

