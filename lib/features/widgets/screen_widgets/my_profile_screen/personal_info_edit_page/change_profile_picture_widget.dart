import 'package:flutter/material.dart';

class ChangeProfilePicture extends StatelessWidget {
  final String image;

  const ChangeProfilePicture({Key? key, required this.image}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            backgroundImage: AssetImage(image),
            radius: 50, // Adjust the radius as needed
          ),
          SizedBox(height: 20),
          Text('Change Profile Picture'),
        ],
      ),
    );
  }
}
