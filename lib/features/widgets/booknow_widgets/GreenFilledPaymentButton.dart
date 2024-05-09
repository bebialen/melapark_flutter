import 'package:flutter/material.dart';

import '../../../core/constants/text_constants.dart';
const Color booking_green = Color(0xFF3E7C0F);
const Color booking_white = Color(0xFFFFFFFF);

class ConfirmPayButton extends StatelessWidget {
  final VoidCallback onPressed;

  const ConfirmPayButton({Key? key, required this.onPressed}) : super(key: key);

  @override
    Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Container(
            margin: EdgeInsets.all(25),
            child: GestureDetector(
              child: Container(
                height: 40,
                width: 180,
                decoration: BoxDecoration(
                  color: booking_green,
                  borderRadius: BorderRadius.circular(20), // Set border radius
                ),
                child: Center(
                  child: Text(
                    confirmPay,
                    style: TextStyle(
                      color: booking_white,
                      fontFamily: 'Montserrat',
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
  }
