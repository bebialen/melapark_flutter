import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:winpark/blocks/getprofiledetails/remote_getprofiledetails_bloc.dart';
import 'package:winpark/blocks/getprofiledetails/remote_getprofiledetails_event.dart';
import 'package:winpark/core/constants/text_constants.dart';
import 'package:winpark/data_sources/bookings_api_service.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/personal_info_edit_page/change_profile_picture_widget.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/personal_info_edit_page/phonenumber_textfield_widget.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/personal_info_edit_page/text_field_widget.dart';
import 'package:winpark/widgets/shared_pref_helper.dart';

import '../../../../models/GetProfileDetails.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import 'package:flutter/cupertino.dart';

class ProfileEditWidget extends StatefulWidget {
  final UserProfile? userProfile;
  final BookingsService bookingsService;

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
  File? pickedImageFile;
  String imageUrl = ""; // Define pickedImageFile variable

  String? nameError;
  String? emailError;
  String? phoneError;

  @override
  void initState() {
    super.initState();

    nameController =
        TextEditingController(text: widget.userProfile?.fullName ?? '');
    emailController =
        TextEditingController(text: widget.userProfile?.email ?? '');
    phoneController =
        TextEditingController(text: widget.userProfile?.phone ?? '');
  }

  void validateAndSave() async {
    context.read<RemoteGetProfileDetailsBloc>().add(const getProfileDetails());
    setState(() {
      nameError = nameController.text.isEmpty
          ? AppLocalizations.of(context)!.nameVal
          : null;
      emailError = emailController.text.isEmpty
          ? AppLocalizations.of(context)!.emailVal
          : null;
      // phoneError = phoneController.text.isEmpty ? 'Phone number cannot be empty' : null;
    });

    if (nameError != null || emailError != null) {
      return;
    }

    // Make a POST request using the service
    try {
      final token = await SharedPreferencesHelper.getLoginToken();
      Map<String, dynamic> requestBody = {
        "token": token,
        "fullname": nameController.text,
        "imgurl": imageUrl,
        "email": emailController.text,
        "address": "random one",
      };

      // Send the updated image file along with the request body
      if (pickedImageFile != null) {
        requestBody['imgurl'] = imageUrl;
      }

      await widget.bookingsService.editProfileDetails(requestBody);
      if (context.mounted) {
        // RemoteGetProfileDetailsBloc
        context.pop();
        context
            .read<RemoteGetProfileDetailsBloc>()
            .add(const getProfileDetails());
      }

      // Show a snackbar to indicate successful saving
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.profileSuccess),
          duration: const Duration(seconds: 2),
        ),
      );
    } catch (error) {
      print('Error: $error');

      // Show a snackbar to indicate an error occurred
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
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        title: Text(AppLocalizations.of(context)!.changeProfile),
        titleTextStyle: TextStyle(
            color: Theme.of(context).appBarTheme.titleTextStyle?.color,
            fontSize: 20),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            context
                .read<RemoteGetProfileDetailsBloc>()
                .add(const getProfileDetails());

            // Navigate back when the back button is pressed
            context.pop();
          },
          color: Theme.of(context).splashColor,
        ),
        actions: [
          TextButton(
            onPressed: () {
              validateAndSave();
            },
            child: Text(
              AppLocalizations.of(context)!.save,
              style: TextStyle(color: Theme.of(context).splashColor),
            ),
          ),
        ],
      ),
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ChangeProfilePicture(
                image: widget.userProfile?.imageUrl ?? '',
                onImageChanged: (File imageFile, String image) {
                  setState(() {
                    pickedImageFile = imageFile;
                    imageUrl = image;
                  });
                },
              ),
              const SizedBox(height: 50),
              const SizedBox(height: 50),
              CircularTextField(
                controller: nameController,
                hintText: AppLocalizations.of(context)!.name,
                labelText: AppLocalizations.of(context)!.name,
                errorText: nameError,
              ),
              const SizedBox(height: 10),
              CircularTextField(
                controller: emailController,
                hintText: AppLocalizations.of(context)!.email,
                labelText: AppLocalizations.of(context)!.email,
                errorText: emailError,
              ),
              const SizedBox(height: 10),
              PhoneNumberTextField(
                controller: phoneController,
                labelText: phone,
                prefixText: '+91',
                errorText: phoneError,
              ),
              const SizedBox(height: 10),
            ],
// >>>>>>> f589b80c709336e77a683eae88b5b8cc8a88c558
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    // Dispose controllers when the widget is disposed
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }
}
