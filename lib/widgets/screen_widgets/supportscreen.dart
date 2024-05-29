import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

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
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            automaticallyImplyLeading: false,
            pinned: true,
            backgroundColor: Theme.of(context).primaryColorDark,
            expandedHeight: 200,
            leading: Center(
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
              title: Container(
                padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                child: Text(
                  AppLocalizations.of(context)!.support_Help,
                  textAlign: TextAlign.start,
                  style: const TextStyle(
                    color:booking_white,
                    fontSize: 22,
                  ),
                ),
              ),
              background: Container(
                padding: const EdgeInsets.fromLTRB(0, 35, 0, 0),
                child: Image.asset(
                  'assets/images/support_bg.jpg',
                  fit: BoxFit.fill,
                ),
              ),
              stretchModes: const [StretchMode.fadeTitle],
              collapseMode: CollapseMode.parallax,
              titlePadding: const EdgeInsets.symmetric(horizontal: 10),
            ),
          ),
          SliverFillRemaining(
            child: Center(
              child: WebViewWidget(controller: _controller),
              
            ),
          ),
        ],
      ),
    );
  }
}
