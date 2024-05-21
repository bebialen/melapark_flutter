import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:winpark/screens/current_bookings.dart';
import 'package:winpark/widgets/notification.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../core/constants/router_constants.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;

  final Color backgroundColor;

  final Color arrowColor;

  final Color titleColor;

  CustomAppBar({Key? key, required this.title, required this.backgroundColor, required this.arrowColor, required this.titleColor}) : super(key: key);

  @override
  Size get preferredSize => Size.fromHeight(56.0);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor ?? background_offwhite,
      elevation: 0.0,
      leading: IconButton(
        icon: Icon(Icons.arrow_back, color: arrowColor),
        onPressed: () {
        //  GoRouter.of(context).go('/DailyBookings');

        },
      ),
      title: Text(
        title,
        overflow: TextOverflow.ellipsis, // Handle overflow with ellipsis
        style: TextStyle(
          color: titleColor,
          fontSize: 18,
          fontWeight: FontWeight.w500,
        ),
      ),
      centerTitle: false, // Ensure the title is aligned to the start (left)
    );
  }


}

