import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:winpark/core/constants/router_constants.dart';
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
        // shape: RoundedRectangleBorder(
        //   borderRadius: BorderRadius.circular(15), // Adjust the radius here
        // ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
              // decoration: BoxDecoration(border: Border.all(color: green)),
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

                        // GoRouter.of(context).go('/editprofile');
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
                    foregroundImage: NetworkImage(profileImage),
                    backgroundImage:
                        const AssetImage('assets/images/user_propic.png'),
                    backgroundColor: avt, // Load image from network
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
                      Text(
                        email,
                        style: TextStyle(
                            color: Theme.of(context).secondaryHeaderColor),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        phone,
                        style: TextStyle(
                            color: Theme.of(context).secondaryHeaderColor),
                      ),
                    ],
                  ),

// <<<<<<< HEAD
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
// =======
//                   contentPadding:
//                       EdgeInsets.symmetric(horizontal: 16, vertical: 8),
// >>>>>>> 1a10503776b3056828d3221ea5be07261f775903
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
