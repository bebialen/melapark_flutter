import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../permissions/location_permission/printCurrentLocation.dart';

class AppBarBuilder {
  static AppBar buildAppBar(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double appBarHeight = screenHeight * 0.15;

    return AppBar(
      title: FutureBuilder<String>(
        future: printCurrentLocationName(),
        builder: (context, snapshot) {
          // Check if the future is done and has a value.
          if (snapshot.connectionState == ConnectionState.done &&
              snapshot.hasData) {
            // Use the name of the current location as the AppBar title.
            String locationName = snapshot.data ?? 'Parkingspaces';
            return Row(
              children: [
                // Padding for the text
                Padding(
                  padding: const EdgeInsets.only(left: 19.0),
                  child: Text(
                    locationName,
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                // Padding for the icon
                Padding(
                  padding: const EdgeInsets.only(left: 5.0),
                  child: Icon(
                    Icons.location_on,
                    color: Colors.white,
                  ),
                ),
              ],
            );
          } else {
            // If the future is not done, display a loading state or fallback title.
            return Row(
              children: [
                // Padding for the text
                Padding(
                  padding: const EdgeInsets.only(left: 19.0),
                  child: Text(
                    '',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                // Padding for the icon
                Padding(
                  padding: const EdgeInsets.only(left: 5.0),
                  child: Icon(
                    Icons.location_on,
                    color: Colors.white,
                  ),
                ),
              ],
            );
          }
        },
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
