import 'package:flutter/material.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/personal_info_edit_page/profile_edit_screen.dart';

import '../../../core/constants/text_constants.dart';
import '../../../models/GetProfileDetails.dart';

class PersonalInfoCard extends StatelessWidget {
  final String profileImage; // Image path for the profile picture
  final String profileName; // Title, e.g., name
  final String email; // Subtitle, e.g., email

  const PersonalInfoCard({
    Key? key,
    required this.profileImage,
    required this.profileName,
    required this.email,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(


      color: Colors.white,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Container(
            padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            child: Row(

              // mainAxisAlignment: MainAxisAlignment.spaceBetween, //Adjust alignment as needed
              children: <Widget>[
                const Text(personalInfo),
                // SizedBox(width: 150,),


              ],
            ),
          ),

          Column(
            children: <Widget>[
              ListTile(
                // visualDensity: VisualDensity(horizontal: -3, vertical: ),
                leading: Column(
                  children: [
                    SizedBox(height: 15),
                    Container(
                      // padding: EdgeInsets.fromLTRB(0, 0, 0, 0),
                      child: CircleAvatar(
                        maxRadius: 30,
                        backgroundImage: NetworkImage(profileImage), // Load image from network
                      ),
                    ),
                  ],
                ),
                title: Text(profileName,),
                titleAlignment:ListTileTitleAlignment.bottom
                ,
                // isThreeLine: true,
                subtitle: Text(email),
                minVerticalPadding: 20,
                trailing: Padding(
                  padding: const EdgeInsets.fromLTRB(0,0, 20,10),
                  child: SizedBox(
                    width: 40,
                    height: 40,
                    child: ElevatedButton(

                      onPressed: () {
                        // Navigate to the ProfileEditWidget page
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => ProfileEditWidget(userProfile: UserProfile(fullName: profileName, email: email, imageUrl: profileImage))),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        padding: EdgeInsets.fromLTRB(0,10,0,10),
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
                horizontalTitleGap: 10,
                // tileColor: Colors.white,
                contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
