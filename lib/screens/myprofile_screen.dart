import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:parkochi/blocks/getprofiledetails/remote_getprofiledetails_bloc.dart';
import 'package:parkochi/blocks/getprofiledetails/remote_getprofiledetails_state.dart';
import 'package:parkochi/core/constants/Ui_Colors.dart';
import 'package:parkochi/features/auth/presentation/bloc/auth_block.dart';
import 'package:parkochi/widgets/screen_builder.dart';
import 'package:parkochi/widgets/screen_widgets/my_profile_screen/profile_screen.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../blocks/getprofiledetails/remote_getprofiledetails_event.dart';
import '../core/constants/router_constants.dart';
import '../widgets/background_img_widget.dart';
import '../widgets/shared_pref_helper.dart';
final Uri _url = Uri.parse('https://play.google.com/store/apps/details?id=com.csml.elpark_public');

class ProfilePage extends StatefulWidget {
  ProfilePage({Key? key}) : super(key: key);

  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  bool isButtonDisabled = false;
  final InAppReview inAppReview = InAppReview.instance;


  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<RemoteGetProfileDetailsBloc>().add(const getProfileDetails());
    });
  }

  Future<void> requestReview() async {
    // Check if in-app review is available
    final bool isAvailable = await inAppReview.isAvailable();
    print("runnin");
    if (isAvailable) {
      print('is avail');
      // Request a review prompt
      inAppReview.requestReview();
    } else {
      print('In-app review is not available.');
      inAppReview.openStoreListing(appStoreId: "6742733665", );

    }
  }


  Future<void> _launchUrl() async {
    String? url;

    // Check platform and set the appropriate URL
    if (Platform.isAndroid) {
      // Android link
      url = 'https://play.google.com/store/apps/details?id=com.csml.parkochi';
    } else if (Platform.isIOS) {
      // iOS link
      url = "https://itunes.apple.com/in/app/parkochi/id6742733665?mt=8";

      // url = 'https://apps.apple.com/us/app/parkochi/id6742733665';
    } else {
      throw Exception('Unsupported platform');
    }

    // Launch the URL
    if (!await launch(url)) {
      throw Exception('Could not launch $url');
    }
  }
  Future<void> _launchPhoneDialer(
      BuildContext context, String phoneNumber) async {
    final Uri phoneUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );

    if (await canLaunchUrl(phoneUri)) {
      await launchUrl(phoneUri);
    } else {
      throw '${AppLocalizations.of(context)!.launchFailed} $phoneUri';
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
      // backgroundColor: Theme.of(context).unselectedWidgetColor,
      body: Stack(
        children: [

          Column(children: [
            Expanded(
                flex: 1,
                child: ScreenBuilderWidget(
                    showDrawer: true,
                    openDrawer: openDrawer,
                    pageTitle: Row(
                      children: [
                        Text(
                          AppLocalizations.of(context)!.myProfile,
                          style: const TextStyle(
                              color: booking_white,
                              fontFamily: "Segoe UI",
                              fontSize: 16),
                        ),
                      ],
                    ),
                    child: _buildBody(context)))
          ]),
          const BackgroundImageWidget(),
        ],
      ),
      drawer: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle(
          statusBarColor: Theme.of(context)
              .splashColor, // Set your desired status bar color here
          statusBarIconBrightness:
              Brightness.dark, // Adjust based on your app's background
        ),
        child: Container(
          color: Theme.of(context).scaffoldBackgroundColor,
          width: MediaQuery.of(context).size.width *
              0.8, // Adjust the width as needed
          child: Drawer(
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            surfaceTintColor: booking_white,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(0, 30, 0, 0),
              children: [
                ListTile(
                  leading: Image.asset(
                    'assets/images/invite_frnd_icon.png', // Replace 'assets/invite_friend.png' with the correct path to your image
                    width: 24, // Adjust the width as needed
                    height: 24,
                    color: Theme.of(context)
                        .primaryColor, // Adjust the height as needed
                  ),
                  title: Text(
                    AppLocalizations.of(context)!.inviteFriends,
                    style: TextStyle(
                      color: Theme.of(context).primaryColor,
                      fontFamily:
                          'Montserrat-Regular', // Specify Montserrat font
                      fontSize: 14, fontWeight: FontWeight.w500,
                      // fontWeight: FontWeight.bold,
                    ),
                  ),
                  onTap: () {
                    // Define the text to be shared
                    final String text = AppLocalizations.of(context)!.appLink;
                    // Optionally, define a subject for sharing via email
                    final String subject =
                        AppLocalizations.of(context)!.subjects;
                    // Use the share_plus plugin to share the text
                    Share.share(text, subject: subject);
                  },
                ),
                const Divider(), // Add a divider
                ListTile(
                  leading: Image.asset(
                      'assets/images/order_history_icon.png', // Replace 'assets/invite_friend.png' with the correct path to your image
                      width: 24, // Adjust the width as needed
                      height: 24,
                      color: Theme.of(context)
                          .primaryColor // Adjust the height as needed
                      ),
                  title: Text(
                    AppLocalizations.of(context)!.myBooking,
                    style: TextStyle(
                      color: Theme.of(context).primaryColor,
                      fontFamily:
                          'Montserrat-Regular', // Specify Montserrat font
                      fontSize: 14, fontWeight: FontWeight.w500,
                      //     fontWeight: FontWeight.bold,
                    ),
                  ),
                  onTap: () {
                    // Navigate to the MyBookingPag
                    context.pushNamed(RouterPath.myBookingList);
                  },
                ),
                const Divider(), // Add a divider
                ListTile(
                  leading: Image.asset(
                      'assets/images/feedback.png', // Replace 'assets/invite_friend.png' with the correct path to your image
                      width: 24, // Adjust the width as needed
                      height: 24, // Adjust the height as needed
                      color: Theme.of(context).primaryColor),
                  title: Text(
                    AppLocalizations.of(context)!.feedback,
                    style: TextStyle(
                      color: Theme.of(context).primaryColor,
                      fontFamily:
                          'Montserrat-Regular', // Specify Montserrat font
                      fontSize: 14, fontWeight: FontWeight.w500,
                      //    fontWeight: FontWeight.bold,
                    ),
                  ),
                  onTap: requestReview,

                ),
                const Divider(), // Add a divider
                ListTile(
                  leading: Image.asset(
                      'assets/images/support_icon.png', // Replace 'assets/invite_friend.png' with the correct path to your image
                      width: 24, // Adjust the width as needed
                      height: 24, // Adjust the height as needed
                      color: Theme.of(context).primaryColor),
                  title: Text(
                    AppLocalizations.of(context)!.supportCall,
                    style: TextStyle(
                      color: Theme.of(context).primaryColor,
                      fontFamily: 'Montserrat-Regular',
                      fontWeight: FontWeight.w500, // Specify Montserrat font
                      fontSize: 14,
                    ),
                  ),
                  onTap: () {
                    _launchPhoneDialer(context, '9895333466');
                  },
                ),
                const Divider(), // Add a divider
                ListTile(
                  leading: Image.asset('assets/images/info_icon.png',
                      width: 24, // Adjust the width as needed
                      height: 24, // Adjust the height as needed
                      color: Theme.of(context).primaryColor),
                  title: Text(
                    AppLocalizations.of(context)!.aboutWinpark,
                    style: TextStyle(
                      color: Theme.of(context).primaryColor,
                      fontFamily:
                          'Montserrat-Regular', // Specify Montserrat font
                      fontSize: 14, fontWeight: FontWeight.w500,
                      //    fontWeight: FontWeight.bold,
                    ),
                  ),
                  onTap: () {
                    // Navigate to the MyBookingPag
                    context.pushNamed(RouterPath.aboutPage);
                  },
                ),
                const Divider(), // Add a divider
                ListTile(
                  leading: Image.asset('assets/images/logout_icon.png',
                      width: 24, // Adjust the width as needed
                      height: 24, // Adjust the height as needed
                      color: Theme.of(context).primaryColor),
                  title: Text(
                    AppLocalizations.of(context)!.logout,
                    style: TextStyle(
                      color: Theme.of(context).primaryColor,
                      fontFamily:
                          'Montserrat-Regular', // Specify Montserrat font
                      fontSize: 14, fontWeight: FontWeight.w500,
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
          backgroundColor: Theme.of(context).cardTheme.color,

          // surfaceTintColor: Theme.of(context).scaffoldBackgroundColor,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(0),
          ),
          content: Text(
            AppLocalizations.of(context)!.exitQn,
            style: const TextStyle(
              fontSize: 16,
              fontFamily: 'Segoe UI',
            ),
          ),
          actionsPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
          actions: <Widget>[
            Row(mainAxisAlignment: MainAxisAlignment.end, children: [
              TextButton(
                onPressed: () {
                  context.pop(); // Close the dialog
                },
                child: Text(
                  AppLocalizations.of(context)!.no,
                  style: TextStyle(
                    color: Theme.of(context).shadowColor,
                    fontFamily: 'Sergoe UI',
                  ),
                ),
              ),
              //     SizedBox(width: 8), // Add some space between buttons
              TextButton(
                onPressed:  isButtonDisabled ? null :() {
                  setState(() {
                    isButtonDisabled = true;
                  });
                  authenticationBloc.add(LogoutEvent());
                },
                child: Text(AppLocalizations.of(context)!.yes,
                    style: TextStyle(
                      color: Theme.of(context).shadowColor,
                      fontFamily: 'Sergoe UI',
                    )),
              ),
            ])
          ],
        );
      },
    );
  }

  _buildBody(BuildContext context) {
    return BlocBuilder<RemoteGetProfileDetailsBloc,
        RemoteGetProfileDetailsState>(builder: (_, state) {
      if (state is RemoteGetProfileDetailsLoading) {
        return const Center(child: CupertinoActivityIndicator());
      }
      if (state is RemoteGetProfileDetailsError) {
        return Center(
            child: IconButton(
          onPressed: () {
            context
                .read<RemoteGetProfileDetailsBloc>()
                .add(const getProfileDetails());
          },
          icon: Icon(Icons.refresh),
        ));
      }
      if (state is RemoteGetProfileDetailsDone) {
        return ProfileWidget(
          profileDetailsApiResponse: state.getProfileDetails,
        );
      }
      return SizedBox(
        child: Text(
          AppLocalizations.of(context)!.noProfile,
          style: TextStyle(color: Colors.red),
        ),
      );
    });
  }
}
