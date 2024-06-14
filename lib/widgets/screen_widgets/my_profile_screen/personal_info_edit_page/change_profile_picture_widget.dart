import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:uuid/uuid.dart';
import 'package:winpark/blocks/getprofiledetails/remote_getprofiledetails_bloc.dart';
import 'package:winpark/blocks/getprofiledetails/remote_getprofiledetails_event.dart';

import '../../../../core/constants/text_constants.dart';


import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:uuid/uuid.dart';

class ChangeProfilePicture extends StatefulWidget {
  final String image;
  final Function(File, String) onImageChanged; // Callback function to notify the parent widget of the new image

  const ChangeProfilePicture({
    Key? key, required this.image, required this.onImageChanged
  }) : super(key: key);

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
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircleAvatar(
          backgroundImage: AssetImage('assets/images/user_propic.png'),
          foregroundImage: image.contains("http")
              ? NetworkImage(image)
              : FileImage(File(image)) as ImageProvider, // Use NetworkImage to load the image from a URL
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
    );
  }

  Future<void> pickImage() async {
    try {
      final pickedImage = await ImagePicker().pickImage(source: ImageSource.gallery);
      if (pickedImage == null) return;

      final File imageFile = File(pickedImage.path);

      try {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                CircularProgressIndicator(),
                SizedBox(width: 20),
                Text(AppLocalizations.of(context)!.upload),
              ],
            ),
            duration: Duration(seconds: 10), // Adjust duration as needed
          ),
        );

        await FirebaseAuth.instance.signInAnonymously();
        final storageRef = FirebaseStorage.instance.ref();
        final String imageName = const Uuid().v4();
        final Reference profileImageRef = storageRef.child("winpark-profile/$imageName");
        await profileImageRef.putFile(imageFile);
        final String fileUrl = await profileImageRef.getDownloadURL();

        setState(() {
          image = fileUrl;
        });
        widget.onImageChanged(imageFile, fileUrl);
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.upload),
            duration: Duration(seconds: 2), // Adjust duration as needed
          ),
        );
      } on FirebaseAuthException catch (e) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        print("FirebaseAuthException: ${e.code}");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Image Upload Failed'),
            // content: Text("FirebaseAuthException: ${e.code}"),
          ),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        print("FirebaseStorageException: $e");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Image Upload Failed'),

            // content: Text("FirebaseStorageException: $e"),
          ),
        );
      }
    } catch (e) {
      print('${AppLocalizations.of(context)!.profileChangeFailed}$e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${AppLocalizations.of(context)!.profileChangeFailed}$e'),
        ),
      );
    }
  }
}

// class ChangeProfilePicture extends StatefulWidget {
//   final String image;
//   final Function(File, String)
//       onImageChanged; // Callback function to notify the parent widget of the new image
//
//   const ChangeProfilePicture(
//
//       {Key? key, required this.image, required this.onImageChanged})
//       : super(key: key);
//
//   @override
//   _ChangeProfilePictureState createState() => _ChangeProfilePictureState();
// }
//
// class _ChangeProfilePictureState extends State<ChangeProfilePicture> {
//   late String image; // Store the image path as a string
//
//   @override
//   void initState() {
//     super.initState();
//     image = widget.image; // Initialize the image path
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         CircleAvatar(
//           backgroundImage:AssetImage('assets/images/user_propic.png'),
//           // foregroundImage: image.contains("http") ? NetworkImage(image) : FileImage(File(image)) as ImageProvider,
//           // backgroundImage: AssetImage('assets/images/user_propic.png') , // Use NetworkImage to load the image from a URL
//           foregroundImage: image.contains("http")
//               ? NetworkImage(image)
//               : FileImage(File(image))
//                   as ImageProvider, // Use NetworkImage to load the image from a URL
//           radius: 50, // Adjust the radius as needed
//         ),
//         const SizedBox(height: 20),
//         TextButton(
//           onPressed: () {
//             pickImage();
//           },
//           child: Text(AppLocalizations.of(context)!.profileChange),
//         ),
//       ],
//     );
//   }
//
//   Future<void> pickImage() async {
//
//     try {
//       final pickedImage = await ImagePicker().pickImage(source: ImageSource.gallery);
//       if (pickedImage == null) return;
//
//       final File imageFile = File(pickedImage.path);
//
//       try {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text(AppLocalizations.of(context)!.
//             upload),
//             duration: Duration(seconds: 10),
//
//             // Adjust duration as needed
//           ),
//         );
//
//         await FirebaseAuth.instance.signInAnonymously();
//         final storageRef = FirebaseStorage.instance.ref();
//         final String imageName = const Uuid().v4();
//         final Reference profileImageRef = storageRef.child("winpark-profile/$imageName");
//         await profileImageRef.putFile(imageFile);
//         final String fileUrl = await profileImageRef.getDownloadURL();
//
//         setState(() {
//           image = fileUrl;
//         });
//         widget.onImageChanged(imageFile, fileUrl);
//         ScaffoldMessenger.of(context).hideCurrentSnackBar();
//       } on FirebaseAuthException catch (e) {
//         print("##########excwp#$image");
//         ScaffoldMessenger.of(context).hideCurrentSnackBar();
//         switch (e.code) {
//           case "operation-not-allowed":
//             break;
//           default:
//         }
//       }
//
//       // Notify the parent widget of the new image
//     } catch (e) {
//       print('${AppLocalizations.of(context)!.profileChangeFailed}$e');
//     }
//   }
// }
