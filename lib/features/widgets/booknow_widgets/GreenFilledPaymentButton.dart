import 'package:flutter/material.dart';

import '../../../core/constants/Ui_Colors.dart';
import '../../../core/constants/text_constants.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';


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
                //padding: EdgeInsets.fromLTRB(left, top, right, bottom),
                height: 40,
               width: 180,
                decoration: BoxDecoration(
                  color: booking_green,
                  borderRadius: BorderRadius.circular(20), // Set border radius
                ),
                child: Center(
                  child: Text(
                    AppLocalizations.of(context)!.confirmPay,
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
