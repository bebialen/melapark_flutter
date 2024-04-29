import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:winpark/widgets/Custom_list.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/colours.dart';

class RibbonButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  RibbonButton({Key? key, required this.text, required this.onTap}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 22,
        child: Center(
          child: Text(text ,style: TextStyle(color: Colors.white),),
        ),
        decoration: BoxDecoration(
          color: Colors.green.shade800,
          borderRadius: BorderRadius.only(topLeft: Radius.circular(15)),
          border: Border.all(color:Colors.green.shade800 ),
        ),
        width: 100,
      ),
    );
  }
}
