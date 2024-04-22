import 'package:flutter/material.dart';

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
    return Center(
      child: Card(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween, // Adjust alignment as needed
                children: <Widget>[
                  const Text('Personal Info'),
                ],
              ),
            ),
            Column(
              children: <Widget>[
                ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(profileImage), // Load image from network
                  ),
                  title: Text(profileName),
                  subtitle: Text(email),
                  trailing: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Icon(Icons.edit),
                  ),
                  contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
