import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:winpark/core/constants/asset_constants.dart';
import 'package:winpark/widgets/custom_button.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/personal_info_edit_page/text_field_widget.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: MediaQuery.of(context).size.height,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/background_image.jpg"),
            fit: BoxFit.cover,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.60,
                child: const Center(
                  child: Text(
                    "To continue Log In!",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                color: Colors.white,
                height: MediaQuery.of(context).size.height * 0.40,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextFormField(
                      decoration: InputDecoration(
                        prefixIcon: Image.asset(AssetsConstants.indian_flag, width: 5, height: 5,),
                        hintText: 'Phone number',
                        prefixText: '+91 ',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25.0),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30.0),
                    CustomButton(
                        shape: ButtonShape.rounded,
                        color: Colors.blueAccent,
                        text: "Login",
                        onPressed: (){},
                        width: MediaQuery.of(context).size.width * 0.9,
                        height: 50,
                        textColor: Colors.white,
                    ),
                    const SizedBox(height: 20.0),
                    const Text('or'),
                    const SizedBox(height: 20.0),
                    CustomButton(
                      shape: ButtonShape.rounded,
                      color: Colors.white,
                      text: "Continue with google",
                      iconPath: AssetsConstants.google,
                      onPressed: (){},
                      width: MediaQuery.of(context).size.width * 0.9,
                      height: 50,
                      textColor: Colors.grey,
                    ),
                    const SizedBox(height: 20.0),
                    GestureDetector(
                      onTap: () {
                        // Navigate to registration page
                      },
                      child: const Text(
                        "Don't have an account? Register",
                        style: TextStyle(
                          color: Colors.blue,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20.0),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
