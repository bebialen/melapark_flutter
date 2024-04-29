import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:winpark/core/constants/notificationconstants.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/personal_info_edit_page/text_field_widget.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/personal_info_edit_page/change_profile_picture_widget.dart';
import 'package:winpark/models/GetProfileDetails.dart';
import 'package:winpark/data_sources/bookings_api_service.dart';

class ProfileEditWidget extends StatefulWidget {
  final UserProfile userProfile;
  final BookingsService bookingsService;

  ProfileEditWidget({Key? key, required this.userProfile})
      : bookingsService = BookingsService(Dio()),
        super(key: key);

  @override
  _ProfileEditWidgetState createState() => _ProfileEditWidgetState();
}

class _ProfileEditWidgetState extends State<ProfileEditWidget> {
  // Create controllers for each TextField and set their initial values
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;

  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.userProfile.fullName ?? '');
    emailController = TextEditingController(text: widget.userProfile.email ?? '');
    phoneController = TextEditingController(text: widget.userProfile.phone ?? '');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Change Profile'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            // Navigate back when the back button is pressed
            Navigator.pop(context);
          },
        ),
        actions: [
          TextButton(
            onPressed: _isSaving ? null : () => _saveProfileDetails(context),
            child: Text(
              'Save',
              style: TextStyle(color: Colors.black),
            ),
          ),
        ],
      ),
      body: Center(
        child: Container(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ChangeProfilePicture(image: widget.userProfile.imageUrl ?? ''),
              SizedBox(height: 50),
              CircularTextField(
                controller: nameController,
                hintText: 'Name',
                labelText: 'Name',
              ),
              SizedBox(height: 10),
              CircularTextField(
                controller: emailController,
                hintText: 'Email',
                labelText: 'Email',
              ),
              SizedBox(height: 10),
              if (widget.userProfile.phone != null)
                CircularTextField(
                  hintText: 'Phone',
                  labelText: widget.userProfile.phone ?? '',
                ),
              SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _saveProfileDetails(BuildContext context) async {
    setState(() {
      _isSaving = true;
    });

    try {
      Map<String, dynamic> requestBody = {
        "token": Token,
        "fullname": nameController.text,
        "imgurl": "https://lh3.googleusercontent.com/a/ACg8ocKEsB3ZoWUskqz2BMefwv1f3DQW9OznY1AGfVTWJ2AeWHo",
        "email": emailController.text,
        "address": "random one",
      };
      await widget.bookingsService.editProfileDetails(requestBody);
      // Show a snackbar to indicate successful saving
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Profile details saved successfully'),
          duration: Duration(seconds: 2),
        ),
      );
      // Trigger UI refresh
      setState(() {
        _isSaving = false;
      });
    } catch (error) {
      print('Error: $error');
      // Show a snackbar to indicate an error occurred
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to save profile details: $error'),
          duration: Duration(seconds: 2),
        ),
      );
      // Reset saving state on error
      setState(() {
        _isSaving = false;
      });
    }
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
