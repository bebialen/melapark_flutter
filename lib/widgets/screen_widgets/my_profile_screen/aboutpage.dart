import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../core/constants/text_constants.dart';

class AboutPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Set to false to hide the debug banner
      home: Scaffold(
        appBar: AppBar(
          title: Text(AppLocalizations.of(context)!.aboutWinpark,style: TextStyle(fontSize: 18,fontFamily: "Montserrat-Regular"),),
          leading: IconButton(
            icon: Icon(Icons.arrow_back,color: booking_green,),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
        ),
        body: SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.all(16.0),
            margin: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: booking_white,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: booking_grey.withOpacity(0.5),
                  spreadRadius: 2,
                  blurRadius: 5,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 4,
                      child: Text(AppLocalizations.of(context)!.aboutParaA,
                        style: TextStyle(
                          fontSize: 14.0,
                          color:background_black,
                          fontFamily: 'Montserrat',
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Image.asset(
                        'assets/images/about_car_park.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),

                Container(
                  margin: EdgeInsets.fromLTRB(0, 16, 0, 0),
                  padding: EdgeInsets.zero,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 2,
                        child: Image.asset(
                          'assets/images/about_car_vas.png',
                          fit: BoxFit.cover,
                        ),
                      ),
                      SizedBox(width: 16.0),
                      Expanded(
                        flex: 3,
                        child: Text(
                          AppLocalizations.of(context)!.aboutParaB,
                          style: TextStyle(
                            fontSize: 14.0,
                            color: background_black,
                            fontFamily: 'Montserrat',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
