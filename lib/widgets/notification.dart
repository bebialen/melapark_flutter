import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:winpark/models/notification.dart';
import 'package:winpark/models/notification_model.dart';

const booking_grey = Color(0xFF707070);
const created_date = Color(0xFF3E7C0F);
const sub_title = Color(0xFF707070);

class NotificationWidget extends StatelessWidget {
  final NotificationApiResponse? notificationApiResponse;
  const NotificationWidget({Key? key, required this.notificationApiResponse})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      // padding: EdgeInsets.symmetric(vertical: 10.0,),
      itemBuilder: (context, index) {
        final notification = notificationApiResponse?.notifications[index];
        return Container(
          padding: const EdgeInsets.all(10),
          margin:
              const EdgeInsets.only(left: 12, top: 15, right: 12, bottom: 0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.0),
            color: Colors.white,
            boxShadow: [
              const BoxShadow(
                color: Color.fromRGBO(0, 0, 0, 0.23),
                offset: Offset(0, 0),
                blurRadius: 3,
              ),
            ],
          ),
          child: Card(
            color: Colors.white, // Set the background color to white
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.0),
            ),
            elevation: 0,
            shadowColor: Colors.white, // Change the shadow color to white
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
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: booking_grey,
                          fontFamily: 'Montserrat',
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
                              color: Colors.green,
                              size: 16,
                            ),
                          ),
                          Text(
                            notification?.createdDate ?? "",
                            style: const TextStyle(color: created_date),
                          ),
                        ],
                      ),
                    ],
                  ),
                  if (notification?.message != null)
                    Container(
                      margin: const EdgeInsets.fromLTRB(0, 8, 0, 0),
                      child: Text(
                        notification!.message!,
                        style: const TextStyle(
                            fontSize: 13,
                            color: sub_title,
                            fontFamily: 'Segoe UI'),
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
