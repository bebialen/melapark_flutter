import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:geolocator/geolocator.dart';

Future<bool> requestLocationPermission(BuildContext context) async {
  PermissionStatus status = await Permission.location.request();

  // Check the status of the permission request
  if (status.isGranted) {
    // Permission granted

    Position position=await Geolocator.getCurrentPosition();
    print(position);
    // Check if location services are enabled
    bool locationServicesEnabled = await Geolocator.isLocationServiceEnabled();
    if (!locationServicesEnabled) {
      // If location services are not enabled, show dialog to prompt the user
      _promptToEnableLocationServices(context);

      // Re-check location services status after the user returns
      locationServicesEnabled = await Geolocator.isLocationServiceEnabled();
      if (!locationServicesEnabled) {
        return false;
      }
    }
    return true;
  } else {
    // Permission denied
    _showPermissionDialog(context);
    return false;
  }
}

// Function to show a dialog when location permission is denied
void _showPermissionDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text('Location Permission'),
      content: Text('Location permission is required to display parking spaces.'),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text('OK'),
        ),
      ],
    ),
  );
}

// Function to prompt users to enable location services
void _promptToEnableLocationServices(BuildContext context) async {
  bool dialogDismissed = false;

  // Show dialog prompting the user to enable location services
  showDialog(
    context: context,
    builder: (context) {
      // Set up a periodic check for whether location services are enabled
      Future.delayed(const Duration(seconds: 2), () async {
        while (!dialogDismissed) {
          bool locationEnabled = await Geolocator.isLocationServiceEnabled();
          if (locationEnabled) {
            // Close the dialog if location services are enabled
            Navigator.of(context, rootNavigator: true).pop('dialog');
            dialogDismissed = true;
          } else {
            // Wait before checking again
            await Future.delayed(const Duration(seconds: 2));
          }
        }
      });

      return AlertDialog(
        title: Text('Turn On Location Services'),
        content: Text('Location services need to be enabled to display parking spaces.'),
        actions: [
          TextButton(
            onPressed: () async {
              // Open location settings for the user to enable location services
              await Geolocator.openLocationSettings();
            },
            child: Text('Turn On Location'),
          ),
        ],
      );
    },
  );
}
