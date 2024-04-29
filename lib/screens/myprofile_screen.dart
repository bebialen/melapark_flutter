import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:winpark/blocks/getprofiledetails/remote_getprofiledetails_bloc.dart';
import 'package:winpark/blocks/getprofiledetails/remote_getprofiledetails_state.dart';
import 'package:winpark/widgets/screen_builder.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/profile_screen.dart';

import '../widgets/screen_widgets/my_profile_screen/aboutpage.dart';
import '../widgets/screen_widgets/my_profile_screen/mybookingpage.dart';
const Color booking_green = Color(0xFF3E7C0F);

GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
class ProfilePage extends StatelessWidget {

  const ProfilePage({Key? key}) : super(key: key);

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
  void openDrawer() {
    _scaffoldKey.currentState?.openDrawer();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      body: Column(

          children: [
            Expanded(
                flex: 1,
                child: ScreenBuilderWidget(
                  showDrawer: true,
                    openDrawer:openDrawer,
                    pageTitle: const Row(
                      children: [
                        Text(
                          'My profile',
                          style: TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                    child:_buildBody()
                ))
          ]),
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
                  final String text = 'Check out my new Android app: https://play.google.com/store/apps/details?id=com.example.myapp and My IOS app:https://www.apple.com/store/apps/details?id=com.example.myapp';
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
                  _launchPhoneDialer('9895333466');
                },
              ),
              const Divider(), // Add a divider
              ListTile(
                leading: Image.asset(
                  'assets/images/info_icon.png',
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
                onTap: () {
                  // Navigate to the MyBookingPage
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => AboutPage()),
                  );
                },
              ),
              const Divider(), // Add a divider
              ListTile(
                leading: Image.asset(
                  'assets/images/logout_icon.png',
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
                  showLogoutDialog(context);
                },
              ),
            ],
          ),
        ),
    );
  }
  void showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          content: Text('Are you sure you want to logout?'),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
              child: Text('NO', style: TextStyle(
                color: booking_green, // Change color to blue
              ),
              ),
            ),
            TextButton(
              onPressed: () {
                // Perform logout functionality here
                // For demonstration, let's navigate back to the previous screen
                Navigator.of(context).pop(); // Close the dialog
                Navigator.of(context).pop(); // Close the current screen
              },
              child: Text('YES',style:TextStyle(
                color:booking_green,
              )),
            ),
          ],
        );
      },
    );
  }

  _buildBody() {
    return BlocBuilder<RemoteGetProfileDetailsBloc,
        RemoteGetProfileDetailsState>(builder: (_, state) {
      if (state is RemoteGetProfileDetailsLoading) {
        return const Center(child: CupertinoActivityIndicator());
        // return const Center(child: ProfileWidget());
      }
      if (state is RemoteGetProfileDetailsError) {
        return const Center(child: Icon(Icons.refresh));
      }
      if (state is RemoteGetProfileDetailsDone) {
        return Center(
          child: ProfileWidget(
            profileDetailsApiResponse: state.getProfileDetails ,
          ),
        );
      }
      return const SizedBox(
        child: Text('No profile Details available'),
      );
    });
  }
}
