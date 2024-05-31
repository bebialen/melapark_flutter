import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../core/constants/Ui_Colors.dart';
import '../../../core/constants/text_constants.dart';
import '../../notification.dart';

class BottomAppBarWidget extends StatelessWidget {
  final String? selectedUnitPrice;
  final Function? onTap;
  final bool isDisabled;

  BottomAppBarWidget({required this.selectedUnitPrice, required this.onTap, required this.isDisabled});

  @override
  Widget build(BuildContext context) {
    print('bottomappbarwidget---------${selectedUnitPrice}');
    return Material(
      elevation: 8.0,
      child: Container(
        height: 75,
        color: Theme.of(context).scaffoldBackgroundColor,
        padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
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
                      color: Theme.of(context).secondaryHeaderColor,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  Row(
                    children: [
                      Icon(
                        Icons.currency_rupee_outlined,
                         color:Theme.of(context).secondaryHeaderColor,
                        size: Checkbox.width,
                      ),
                      Text(
                        selectedUnitPrice ?? '0.0',
                        style: TextStyle(
                          color: Theme.of(context).secondaryHeaderColor,
                          fontSize: 18,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              alignment: Alignment.centerRight,
              width: 220,
              height: 50,
              decoration: BoxDecoration(
                color: booking_green,
                borderRadius: BorderRadius.circular(26),
                border: Border.all(
                  color: booking_green,
                ),
              ),
              child: Center(
                child: TextButton(

                  onPressed: isDisabled? null: () {
                    if(!isDisabled && onTap != null){
                      onTap!();
                    }
                  },
                  child: Text(
                    AppLocalizations.of(context)!.confirmPay,
                    style: TextStyle(
                      color: booking_white,
                      fontSize: 18,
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
