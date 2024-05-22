import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/constants/text_constants.dart';

class ChangeProfilePicture extends StatefulWidget {
  final String image;
  final Function(File) onImageChanged; // Callback function to notify the parent widget of the new image

  const ChangeProfilePicture({Key? key, required this.image, required this.onImageChanged}) : super(key: key);

  @override
  _ChangeProfilePictureState createState() => _ChangeProfilePictureState();
}

class _ChangeProfilePictureState extends State<ChangeProfilePicture> {
  late String image; // Store the image path as a string

  @override
  void initState() {
    super.initState();
    image = widget.image; // Initialize the image path
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            backgroundImage: image.contains("http") ? NetworkImage(image) :FileImage(File(image)) as ImageProvider, // Use NetworkImage to load the image from a URL
            radius: 50, // Adjust the radius as needed
          ),
          const SizedBox(height: 20),
          TextButton(
            onPressed: () {
              pickImage();
            },
            child: Text(AppLocalizations.of(context)!.profileChange),
          ),
        ],
      ),
    );
  }

  Future<void> pickImage() async {
    try {
      final pickedImage = await ImagePicker().pickImage(source: ImageSource.gallery);
      if (pickedImage == null) return;

      final File imageFile = File(pickedImage.path);

      setState(() {
        image = pickedImage.path;
        print(image);
      });

      // Notify the parent widget of the new image
      widget.onImageChanged(imageFile);
    } catch (e) {
      print('${AppLocalizations.of(context)!.profileChangeFailed}$e');
    }
  }
}
