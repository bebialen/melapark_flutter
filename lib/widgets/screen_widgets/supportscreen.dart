import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../../core/constants/text_constants.dart';

class SupportScreen extends StatefulWidget {
  const SupportScreen({Key? key}) : super(key: key);

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController();
    _controller.loadFlutterAsset('assets/html/support.html');
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: booking_white,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(toolbarHeight: 40,
            pinned: true,
            backgroundColor: Theme.of(context).primaryColorDark,
            expandedHeight: 180,
            leading: Container(
              padding: EdgeInsets.fromLTRB(0, 0, 0, 0), // Adjust the top padding as needed Center(
              child: IconButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                icon: Icon(
                  Icons.arrow_back,
                  color: booking_white,
                ),
                highlightColor: Colors.cyan,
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
                  // AppLocalizations.of(context)!.support_Help,
                            "Support & Help",
                            textAlign: TextAlign.start,
                            style: TextStyle(fontFamily: "Monserrat-Regular",
                              color: booking_white,
                              fontSize: 22 * scale,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              background: Container(
                padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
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
            child: Container(
              height: MediaQuery.of(context).size.height, // Set a finite height
              child: Center(
                child: GestureDetector(
                  onVerticalDragUpdate: (details) {
                    // Do nothing to prevent the default vertical scrolling
                  },
                  child: WebViewWidget(
                    controller: _controller,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
    ));
    super.dispose();
  }
}
