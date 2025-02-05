import 'package:flutter/material.dart';
import 'package:flutter_email_sender/flutter_email_sender.dart';
import 'package:go_router/go_router.dart';
import 'package:parkochi/core/constants/Ui_Colors.dart';
 import 'package:flutter_gen/gen_l10n/app_localizations.dart';
 import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../core/constants/text_constants.dart';
import 'FeedbackForm.dart'; // Add this import for FeedbackForm

class SupportScreen extends StatefulWidget {
  const SupportScreen({Key? key}) : super(key: key);

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  String feedbackType = selOpt; // Added for FeedbackForm

  @override
  Widget build(BuildContext context) {

    var currentLocale = Localizations.localeOf(
        context); // Adjusted fontsize according to the language
    return Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            toolbarHeight: 40,
            pinned: true,
            backgroundColor: Theme.of(context).primaryColorDark,
            expandedHeight: 180,
            leading: Container(
              padding: EdgeInsets.fromLTRB(0, 0, 0, 0),
              child: Padding(
                padding: EdgeInsets.only(bottom: 15), // Adjust the bottom padding as needed
                child: IconButton(
                  onPressed: () {
                     context.pop();
                  },
                  icon: const Icon(
                    Icons.arrow_back,
                    color: booking_white,
                  ),
                  highlightColor: Colors.cyan,
                ),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              title: LayoutBuilder(
                builder: (BuildContext context, BoxConstraints constraints) {
                  double scale = 1.0;
                  double minFontSize = 20; // Minimum font size
                  double fontSize = 22; // Original font size

                  if (constraints.maxHeight < 100) {
                    scale = constraints.maxHeight / 100;
                    if (fontSize * scale < minFontSize) {
                      scale = minFontSize / fontSize;
                    }
                  }

                  return Transform.scale(
                    scale: scale,
                    alignment: Alignment.topRight,
                    child: Container(
                      padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                    AppLocalizations.of(context)!.support_Help,
                            textAlign: TextAlign.start,
                            style: TextStyle(
                              fontFamily: "Monserrat-Regular",
                              color: booking_white,
                              fontSize: currentLocale.languageCode == 'ta'
                                  ? 18 * scale
                                  : currentLocale.languageCode == 'ml'
                                      ? 18 * scale
                                      : currentLocale.languageCode == 'hi'
                                          ? 18 * scale
                                          : 22.0,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              background: Container(
                child: Image.asset(
                  'assets/images/support_bg.jpg',
                  fit: BoxFit.fill,
                ),
              ),
              stretchModes: const [StretchMode.fadeTitle],
              collapseMode: CollapseMode.parallax,
              titlePadding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            ),
          ),
          SliverToBoxAdapter(
            child: FeedbackForm(
              // Replace WebViewWidget with FeedbackForm
              feedbackType: feedbackType,
              onFeedbackTypeChanged: (value) {
                setState(() {
                  feedbackType = value;
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}

