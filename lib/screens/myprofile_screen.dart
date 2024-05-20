import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:winpark/blocks/getprofiledetails/remote_getprofiledetails_bloc.dart';
import 'package:winpark/blocks/getprofiledetails/remote_getprofiledetails_state.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:winpark/features/auth/presentation/bloc/auth_block.dart';
import 'package:winpark/widgets/screen_builder.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/profile_screen.dart';

import '../core/constants/text_constants.dart';
import '../widgets/screen_widgets/my_profile_screen/aboutpage.dart';
import '../widgets/screen_widgets/my_profile_screen/mybookingpage.dart';

class ProfilePage extends StatelessWidget {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  ProfilePage({Key? key}) : super(key: key);

  Future<void> _launchPhoneDialer(String phoneNumber) async {
    final Uri phoneUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );

    if (await canLaunchUrl(phoneUri)) {
      await launchUrl(phoneUri);
    } else {
      throw '$launchFailed $phoneUri';
    }
  }

  void openDrawer() {
    _scaffoldKey.currentState?.openDrawer();
  }

  @override
  Widget build(BuildContext context) {
    final authBloc = BlocProvider.of<AuthenticationBloc>(context);
    return Scaffold(
      key: _scaffoldKey,
      extendBody: true,
      body: Column(children: [
        Expanded(
            flex: 1,
            child: ScreenBuilderWidget(
                showDrawer: true,
                openDrawer: openDrawer,
                pageTitle: const Row(
                  children: [
                    Text(
                      myProfile,
                      style: TextStyle(color: booking_white),
                    ),
                  ],
                ),
                child: _buildBody()))
      ]),
      drawer: Container(
        color: booking_white,
        width: MediaQuery.of(context).size.width *
            0.8, // Adjust the width as neededDrawer(
        child: Drawer(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(0, 25, 0, 0),
            children: [
              ListTile(
                leading: Image.asset(
                  'assets/images/invite_frnd_icon.png', // Replace 'assets/invite_friend.png' with the correct path to your image
                  width: 24, // Adjust the width as needed
                  height: 24, // Adjust the height as needed
                ),
                title: const Text(
                  inviteFriends,
                  style: TextStyle(
                    color: background_black,
                    fontFamily: 'Montserrat-Regular', // Specify Montserrat font
                    fontSize: 14,
                    // fontWeight: FontWeight.bold,
                  ),
                ),
                onTap: () {
                  // Define the text to be shared
                  final String text = appLink;
                  // Optionally, define a subject for sharing via email
                  final String subject = subjects;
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
                  myBooking,
                  style: TextStyle(
                    color: background_black,
                    fontFamily: 'Montserrat-Regular', // Specify Montserrat font
                    fontSize: 14,
                    //     fontWeight: FontWeight.bold,
                  ),
                ),
                onTap: () {
                  // Navigate to the MyBookingPage
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const MyBookinglist()),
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
                  feedback,
                  style: TextStyle(
                    color: background_black,
                    fontFamily: 'Montserrat-Regular', // Specify Montserrat font
                    fontSize: 14,
                    //    fontWeight: FontWeight.bold,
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
                  supportCall,
                  style: TextStyle(
                    color: background_black,
                    fontFamily: 'Montserrat-Regular', // Specify Montserrat font
                    fontSize: 14,
                    //    fontWeight: FontWeight.bold,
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
                  about,
                  style: TextStyle(
                    color: background_black,
                    fontFamily: 'Montserrat-Regular', // Specify Montserrat font
                    fontSize: 14,
                    //    fontWeight: FontWeight.bold,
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
                  logout,
                  style: TextStyle(
                    color: background_black,
                    fontFamily: 'Montserrat-Regular', // Specify Montserrat font
                    fontSize: 14,
                    //    fontWeight: FontWeight.bold,
                  ),
                ),
                onTap: () {
                  showLogoutDialog(context, authBloc);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void showLogoutDialog(
      BuildContext context, AuthenticationBloc authenticationBloc) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          insetPadding: const EdgeInsets.symmetric(
            horizontal: 20,
          ),
          surfaceTintColor: booking_white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(0),
          ),
          content: const Text(
            exitQn,
            style: TextStyle(
              fontSize: 15,
              fontFamily: 'Montserrat-Regular',
            ),
          ),
          actions: <Widget>[
            Row(mainAxisAlignment: MainAxisAlignment.end, children: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop(); // Close the dialog
                },
                child: const Text(
                  no,
                  style: TextStyle(
                    color: booking_green,
                    fontFamily: 'Montserrat',
                  ),
                ),
              ),
              //     SizedBox(width: 8), // Add some space between buttons
              TextButton(
                onPressed: () {
                  authenticationBloc.add(LogoutEvent());
                },
                child: const Text(yes,
                    style: TextStyle(
                      color: booking_green,
                      fontFamily: 'Montserrat',
                    )),
              ),
            ])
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
            profileDetailsApiResponse: state.getProfileDetails,
          ),
        );
      }
      return const SizedBox(
        child: Text(noProfile),
      );
    });
  }
}
