import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:parkochi/blocks/getprofiledetails/remote_getprofiledetails_bloc.dart';
import 'package:parkochi/blocks/getprofiledetails/remote_getprofiledetails_event.dart';
import 'package:parkochi/core/constants/text_constants.dart';
import 'package:parkochi/core/crypto_helper.dart';
import 'package:parkochi/data_sources/bookings_api_service.dart';
import 'package:parkochi/main.dart';
import 'package:parkochi/widgets/screen_widgets/my_profile_screen/personal_info_edit_page/phonenumber_textfield_widget.dart';
import 'package:parkochi/widgets/screen_widgets/my_profile_screen/personal_info_edit_page/text_field_widget.dart';
import 'package:parkochi/widgets/shared_pref_helper.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../blocks/getprofiledetails/remote_getprofiledetails_state.dart';
import '../../../../injection_container.dart';
import '../../../../models/GetProfileDetails.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter/cupertino.dart';
import 'change_profile_picture_widget.dart';

class ProfileEditWidget extends StatefulWidget {
  final UserProfile? userProfile;
  final BookingsService bookingsService;
  // final CryptoHelper? cryptoHelper;
  // final cryptoHelper = sl<CryptoHelper>(); // Retrieve instance

  ProfileEditWidget({Key? key, this.userProfile})
      : bookingsService = BookingsService(Dio()),
        super(key: key);

  @override
  _ProfileEditWidgetState createState() => _ProfileEditWidgetState();
}

class _ProfileEditWidgetState extends State<ProfileEditWidget> {
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;
  late TextEditingController imageController;
  File? pickedImageFile;
  String imageUrl = "";

  String? nameError;
  String? emailError;
  String? phoneError;
  final String _googleFormUrl = "https://docs.google.com/forms/d/e/1FAIpQLSdJaI0tO6bnXaVsAtzOo9zmeWMidYb229Jenrbi9NBy62vSxQ/viewform?usp=sharing";

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController();
    emailController = TextEditingController();
    phoneController = TextEditingController();
    imageController = TextEditingController();
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    imageController.dispose();
    super.dispose();
  }

  // Function to launch the URL
  Future<void> _launchUrl() async {
    if (await canLaunch(_googleFormUrl)) {
      await launch(_googleFormUrl);
    } else {
      throw 'Could not launch $_googleFormUrl';
    }
  }

  // Function to show confirmation dialog
  void _showDeletionConfirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          surfaceTintColor: Theme.of(context).scaffoldBackgroundColor,
          title: Text('Account Deletion'),

          content: Text(
              'You will be redirected to a webpage to request account deletion'),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
              child: Text('No'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
                _launchUrl(); // Launch the URL to request deletion
              },
              child: Text('Yes'),
            ),
          ],
        );
      },
    );
  }

  bool isValidEmail(String email) {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.(com|org|net|edu|gov|mil|info|biz|io|co|us|uk|de|jp|cn|in|fr|au|ru|br|za|xyz)$',
      caseSensitive: false,
    );
    return emailRegex.hasMatch(email);
  }

  void validateAndSave() async {
    setState(() {
      nameError = nameController.text.isEmpty
          ? AppLocalizations.of(context)!.nameVal
          : null;
      // if (emailController.text.isEmpty) {
      //   emailError = AppLocalizations.of(context)!.emailVal;
      // } else if (!isValidEmail(emailController.text)) {
      //   emailError = AppLocalizations.of(context)!.invalidEmail;
      // } else {
      //   emailError = null;
      // }

      if (emailController.text.isNotEmpty) {
        if (isValidEmail(emailController.text)) {
          emailError = null;
        } else {
          emailError = AppLocalizations.of(context)!.invalidEmail;
        }
      } else if (emailController.text.isEmpty) {
        emailError = null;
      }
    });

    if (nameError != null || emailError != null) {
      return;
    }

    try {
      final token = await SharedPreferencesHelper.getLoginToken();
      // Map<String, dynamic> requestBody = {
      //   "fullname": nameController.text,
      //   "imgurl": imageController.text,
      //   "email": emailController.text,
      //   "address": "random one",
      // };
      //
      // if (pickedImageFile != null) {
      //   requestBody['imgurl'] = imageUrl;
      // }
      //
      // await widget.bookingsService.editProfileDetails(token: token,requestBody:widget.cryptoHelper?.encrypt(requestBody.toString()));
      Map<String, dynamic> requestBody = {
        "fullname": nameController.text,
        "imgurl": imageController.text,
        "email": emailController.text,
        "address": "random one",
      };
      // print("the request body is ${requestBody}");
      if (pickedImageFile != null) {
        requestBody['imgurl'] = imageUrl;
      }

      // Convert request body to JSON string before encryption
      String jsonRequest = jsonEncode(requestBody);
      // print(jsonRequest);
      // printnt("CryptoHelper instance: ${widget.cryptoHelper}");

      // Encrypt the JSON string
      //   String?String encryptedData = widget.cryptoHelper?.encrypt(jsonRequest);
      //   print("the encryption is ${encryptedData}");

      // Prepare the final body to send
      // Map<String, dynamic> finalRequestBody = {
      //   "data": encryptedData,
      // };

      // print("final request body ${finalRequestBody}");
      await widget.bookingsService
          .editProfileDetails(requestBody, token // Ensure it's still a Map
              );
      if (context.mounted) {
        context.pop();
        context
            .read<RemoteGetProfileDetailsBloc>()
            .add(const getProfileDetails());
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.profileSuccess),
          duration: const Duration(seconds: 2),
        ),
      );
    } catch (error) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content:
              Text('${AppLocalizations.of(context)!.profileFailed} $error'),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;

    // You can adjust the height of the SizedBox based on the screen height
    double responsiveHeight = screenHeight * 0.1;
    return Theme(
      data: Theme.of(context).copyWith(
        textSelectionTheme: TextSelectionThemeData(
          cursorColor: Theme.of(context).indicatorColor,
          selectionColor: Theme.of(context)
              .indicatorColor
              .withOpacity(0.5), // Color of the selected text background
          selectionHandleColor: Theme.of(context)
              .indicatorColor, // Color of the text selection handles
        ),
      ),
      child: BlocListener<RemoteGetProfileDetailsBloc,
          RemoteGetProfileDetailsState>(
        listener: (_context, state) {
          if (state is RemoteGetProfileDetailsDone) {
            final getProfileDetail = state.getProfileDetails?.userProfiles[0];
            if (getProfileDetail?.phone == null ||
                getProfileDetail?.phone == '') {
              MyApp.scaffoldMessengerKey.currentState?.showSnackBar(
                SnackBar(
                  content: Text(AppLocalizations.of(context)!.updatePnnum),

                  duration: Duration(seconds: 3), // Adjust duration as needed
                  action: SnackBarAction(
                    label: AppLocalizations.of(context)!.close,
                    onPressed: () {
                      // Code to execute when the close button is pressed
                      MyApp.scaffoldMessengerKey.currentState
                          ?.hideCurrentSnackBar();
                    },
                  ),
                ),
              );
            }
          }
        },
        child: Scaffold(
          appBar: AppBar(
            centerTitle: false,
            backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
            surfaceTintColor: Theme.of(context).appBarTheme.backgroundColor,
            title: Text(AppLocalizations.of(context)!.changeProfile),
            titleTextStyle: TextStyle(
              color: Theme.of(context).appBarTheme.titleTextStyle?.color,
              fontSize: 20,
              fontFamily: 'Segoe UI',
            ),
            leading: Platform.isIOS
                ? CupertinoNavigationBarBackButton(
                    // iOS-specific back button
                    onPressed: () {
                      context
                          .read<RemoteGetProfileDetailsBloc>()
                          .add(const getProfileDetails());
                      GoRouter.of(context).pop();
                    },
                    color: Theme.of(context).splashColor,
                  )
                : IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () {
                      context
                          .read<RemoteGetProfileDetailsBloc>()
                          .add(const getProfileDetails());
                      GoRouter.of(context).pop();
                    },
                    color: Theme.of(context).splashColor,
                  ),
            actions: [
              TextButton(
                onPressed: validateAndSave,
                child: Text(
                  AppLocalizations.of(context)!.save,
                  style: TextStyle(
                      color: Theme.of(context).splashColor,
                      fontFamily: 'Segoe UI',
                      fontSize: 20),
                ),
              ),
            ],
          ),
          body: BlocConsumer<RemoteGetProfileDetailsBloc,
              RemoteGetProfileDetailsState>(
            listener: (context, state) {
              if (state is RemoteGetProfileDetailsDone) {
                final getProfileDetails =
                    state.getProfileDetails?.userProfiles[0];
                nameController.text = getProfileDetails?.fullName ?? '';
                emailController.text = getProfileDetails?.email ?? '';
                imageController.text = getProfileDetails?.imageUrl ?? "";
                phoneController.text = getProfileDetails?.phone ?? '';
              }
            },
            builder: (context, state) {
              if (state is RemoteGetProfileDetailsLoading) {
                return Center(child: CircularProgressIndicator());
              } else if (state is RemoteGetProfileDetailsDone) {
                if (imageController.text != null) {
                } else {}
                return SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        ChangeProfilePicture(
                          image: imageController.text ??
                              'assets/images/user_propic.png',
                          onImageChanged: (File imageFile, String image) {
                            setState(() {
                              pickedImageFile = imageFile;
                              imageUrl = image;
                            });
                          },
                        ),
                        const SizedBox(height: 20),
                        CircularTextField(
                          controller: nameController,
                          hintText: AppLocalizations.of(context)!.name,
                          labelText: AppLocalizations.of(context)!.name,
                          errorText: nameError,
                          keyboardType: TextInputType.text,
                        ),
                        const SizedBox(height: 10),
                        CircularTextField(
                          controller: emailController,
                          hintText: AppLocalizations.of(context)!.email,
                          labelText: AppLocalizations.of(context)!.email,
                          errorText: emailError,
                          keyboardType: TextInputType.emailAddress,
                        ),
                        const SizedBox(height: 10),
                        PhoneNumberTextField(
                          controller: phoneController,
                          labelText: AppLocalizations.of(context)!.phone,
                          prefixText: '+91',
                          errorText: phoneError,
                        ),
                        SizedBox(height: responsiveHeight),
                        // Spacer(),
                        Center(
                          child: ElevatedButton.icon(
                            onPressed: () {
                              // Show the confirmation dialog when the button is clicked
                              _showDeletionConfirmationDialog(context);
                            },
                            icon: Icon(
                              Icons.delete, // Delete icon for visual indication
                              color: Colors.red,
                            ),
                            label: Text(
                              'Request Account Deletion',
                              style: TextStyle(
                                color: Colors.red,
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                               backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                              // primary: Theme.of(context).accentColor, // Button background color
                              // onPrimary: Colors.white, // Text and icon color
                              padding: EdgeInsets.symmetric(
                                  horizontal: 24,
                                  vertical: 12), // Button padding
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8), // Rounded corners
                                side: BorderSide(
                                  color: Colors.red, // Border color
                                  width: 1, // Border width
                                ),
                              ),
                              // shape: RoundedRectangleBorder(
                              //   borderRadius:
                              //       BorderRadius.circular(8), // Rounded corners
                              // ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              } else if (state is RemoteGetProfileDetailsError) {
                return Center(
                  child: Text(AppLocalizations.of(context)!.profileFailed),
                );
              }
              return Container();
            },
          ),
        ),
      ),
    );
  }
}
