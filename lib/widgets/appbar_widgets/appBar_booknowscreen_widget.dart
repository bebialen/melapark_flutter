import 'package:flutter/material.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:winpark/widgets/notification.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;

  CustomAppBar({Key? key, required this.title}) : super(key: key);

  @override
  Size get preferredSize => Size.fromHeight(56.0);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: background_offwhite,
      elevation: 0.0,
      leading: IconButton(
        icon: Icon(Icons.arrow_back, color: booking_green),
        onPressed: () {
          Navigator.pop(context);
        },
      ),
      title: Text(
        title,
        overflow: TextOverflow.ellipsis, // Handle overflow with ellipsis
        style: TextStyle(
          color: Colors.black87,
          fontSize: 18,
          fontWeight: FontWeight.w500,
        ),
      ),
      centerTitle: false, // Ensure the title is aligned to the start (left)
    );
  }
}
