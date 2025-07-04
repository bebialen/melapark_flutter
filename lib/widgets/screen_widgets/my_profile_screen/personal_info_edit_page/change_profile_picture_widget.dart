import 'dart:io';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/constants/Ui_Colors.dart';

class ChangeProfilePicture extends StatefulWidget {
  final String image;
  final Function(File, String)
      onImageChanged; // Callback function to notify the parent widget of the new image

  const ChangeProfilePicture(
      {Key? key, required this.image, required this.onImageChanged})
      : super(key: key);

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
        Stack(
          children: [
            CircleAvatar(
              //   backgroundImage: AssetImage('assets/images/user_propic.png'),
              foregroundImage: _getImageProvider(image),

              //   foregroundImage: image.startsWith("http") ? NetworkImage(image): FileImage(File(image)) as ImageProvider,// Use NetworkImage to load the image from a URL
              radius: 50, // Adjust the radius as needed
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: CircleAvatar(
                radius: 15,
                backgroundColor: Theme.of(context).primaryColorDark,
                child: IconButton(
                  icon: Icon(
                    Icons.add_a_photo,
                    color: Colors.white,
                    size: 15,
                  ),
                  onPressed: () {
                    pickImage();
                  },
                  padding: EdgeInsets
                      .zero, // Remove default padding for smaller button
                ),
              ),
            ),
          ],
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

  ImageProvider _getImageProvider(String imagePath) {
    if (imagePath.isEmpty) {
      return AssetImage('assets/images/user_propic.png');
    } else if (imagePath.startsWith('http')) {
      return NetworkImage(imagePath);
    } else {
      final file = File(imagePath);
      if (file.existsSync()) {
        return FileImage(file);
      } else {
        return AssetImage('assets/images/user_propic.png');
      }
    }
  }

  Future<File?> _cropImage({required File imageFile}) async {
    try {
      CroppedFile? croppedImg = await ImageCropper().cropImage(
        sourcePath: imageFile.path,
        compressQuality: 100,
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: 'Crop Image',

            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            toolbarColor: Theme.of(context).scaffoldBackgroundColor,
            toolbarWidgetColor: Theme.of(context).primaryColor,
            statusBarColor: Theme.of(context).scaffoldBackgroundColor,
            dimmedLayerColor: Theme.of(context).scaffoldBackgroundColor,
            initAspectRatio: CropAspectRatioPreset.original,
            lockAspectRatio: false,

            // aspectRatioPresets: [
            //   CropAspectRatioPreset.original,
            //   CropAspectRatioPreset.square,
            //   CropAspectRatioPresetCustom(),
            // ],
          ),
        ],
      );
      if (croppedImg == null) {
        return null;
      } else {
        return File(croppedImg.path);
      }
    } catch (e) {
    }
    return null;
  }

  Future<void> pickImage() async {
    try {
      final pickedImage = await ImagePicker()
          .pickImage(source: ImageSource.gallery, imageQuality: 10);
      if (pickedImage == null) return;

      final File imageFile = File(pickedImage.path);
      final File? croppedFile = await _cropImage(imageFile: imageFile);
      if (croppedFile == null) return;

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
        try {
          // Sign in anonymously

          UserCredential userCredential = await FirebaseAuth.instance.signInAnonymously();
          print("User signed in: ${userCredential.user?.uid}");

          // Proceed with Firebase Storage operations
          final storageRef = FirebaseStorage.instance.ref();
          final String imageName = const Uuid().v4();
          final String folderName = 'parkochi-profile';
          final Reference profileImageRef = storageRef.child("$folderName/$imageName");

          await profileImageRef.putFile(croppedFile);
          final String fileUrl = await profileImageRef.getDownloadURL();
          print("File uploaded successfully: $fileUrl");


          setState(() {
            image = fileUrl;
          });
          widget.onImageChanged(croppedFile, fileUrl);
        } catch (e) {
          final fileName = croppedFile.path.split("/").last;

          // ❌ Log error to Firebase Functions
          await FirebaseFunctions.instance.httpsCallable('logUploadError').call({
            'file': fileName,
            'error': e.toString(),
          });
        }

        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.upload),
            duration: Duration(seconds: 2), // Adjust duration as needed
          ),
        );
      } on FirebaseAuthException catch (e) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.imageUploadFailed),
          ),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.imageUploadFailed),

            // content: Text("FirebaseStorageException: $e"),
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content:
              Text('${AppLocalizations.of(context)!.profileChangeFailed}$e'),
        ),
      );
    }
  }
}
