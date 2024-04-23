import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import 'mybookingpage.dart';


class DrawerProfilePage extends StatelessWidget {
  const DrawerProfilePage({Key? key});

  Future<void> _launchPhoneDialer(String phoneNumber) async {
    final Uri phoneUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );

    if (await canLaunchUrl(phoneUri)) {
      await launchUrl(phoneUri);
    } else {
      throw 'Could not launch $phoneUri';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('Menu Page'),
        ),
    drawer: Drawer(
      child: ListView(
        padding: const EdgeInsets.all(5.0),
        children: [
          ListTile(
            leading: Image.asset(
              'assets/images/invite_frnd_icon.png', // Replace 'assets/invite_friend.png' with the correct path to your image
              width: 24, // Adjust the width as needed
              height: 24, // Adjust the height as needed
            ),
            title: const Text(
              'Invite Friends',
              style: TextStyle(
                color: Colors.black,
                fontFamily: 'Montserrat', // Specify Montserrat font
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
            onTap: () {
              // Define the text to be shared
              final String text = 'Check out my new app: https://play.google.com/store/apps/details?id=com.example.myapp';
              // Optionally, define a subject for sharing via email
              final String subject = 'Invite to My App';
              // Use the share_plus plugin to share the text
              Share.share(text, subject: subject);
            },
          ),
          const Divider(), // Add a divider
          ListTile(
            leading: Image.asset(
              'assets/images/order_history_icon.png', // Replace 'assets/invite_friend.png' with the correct path to your image
              width: 24, // Adjust the width as needed
              height: 24, // Adjust the height as needed
            ),
            title: const Text(
              'My Booking',
              style: TextStyle(
                color: Colors.black,
                fontFamily: 'Montserrat', // Specify Montserrat font
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
            onTap: () {
              // Navigate to the MyBookingPage
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => MyBookinglist()),
              );
            },
          ),
          const Divider(), // Add a divider
          ListTile(
            leading: Image.asset(
              'assets/images/feedback.png', // Replace 'assets/invite_friend.png' with the correct path to your image
              width: 24, // Adjust the width as needed
              height: 24, // Adjust the height as needed
            ),
            title: const Text(
              'Feedback/Reviews',
              style: TextStyle(
                color: Colors.black,
                fontFamily: 'Montserrat', // Specify Montserrat font
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const Divider(), // Add a divider
          ListTile(
            leading: Image.asset(
              'assets/images/support_icon.png', // Replace 'assets/invite_friend.png' with the correct path to your image
              width: 24, // Adjust the width as needed
              height: 24, // Adjust the height as needed
            ),
            title: const Text(
              'Support Call',
              style: TextStyle(
                color: Colors.black,
                fontFamily: 'Montserrat', // Specify Montserrat font
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
            onTap: () {
              _launchPhoneDialer('123456987');
            },
          ),
          const Divider(), // Add a divider
          ListTile(
            leading: Image.asset(
              'assets/images/info_icon.png', // Replace 'assets/invite_friend.png' with the correct path to your image
              width: 24, // Adjust the width as needed
              height: 24, // Adjust the height as needed
            ),
            title: const Text(
              'About',
              style: TextStyle(
                color: Colors.black,
                fontFamily: 'Montserrat', // Specify Montserrat font
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const Divider(), // Add a divider
          ListTile(
            leading: Image.asset(
              'assets/images/logout_icon.png', // Replace 'assets/invite_friend.png' with the correct path to your image
              width: 24, // Adjust the width as needed
              height: 24, // Adjust the height as needed
            ),
            title: const Text(
              'Logout',
              style: TextStyle(
                color: Colors.black,
                fontFamily: 'Montserrat', // Specify Montserrat font
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
            onTap: () {
              // Add functionality here for logout
            },
          ),
        ],
      ),
    ),
    );
  }
}
