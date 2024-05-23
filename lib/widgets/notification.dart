import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:winpark/core/constants/text_constants.dart';
import 'package:winpark/models/notification_model.dart';
import 'package:winpark/widgets/screen_widgets/emptywidget.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';


class NotificationWidget extends StatelessWidget {
  final NotificationApiResponse? notificationApiResponse;
  const NotificationWidget({Key? key, required this.notificationApiResponse})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (notificationApiResponse?.notifications.isEmpty ?? true) {
      // If bookingDetails is empty, show the EmptyWidget
      return EmptyWidget(
        title: AppLocalizations.of(context)!.noNotification,
        image: Image.asset(
          'assets/images/no_notification.png',
          height: 80,
          width: 80,), // Provide actual path
      );
    } else {
      return ListView.builder(
        padding: EdgeInsets.all(0),
        itemBuilder: (context, index) {
          final notification = notificationApiResponse?.notifications[index];
          return Container(
            padding: const EdgeInsets.all(10),
            margin: const EdgeInsets.only(left: 12, top: 15, right: 12, bottom: 0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.0),
              color: Theme.of(context).cardTheme.color,
              boxShadow: const [
                BoxShadow(
                  color: Color.fromRGBO(0, 0, 0, 0.23),
                  offset: Offset(0, 0),
                  blurRadius: 3,
                ),
              ],
            ),
            child: Card(
              color: Theme.of(context).cardTheme.color, // Set the background color to white
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.0),
              ),
              elevation: 0,
              shadowColor:Theme.of(context).cardTheme.color, // Change the shadow color to white
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          notification?.notificationType ?? "",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color:Theme.of(context).primaryColor,
                            fontFamily: 'Montserrat-Bold',
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              margin: const EdgeInsets.fromLTRB(0, 0, 4, 0),
                              child: const Icon(
                                CupertinoIcons.clock_fill,
                                color: green,
                                size: 16,
                              ),
                            ),
                            Text(
                              notification?.createdDate ?? "",
                              style: const TextStyle(color: booking_green),
                            ),
                          ],
                        ),
                      ],
                    ),
                    if (notification?.message != null)
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 8, 0, 0),
                        child: Text(
                          notification!.message,
                          style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: Theme.of(context).secondaryHeaderColor,
                              fontFamily: 'Montserrat-Bold'),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          );
        },
        itemCount: notificationApiResponse?.notifications.length,
      );
    }
  }
}
