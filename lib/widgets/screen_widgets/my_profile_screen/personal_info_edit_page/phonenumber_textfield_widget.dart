import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/asset_constants.dart';
import '../../../../core/constants/router_constants.dart';
import '../../../../models/GetProfileDetails.dart';
import 'Update_phonenumber_page/Update_phonenumber_screen.dart';

class PhoneNumberTextField extends StatelessWidget {
  final String? hintText;
  final String? labelText;
  final String? prefixText; // New parameter for the phone number code
  final bool obscureText;
  final TextEditingController? controller;
  final errorText;
  // final UserProfile? userProfile;
  final String? phoneNumber;


  const PhoneNumberTextField({
    Key? key,
    this.hintText,

    // requ
    this.labelText,
    this.prefixText, // Initialize the prefixText parameter
    this.obscureText = false,
    this.controller,
    this.errorText,
    // this.userProfile,
    this.phoneNumber
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onTap: (){
        // MaterialPageRoute(
        //   builder: (context) => UpdatePhoneNumberScreen(
        //
        //   //   userProfile: UserProfile(
        //   //     fullName: profileName,
        //   //     email: email,
        //   //     phone: phone,
        //   //     imageUrl: profileImage,
        //   //   ),
        //   // ),
        // ),
        // GoRouter.of(context).go('/updatephone');
        context.pushNamed(RouterPath.updatePhone, queryParameters: {"phone": controller?.text});
      },
      readOnly: true,
      controller: controller,
      obscureText: obscureText,
      maxLength: 10,

      keyboardType: TextInputType.numberWithOptions(),
      decoration: InputDecoration(
        errorText: errorText,
        hintText: hintText,

        labelText: labelText,



        // prefixText: prefixText,

        prefixIcon: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 24,
                height: 24,
                child: Image.asset(AssetsConstants.indian_flag),
              ),
              const SizedBox(width: 10),
              Text(
                "+91",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: Theme.of(context).primaryColor,
                ),
              )
            ],
          ),
        ),
        prefixStyle: TextStyle(color: Theme.of(context).primaryColor,fontSize: 15,
          fontWeight: FontWeight.w500,),// Set the prefixText value
        filled: true,
        fillColor: Theme.of(context).scaffoldBackgroundColor,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide:  BorderSide(
              color: Theme.of(context).primaryColorDark, width: 1), // Set the outline border color
        ),

        focusedBorder: OutlineInputBorder(

          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
              color: Theme.of(context).primaryColorDark, width: 2), // Set the outline border color
        ),
      ),

    );
  }
}
