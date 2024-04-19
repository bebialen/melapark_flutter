import 'package:flutter/material.dart';

class AppBarBuilder {
  static AppBar buildAppBar(context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double appBarHeight = screenHeight * 0.15;
    return AppBar(
      title: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 19.0), // Margin for text
            child: Text(
              'Parkingspaces',
              style: TextStyle(
                color: Colors.white,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 5.0), // Margin for icon
            child: Icon(
              Icons.location_on,
              color: Colors.white,
            ),
          ),
        ],
      ),
      flexibleSpace: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/home_img_bg.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
      toolbarHeight: appBarHeight,
    );
  }
}
