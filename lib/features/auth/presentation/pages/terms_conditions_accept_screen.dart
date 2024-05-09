import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:winpark/core/constants/asset_constants.dart';
import 'package:winpark/core/constants/router_constants.dart';
import 'package:winpark/widgets/shared_pref_helper.dart';

import '../../../../core/constants/text_constants.dart';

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
                      activeColor: const Color(0xff3E7C0F),
                      onChanged: (value) {
                        setState(() {
                          _isChecked = value!;
                        });
                      },
                    ),
                    const Text(
                      readAndAgree,
                      style: TextStyle(
                          color: Colors.black54,
                          fontSize: 11,
                          fontWeight: FontWeight.w500),
                    ),
                    GestureDetector(
                      onTap: () {
                        context.pushNamed(RouterPath.termsNConditions);
                      },
                      child: const Text(
                        tnc,
                        style: TextStyle(
                          color: Color(0xff3E7C0F),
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
                            return const Color(0xffD7D7D7);
                          }
                          return const Color(0xff3E7C0F); // Enabled color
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
                      next,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w300,
                        color:
                            _isChecked ? const Color(0xffD7D7D7) : Colors.white,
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
