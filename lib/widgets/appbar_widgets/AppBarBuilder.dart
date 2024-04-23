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
          if (snapshot.connectionState == ConnectionState.done &&
              snapshot.hasData) {
            String locationName = snapshot.data ?? 'Parkingspaces';
            return Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 19.0),
                  child: Text(
                    locationName,
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(left: 5.0),
                  child: Icon(
                    Icons.location_on,
                    color: Colors.white,
                  ),
                ),
              ],
            );
          } else {
            return const Row(
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 19.0),
                  child: Text(
                    'No GPS',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 5.0),
                  child: Icon(
                    Icons.location_off,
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
            decoration: const BoxDecoration(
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
