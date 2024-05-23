import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/getprofiledetails/remote_getprofiledetails_bloc.dart';
import 'package:winpark/blocks/getprofiledetails/remote_getprofiledetails_event.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:winpark/core/constants/constants.dart';
import 'package:winpark/core/constants/text_constants.dart';
import 'package:winpark/data_sources/bookings_api_service.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/personal_info_edit_page/change_profile_picture_widget.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/personal_info_edit_page/phonenumber_textfield_widget.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/personal_info_edit_page/text_field_widget.dart';
import 'package:winpark/widgets/shared_pref_helper.dart';

import '../../../../models/GetProfileDetails.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import 'package:flutter/cupertino.dart';

import 'package:go_router/go_router.dart';

import 'package:winpark/blocks/updatePhoneNumber_bloc/updatePhoneNumber_bloc.dart';
import 'package:winpark/blocks/updatePhoneNumber_bloc/updatePhoneNumber_event.dart';
import 'package:winpark/blocks/updatePhoneNumber_bloc/updatePhoneNumber_state.dart';
import '../../../../../core/constants/Ui_Colors.dart';
import '../../../../../core/constants/asset_constants.dart';
import '../../../../../core/constants/text_constants.dart';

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
  File? pickedImageFile; // Define pickedImageFile variable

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
    context.read<RemoteGetProfileDetailsBloc>().add(getProfileDetails());
    setState(() {
      nameError = nameController.text.isEmpty ? AppLocalizations.of(context)!.
      nameVal : null;
      emailError = emailController.text.isEmpty ?AppLocalizations.of(context)!.
      emailVal : null;
      // phoneError = phoneController.text.isEmpty ? 'Phone number cannot be empty' : null;
    });

    if (nameError != null || emailError != null ) {
      return;
    }

    // Make a POST request using the service
    try {
      final token = await SharedPreferencesHelper.getLoginToken();
      Map<String, dynamic> requestBody = {
        "token": token,
        "fullname": nameController.text,
        "imgurl": pickedImageFile,
        "email": emailController.text,
        "address": "random one",
      };

      // Send the updated image file along with the request body
      if (pickedImageFile != null) {
        requestBody['imgurl'] = pickedImageFile?.path ?? '';
      }

      await widget.bookingsService.editProfileDetails(requestBody);
      Navigator.pop(context);

      // Show a snackbar to indicate successful saving
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.profileSuccess),
          duration: Duration(seconds: 2),
        ),
      );
    } catch (error) {
      print('Error: $error');

      // Show a snackbar to indicate an error occurred
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${AppLocalizations.of(context)!.profileFailed} $error'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
// <<<<<<< HEAD
//     // final CustomThemeExtension customTheme = Theme.of(context).extension<CustomThemeExtension>()!;
//     return BlocListener<RemoteUpdatePhoneNumberBloc, RemoteUpdatePhoneNumberState>(
//       listener: (context, state) {
//         if (state is RemoteUpdatePhoneNumberDone) {
//           context.read<RemoteGetProfileDetailsBloc>().add(getProfileDetails());
//           Navigator.pop(context); // Use Navigator.pop to go back
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text('Profile updated successfully')),
//           );}
//         // } else if (state is RemoteUpdatePhoneNumberError) {
//         //   ScaffoldMessenger.of(context).showSnackBar(
//         //     SnackBar(content: Text('Failed to update profile: ${state.message}')),
//         //   );
//         // }
//       },
//       child: Scaffold(
//         appBar: AppBar(
//           backgroundColor: booking_white,
//           title: Text(changeProfile),
//           leading: IconButton(
//             icon: Icon(Icons.arrow_back),
//             onPressed: () {
//               GoRouter.of(context).go('/profileScreen');
//               // Navigate back when the back button is pressed
//               // Navigator.pop(context);
//             },
// =======
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        backgroundColor: Theme.of(context as BuildContext).appBarTheme.backgroundColor,
        title: Text(AppLocalizations.of(context)!.changeProfile),
        titleTextStyle: TextStyle(color: Theme.of(context).primaryColor),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            // Navigate back when the back button is pressed
            Navigator.pop(context);
          },
          color: Theme.of(context).splashColor,

        ),
        actions: [
          TextButton(
            onPressed: (){
              validateAndSave();

            },
            child: Text(
              AppLocalizations.of(context)!.save,
              style: TextStyle(color: Theme.of(context).splashColor),

            ),

// >>>>>>> f589b80c709336e77a683eae88b5b8cc8a88c558
//           ),
//           actions: [
//             TextButton(
//               onPressed: (){
//                 validateAndSave();
//               },
//               child: Text(
//                 save,
//                 style: TextStyle(color: background_black),
//               ),
          ),
        ],
      ),
      body: Center(
        child: Container(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ChangeProfilePicture(
                image: widget.userProfile?.imageUrl ?? '',
                onImageChanged: (File imageFile) {
                  setState(() {
                    pickedImageFile = imageFile;
                  });
                },
              ),
              SizedBox(height: 50),
//                 CircularTextField(
//                   controller: nameController,
//                   hintText: name,
//                   labelText: name,
//                   errorText: nameError,
//                 ),
//                 SizedBox(height: 10),
//                 CircularTextField(
//                   controller: emailController,
//                   hintText: email,
//                   labelText: email,
//                   errorText: emailError,
//                 ),
//                 SizedBox(height: 10),
//                 PhoneNumberTextField(
//                   controller: phoneController,
//                   labelText: phone,
//                   prefixText: '+91',
//                   errorText: phoneError,
//                 ),
//                 SizedBox(height: 10),
//               ],
//             ),
// =======
              SizedBox(height: 50),
              CircularTextField(
                controller: nameController,
                hintText: AppLocalizations.of(context)!.name,
                labelText: AppLocalizations.of(context)!.name,
                errorText: nameError,
              ),
              SizedBox(height: 10),
              CircularTextField(
                controller: emailController,
                hintText: AppLocalizations.of(context)!.email,
                labelText: AppLocalizations.of(context)!.email,
                errorText: emailError,
              ),
              SizedBox(height: 10),
              PhoneNumberTextField(
                controller: phoneController,
                labelText: phone,
                prefixText: '+91',
                errorText: phoneError,
              ),
              SizedBox(height: 10),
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
