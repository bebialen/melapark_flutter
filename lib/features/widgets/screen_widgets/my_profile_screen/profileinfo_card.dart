import 'package:flutter/material.dart';

class ProfileCard extends StatelessWidget {
  const ProfileCard({Key? key}) : super(key: key); // Corrected the constructor syntax

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card(
        // Column for personal info 
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
              child: Row(
              // mainAxisAlignment: MainAxisAlignment,
            
              
              children: <Widget>[
                const Text('Personal Info'),
               
              ],
            ),

            ),
            // Column for profile picture, name, and email
            Column(
              // mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                 ListTile(
                  leading: CircleAvatar(backgroundColor: Colors.brown),
                  title: Text('Alan Bebido'),
                  subtitle: Text('bebialen@gmail.com'),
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









