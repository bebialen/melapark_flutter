import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:winpark/core/constants/router_constants.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../models/GetProfileDetails.dart';

class PersonalInfoCard extends StatelessWidget {
  final String profileImage; // Image path for the profile picture
  final String profileName; // Title, e.g., name
  final String email;
  final String phone; // Subtitle, e.g., email

  const PersonalInfoCard(
      {Key? key,
      required this.profileImage,
      required this.profileName,
      required this.email,
      required this.phone})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card(
        color: Theme.of(context).cardTheme.color,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
              child: Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween, //Adjust alignment as needed
                children: <Widget>[
                  Text(
                    AppLocalizations.of(context)!.perInfo,
                  ),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [],
            ),
            Column(
              children: <Widget>[
                ListTile(
                  leading: CircleAvatar(
                    maxRadius: 30,
                    backgroundImage: NetworkImage(profileImage),
                    backgroundColor: avt, // Load image from network
                  ),
                  title: Text(
                    profileName,
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).primaryColor),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(email,
                          style: TextStyle(
                              color: Theme.of(context).secondaryHeaderColor)),
                      SizedBox(
                        height: 3,
                      ),
                      Text(phone,
                          style: TextStyle(
                              color: Theme.of(context).secondaryHeaderColor))
                    ],
                  ),
                  trailing: Padding(
                    padding: const EdgeInsets.fromLTRB(0, 0, 20, 15),
                    child: SizedBox(
                      width: 40,
                      height: 40,
                      child: ElevatedButton(
                        onPressed: () {
                          // Navigate to the ProfileEditWidget page
                          context.pushNamed(RouterPath.editProfile,
                              extra: UserProfile(
                                  fullName: profileName,
                                  email: email,
                                  imageUrl: profileImage));
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Theme.of(context).cardTheme.color,
                          padding: EdgeInsets.fromLTRB(0, 10, 0, 10),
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
                            SizedBox(width: 0), // Adjust spacing as needed
                            // Text('Edit Profile'),
                          ],
                        ),
                      ),
                    ),
                  ),
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
