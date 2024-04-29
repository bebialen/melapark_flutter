import 'package:flutter/material.dart';

class RibbonButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  RibbonButton({Key? key, required this.text, required this.onTap}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 20,
        child: Center(
          child: Text(text),
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(topLeft: Radius.circular(10)),
          border: Border.all(color: Colors.green),
        ),
        width: 100,
      ),
    );
  }
}
