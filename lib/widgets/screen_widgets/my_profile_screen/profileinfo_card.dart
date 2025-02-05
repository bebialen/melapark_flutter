import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:parkochi/core/constants/Ui_Colors.dart';
import 'package:parkochi/core/constants/router_constants.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../blocks/getprofiledetails/remote_getprofiledetails_bloc.dart';
import '../../../blocks/getprofiledetails/remote_getprofiledetails_event.dart';
import '../../../models/GetProfileDetails.dart';

class PersonalInfoCard extends StatelessWidget {
  final String profileImage; // Image path for the profile picture
  final String profileName; // Title, e.g., name
  final String email;
  final String phone; // Subtitle, e.g., email

  const PersonalInfoCard({
    Key? key,
    required this.profileImage,
    required this.profileName,
    required this.email,
    required this.phone,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card(
        surfaceTintColor: Theme.of(context).cardTheme.color,
        elevation: 2,
        color: Theme.of(context).cardTheme.color,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment
                    .spaceBetween, // Adjust alignment as needed
                children: <Widget>[
                  Text(AppLocalizations.of(context)!.perInfo),
                  SizedBox(
                    width: 40,
                    height: 40,
                    child: ElevatedButton(
                      onPressed: () {
                        context
                            .read<RemoteGetProfileDetailsBloc>()
                            .add(const getProfileDetails());
                        // Navigate to the ProfileEditWidget page
                        context.pushNamed(RouterPath.editProfile,
                            extra: UserProfile(
                              fullName: profileName,
                              email: email,
                              phone: phone,
                              imageUrl: profileImage,
                            ));
                      },
                      style: ElevatedButton.styleFrom(
                        surfaceTintColor: Theme.of(context).cardTheme.color,
                        backgroundColor: Theme.of(context).cardTheme.color,
                        padding: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(
                            'assets/images/edit_pencil.png',
                            width: 20, // Adjust width as needed
                            height: 20, // Adjust height as needed
                          ),
                          const SizedBox(width: 0), // Adjust spacing as needed
                          // Text('Edit Profile'),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [],
            ),
            Column(
              children: <Widget>[
                ListTile(
                  leading: CircleAvatar(
                    maxRadius: 30,
                  //  foregroundImage: NetworkImage(profileImage),
                    foregroundImage:
                    _getImageProvider(profileImage),
                    //const AssetImage('assets/images/user_propic.png'),
                    backgroundColor: avt,
                  ),
                  title: Text(
                    profileName,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (email.isNotEmpty)
                        Text(
                        email,
                        style: TextStyle(
                            color: Theme.of(context).secondaryHeaderColor),
                      ),
                      if (email.isNotEmpty) const SizedBox(height: 3),
                      if (phone.isNotEmpty)
                        Text(
                        phone,
                        style: TextStyle(
                            color: Theme.of(context).secondaryHeaderColor),
                      ),
                    ],
                  ),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
  ImageProvider _getImageProvider(String imagePath) {

    if (imagePath.isEmpty) {
      return const AssetImage('assets/images/user_propic.png');
    } else if (Uri.tryParse(imagePath)?.hasAbsolutePath == true) {
      // Check if the path is a valid URI and has a host (indicating a network path)
      if (imagePath.startsWith('http')) {
        return NetworkImage(imagePath);
      } else {
        return const AssetImage('assets/images/user_propic.png');
      }
    } else {
      // Assuming it's a local file path
      final file = File(imagePath);
      if (file.existsSync()) {
        return FileImage(file);
      } else {
        return const AssetImage('assets/images/user_propic.png');
      }
    }
  }
}



