import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:winpark/models/notification.dart';

const booking_grey = Color(0xFF707070);
const created_date = Color(0xFF3E7C0F);
const sub_title = Color(0xFF707070);

class NotificationWidget extends StatelessWidget {
  final List<NotificationModel> notifications;
  const NotificationWidget({Key? key, required this.notifications})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      // padding: EdgeInsets.symmetric(vertical: 10.0,),
      itemBuilder: (context, index) {
        final notification = notifications[index];
        return Container(
          padding: EdgeInsets.all(10),
          margin: EdgeInsets.only(left: 12, top: 15, right: 12, bottom: 0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.0),
            color: Colors.white,
            boxShadow: [
              BoxShadow(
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
                        notification.notificationType ?? "",
                        style: TextStyle(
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
                            margin: EdgeInsets.fromLTRB(0, 0, 4, 0),
                            child: Icon(
                              CupertinoIcons.clock_fill,
                              color: Colors.green,
                              size: 16,
                            ),
                          ),
                          Text(
                            notification.createdDate ?? "",
                            style: TextStyle(color: created_date),
                          ),
                        ],
                      ),
                    ],
                  ),
                  if (notification.message != null)
                    Container(
                      margin: EdgeInsets.fromLTRB(0, 8, 0, 0),
                      child: Text(
                        notification.message!,
                        style: TextStyle(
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
      itemCount: notifications.length,
    );
  }
}
