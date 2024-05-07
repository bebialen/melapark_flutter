import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';

class TicketLayoutWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(1),
        child: Container(
          decoration: BoxDecoration(borderRadius: BorderRadius.only(topRight: Radius.circular(10),topLeft: Radius.circular(10),bottomRight: Radius.circular(10),bottomLeft: Radius.circular(10)),color: background_offwhite,),
          child: Column(
            children: [
              Row(
                children: [
                  Column(
                    children: [
                      Text('Payment ID: 205'),
                      Text('Technopark'),
                      Text('Kazhakoottam'),
                      Divider(height: 2,color: booking_grey500,),
                      Text('Name'),
                      Text('Contact'),
                      Text('Vehicle'),
                      Text('Booking Status'),


                    ],
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
