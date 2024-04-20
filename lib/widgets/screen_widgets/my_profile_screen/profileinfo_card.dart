import 'package:flutter/material.dart';

class ProfileCard extends StatelessWidget {
  const ProfileCard({Key? key})
      : super(key: key); // Corrected the constructor syntax

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card(
        // Column for personal info
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
              child: const Row(
                // mainAxisAlignment: MainAxisAlignment,

                children: <Widget>[
                  Text('Personal Info'),
                ],
              ),
            ),
            // Column for profile picture, name, and email
            Column(
              // mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                ListTile(
                  leading: const CircleAvatar(backgroundColor: Colors.brown),
                  title: const Text('Alan Bebido'),
                  subtitle: const Text('bebialen@gmail.com'),
                  trailing: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Icon(Icons.edit),
                  ),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  // Adjust the padding as needed
                ),

                // Row for buttons - you can add buttons here if needed
              ],
            ),
          ],
        ),
      ),
    );
  }
}
