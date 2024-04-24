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
            backgroundImage: NetworkImage(image), // Use NetworkImage to load the image from a URL
            radius: 50, // Adjust the radius as needed
          ),
          const SizedBox(height: 20),
          TextButton(onPressed: (){}, child: Text('Change Profile Picture'))
        ],
      ),
    );
  }
}

