import 'package:flutter/material.dart';

import 'package:winpark/core/constants/Ui_Colors.dart';

import '../../../core/constants/text_constants.dart';
import '../../notification.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class BottomAppBarWidget extends StatefulWidget {
  final String? selectedUnitPrice;
  final Function onTap;

  BottomAppBarWidget({required this.selectedUnitPrice, required this.onTap, DateTime? selectedDate});

  @override
  State<BottomAppBarWidget> createState() => _BottomAppBarWidgetState();
}

class _BottomAppBarWidgetState extends State<BottomAppBarWidget> {
  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 8.0,
      child: Container(
        height: 75,
        color: Theme.of(context).scaffoldBackgroundColor, // Set the background color to white
        padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        // Optional padding
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Total and amount section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    AppLocalizations.of(context)!.total,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: booking_grey500,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  Row(
                    children: [
                      Icon(
                        Icons.currency_rupee_outlined,
                        color: booking_grey500,
                        size: Checkbox.width,
                      ),
                      Text(
                        widget.selectedUnitPrice ?? '0.0', // Use the received selectedUnitPrice or show '0.0' if null
                        style: TextStyle(
                          color: booking_grey500,
                          fontSize: 18, // Set the desired font size
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Confirm Pay button section
            Container(
              alignment: Alignment.centerRight,
              width: 220,
              height: 50,
              decoration: BoxDecoration(
                color: booking_green, // Set button background color
                borderRadius: BorderRadius.circular(26),
                border: Border.all(
                  color: booking_green,
                ),
              ),
              child: Center(
                child: TextButton(
                  onPressed: () {
                    // Add functionality for the button tap
                    widget.onTap();
                  },
                  child: Text(
                    AppLocalizations.of(context)!.confirmPay,
                    style: TextStyle(
                      color: booking_white,
                      fontSize: 18, // Set font size for button text
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}