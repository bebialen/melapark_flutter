import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:winpark/core/constants/asset_constants.dart';
import 'package:winpark/core/constants/router_constants.dart';
import 'package:winpark/widgets/shared_pref_helper.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';



class TermsConditonAcceptScreen extends StatefulWidget {
  const TermsConditonAcceptScreen({super.key});

  @override
  State<TermsConditonAcceptScreen> createState() =>
      _TermsConditonAcceptScreenState();
}

class _TermsConditonAcceptScreenState extends State<TermsConditonAcceptScreen> {
  bool _isChecked = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Positioned.fill(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  margin: EdgeInsets.only(
                      bottom: MediaQuery.of(context).size.height / 2),
                  child: Image.asset(
                    AssetsConstants.demoLogo,
                    color: Theme.of(context).primaryColorDark,
                    width: MediaQuery.of(context).size.width * 0.25,
                    height: MediaQuery.of(context).size.width * 0.25,
                  ),
                ),
                // Terms and Conditions
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Checkbox(
                      value: _isChecked,
                      activeColor: booking_green,
                      onChanged: (value) {
                        setState(() {
                          _isChecked = value!;
                        });
                      },
                    ),
                    Text(
                      AppLocalizations.of(context)!.readAndAgree,
                      style: TextStyle(
                          color: Theme.of(context).secondaryHeaderColor,
                          fontSize: 11,
                          fontWeight: FontWeight.w500),
                    ),
                    GestureDetector(
                      onTap: () {
                        context.pushNamed(RouterPath.termsNConditions);
                      },
                      child:  Text(
                        AppLocalizations.of(context)!.tnc,
                        style: TextStyle(
                          color: booking_green,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 15,
                ),
                // Button
                Container(
                  width: MediaQuery.of(context).size.width * 0.9,
                  height: MediaQuery.of(context).size.width * 0.1,
                  margin: const EdgeInsets.only(bottom: 40),
                  child: ElevatedButton(
                    onPressed: _isChecked
                        ? () {
                            SharedPreferencesHelper.saveTermsAccepted(true)
                                .then((_) {
                              context.pushNamed(RouterPath.intro);
                            });
                          }
                        : null,
                    style: ButtonStyle(
                      backgroundColor:
                          MaterialStateProperty.resolveWith<Color?>(
                        (states) {
                          if (states.contains(MaterialState.disabled)) {
                            return booking_grey200;
                          }
                          return booking_green; // Enabled color
                        },
                      ),
                      shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                        RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(8.0), // rectangular shape
                        ),
                      ),
                    ),
                    child: Text(
                      AppLocalizations.of(context)!.next,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w300,
                        color: _isChecked ? Theme.of(context).cardTheme.color : booking_grey500,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
