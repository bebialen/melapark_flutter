import 'package:flutter/material.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:winpark/core/constants/text_constants.dart';

class CustomBottomTicketPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      color: Theme.of(context).scaffoldBackgroundColor,
      shadowColor: Theme.of(context).splashColor,
      surfaceTintColor: Theme.of(context).splashColor,
      padding: EdgeInsets.all(8),
      elevation: 8.0,
      child: Row(
        mainAxisAlignment:
            MainAxisAlignment.spaceBetween, // Distribute space evenly
        children: [
          Padding(
            padding:
                const EdgeInsets.only(left: 16.0), // Adjust padding as needed
            child: Text(
              AppLocalizations.of(context)!.
              clickOpen,
              style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  color: Theme.of(context).secondaryHeaderColor),
            ),
          ),

          Center(
            child: GestureDetector(
              onTap: () {
                print('Image button pressed');
              },
              child: Image(
                image: AssetImage(
                    'assets/images/bb_btn_icon.png'),
              ),
            ),
          ),
          Padding(
            padding:
                const EdgeInsets.only(right: 16.0), // Adjust padding as needed
            child: Text(
              AppLocalizations.of(context)!.
              boomBarrier,
              style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  color: Theme.of(context).secondaryHeaderColor),
            ),
          ),
        ],
      ),
    );
  }
}
