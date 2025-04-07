import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:parkochi/blocks/connectivity/connectivity_bloc.dart';
import 'package:parkochi/blocks/connectivity/connectivity_state.dart';
import 'package:parkochi/core/constants/Ui_Colors.dart';
import 'package:parkochi/core/constants/asset_constants.dart';
import 'package:parkochi/core/constants/router_constants.dart';
import 'package:parkochi/features/auth/presentation/bloc/auth_block.dart';
import 'package:parkochi/features/auth/presentation/bloc/google_register_bloc.dart';
import 'package:parkochi/features/auth/presentation/bloc/google_register_event.dart';
import 'package:parkochi/features/auth/presentation/bloc/google_register_state.dart';
import 'package:parkochi/widgets/custom_button.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focus = FocusNode();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _isButtonDisabled = false;
  bool _isFocused = false;
  String phoneNumber = '';
  bool _isScrolled = false;

  @override
  void initState() {
    super.initState();
    _focus.addListener(_onFocusChange);

  }


  // @override
  // void didChangeDependencies() {
  //   // TODO: implement didChangeDependencies
  //   super.didChangeDependencies();
  //   context.read<AuthenticationBloc>().add(AppStarted());
  // }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
    _focus.removeListener(_onFocusChange);
    _focus.dispose();
  }

  void _onFocusChange() {

    setState(() {
      _isFocused = _focus.hasFocus;
    });

  }

  void _showNoInternetDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        title: Text(
          AppLocalizations.of(context)!.conCheck,
          style: TextStyle(color: Theme.of(context).primaryColor),
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: Text(AppLocalizations.of(context)!.close),
          ),
        ],
      ),
    );
  }

  void onPressGoogle(BuildContext context) async {
    try {
      await GoogleSignIn().signOut();
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      if (googleUser != null) {
        String? personName = googleUser.displayName;
        String personEmail = googleUser.email;
        String? personId = googleUser.id;
        // String? personPhoto = googleUser.photoUrl;
        if (context.mounted) {
          context.read<GoogleRegistrationBloc>().add(GoogleUserRegisterEvent(
              personId,
              personName ?? "",
              personEmail,
              ""
              // personPhoto ?? ""
          ));
        }
      }
    } catch (e) {
    }
  }

  void onPressApple(BuildContext context) async {
    try {
      // Request Apple ID credentials (email, full name, etc.)
      final AuthorizationCredentialAppleID credential =
      await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,


        ],
      );

      // Check if the user is successfully authenticated
      // Extract user details from Apple credentials
      String personName = credential.givenName ?? "User";
      String personEmail = credential.email ?? "user@privaterelay.appleid.com";
      // String? personId = credential.identityToken;
      String? personId = credential.userIdentifier;
      String personFullName = "${credential.givenName}";






      // Send the user data to your Bloc (or any other state management solution you use)
      // if (context.mounted) {
      //   context.read<AppleRegistrationBloc>().add(
      //     AppleUserRegisterEvent(
      //       personId,
      //       personFullName ?? "",
      //       personEmail,
      //       "",
      //     ),
      //   );
      // }
      if (context.mounted) {
        context.read<GoogleRegistrationBloc>().add(GoogleUserRegisterEvent(
            personId!,
            personName,
            personEmail,
            ""
          // personPhoto ?? ""
        ));
      }
        } catch (e) {
      // Handle errors (e.g., user canceled sign-in)
      // print("Error during Apple Sign In: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    var currentLocale = Localizations.localeOf(
        context); //Adjusted fontsize according to the language
    return Theme(
        data: Theme.of(context).copyWith(
          textSelectionTheme: TextSelectionThemeData(
            cursorColor: Theme.of(context).indicatorColor,
            selectionColor: Theme.of(context).indicatorColor.withOpacity(0.5), // Color of the selected text background
            selectionHandleColor: Theme.of(context).indicatorColor, // Color of the text selection handles
          ),
        ),
    child: Scaffold(
      body: MultiBlocListener(
        listeners: [
          BlocListener<AuthenticationBloc, AuthenticationState>(
              listener: (context, state) {
                if (state is AuthStateLoading) {
                  // Show loading indicator when the loading state is emitted
                  // You can also use a simple `setState` here if needed to trigger UI change
                  setState(() {
                    _isButtonDisabled = true; // Disable button during loading
                  });
                }
            if (state is AuthStateInit) {
              const CircularProgressIndicator(
                color: background_black,
              );
            } else if (state is SendOtpSuccess) {
              context.pushNamed(RouterPath.verifyOtp,
                  extra: {"from": RouterPath.login, "phone": _controller.text});
              _controller.clear();
              setState(() {
                _isButtonDisabled = false;
              });
            } else if (state is SendOtpFailed) {
              setState(() {
                _isButtonDisabled = false;
              });
            } else if (state is NoUserExist) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(AppLocalizations.of(context)!.userDoesntExist),
                  duration: const Duration(seconds: 3),
                ),
              );
              setState(() {
                _isButtonDisabled = false;
              });
            }else if (state is MaxLoginAttemptsExceeded){

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(AppLocalizations.of(context)!.maxAttempts),
                  duration: const Duration(seconds: 3),
                ),
              );
              setState(() {
                _isButtonDisabled = false;
              });

            }
          }),
          BlocListener<ConnectivityBloc, ConnectivityState>(
            listener: (context, state) {
              if (state is ConnectivityFailure) {
                _showNoInternetDialog(context);
              }
            },
          ),
          BlocListener<GoogleRegistrationBloc, GoogleRegistrationState>(
            listener: (context, state) {
              if (state is GoogleAuthRegistered) {
                context.go(RouterPath.home);
              }
            },
          )
        ],
        child: Container(
          decoration: BoxDecoration(
            color: Theme.of(context).primaryColorDark,
            image: DecorationImage(
              colorFilter: ColorFilter.mode(
                Colors.deepOrange,
                // Colors.black12
                //     .withOpacity(0.5), // Adjust the color and opacity as needed
                BlendMode.dstIn,
              ),
              image: AssetImage(AssetsConstants.homeBgm),

              // alignment: Alignment(0, -150),
              fit: BoxFit.fitWidth,

            ), gradient: LinearGradient(
            colors: [
              Theme.of(context).primaryColorDark.withOpacity(0.8), // Light green at the top
              Theme.of(context).primaryColorDark.withOpacity(0.9), // Dark green at the bottom
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                // flex: 2,
                child: SingleChildScrollView(
                  physics: _isFocused ? NeverScrollableScrollPhysics():null,

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 60),
                      Center(
                        child: Image.asset(
                          'assets/images/csml_appbar_img.png',
                          width: 60,
                          height: 60,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        // crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset(AssetsConstants.logo2,
                              height: 100,width: 200, color: booking_white),
                        ],
                      ),
                      Padding(
                        padding: EdgeInsets.fromLTRB(
                            20,
                            MediaQuery.of(context).size.height * 0.1,  // 10% of screen height
                            0,
                            0
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              AppLocalizations.of(context)!.contin,
                              style: const TextStyle(
                                fontFamily: 'Montserrat',
                                color: booking_white,
                                fontSize: 20.0,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                            Text(
                              AppLocalizations.of(context)!.login,
                              style: TextStyle(
                                fontFamily: 'Montserrat',
                                color: booking_white,
                                fontSize: currentLocale.languageCode == 'ta'
                                    ? 28
                                    : currentLocale.languageCode == 'ml'
                                    ? 28.0
                                    : currentLocale.languageCode == 'hi'
                                    ? 28.0
                                    : 29.0,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      )

                    ],
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(35.0),
                color: Theme.of(context).scaffoldBackgroundColor,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Form(
                      key: _formKey,
                      child: TextFormField(
                        focusNode: _focus,
                        controller: _controller,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.normal,
                          color: Theme.of(context).textTheme.bodySmall!.color,
                        ),
                        keyboardType: TextInputType.phone,
                        textAlign: TextAlign.start,
                        textAlignVertical: TextAlignVertical.center,
                        decoration: InputDecoration(
                          //labelText: 'Phone Number',
                          floatingLabelBehavior: FloatingLabelBehavior.always,
                          label:
                              Text(AppLocalizations.of(context)!.phonenumber),
                          labelStyle: TextStyle(color: Colors.grey),
                          floatingLabelStyle: TextStyle(color: booking_green),

                          prefixIcon: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SizedBox(
                                  width: 24,
                                  height: 24,
                                  child:
                                      Image.asset(AssetsConstants.indian_flag),
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  "+91",
                                  style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w500,
                                      color: Theme.of(context).primaryColor),
                                )
                              ],
                            ),
                          ),
                          prefixStyle: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: Theme.of(context).primaryColor,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20.0),
                            borderSide: const BorderSide(
                                color: booking_grey, width: 2.0),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20.0),
                            borderSide: const BorderSide(
                                color: booking_green, width: 2.0),
                          ),

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20.0),
                            borderSide: const BorderSide(
                                color: booking_grey, width: 2.0),
                          ),
                        ),
                        onTap: () {},
                        onChanged: (value) {
                          setState(() {
                            phoneNumber = value;
                          });
                        },
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(10),
                        ],
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return AppLocalizations.of(context)!.entPn;
                          } else if (value.length != 10) {
                            return AppLocalizations.of(context)!.pnCheck;
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(height: 16.0),
                    CustomButton(
                      // disabled: _controller.text.length != 10,
                      shape: ButtonShape.rounded,
                      color: _isButtonDisabled?Colors.grey: Theme.of(context).splashColor,
                      disabled: _isButtonDisabled,
                      text: AppLocalizations.of(context)!.logn,
                      onPressed: () async{
                        if (_formKey.currentState!.validate()) {
                          setState(() {
                            _isButtonDisabled = true;
                          });
                          context.read<AuthenticationBloc>().add(
                                LoginEvent(phoneNumber),
                              );
                        } else {
                          setState(() {
                            _isButtonDisabled = false;
                          });
                        }
                      },
                      height: 44,
                      textColor: booking_white,
                    ),
                    const SizedBox(height: 16.0),
                    Text(AppLocalizations.of(context)!.or),
                    const SizedBox(height: 16.0),
                    if(Platform.isAndroid)
                    CustomButton(
                      shape: ButtonShape.rounded,
                      color: booking_white,
                      text: AppLocalizations.of(context)!.continueWithGoogle,
                      iconPath: AssetsConstants.google,
                      onPressed: () => onPressGoogle(context),
                      height: 44,
                      textColor: booking_grey,
                    ),

                    if(Platform.isIOS)

                      SignInWithAppleButton(
                        

                        onPressed: () async {
                          onPressApple(context);
                        }
                        //   final credential = await SignInWithApple.getAppleIDCredential(
                        //     scopes: [
                        //       AppleIDAuthorizationScopes.email,
                        //       AppleIDAuthorizationScopes.fullName,
                        //     ],
                        //   );
                        //
                        //   print(credential);
                        //
                        //   // Now send the credential (especially `credential.authorizationCode`) to your server to create a session
                        //   // after they have been validated with Apple (see `Integration` section for more information on how to do this)
                        // },
                      ),
                    const SizedBox(height: 16.0),
                    GestureDetector(
                      onTap: () {
                        context.pushNamed(RouterPath.userRegister);
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            AppLocalizations.of(context)!.dontHaveAccount,
                            style: const TextStyle(
                              color: booking_grey,
                            ),
                          ),
                          Text(
                            AppLocalizations.of(context)!.register,
                            style: const TextStyle(
                              color: booking_green,
                            ),
                          )
                        ],
                      ),
                    ),

                    // const SizedBox(height: 20.0),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ),
    );
  }
}
