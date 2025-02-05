import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:parkochi/core/constants/Ui_Colors.dart';
import 'package:parkochi/core/constants/urlConstants.dart';

class TermsConditionsScreen extends StatefulWidget {
  const TermsConditionsScreen({super.key});

  @override
  State<TermsConditionsScreen> createState() => _TermsConditionsScreenState();
}

class _TermsConditionsScreenState extends State<TermsConditionsScreen> {
   final WebViewController controller = WebViewController();

  @override
  void initState() {
    super.initState();
    print("request loading ..init");
    print("controller${controller.toString()}");
      controller..loadRequest(
        Uri.parse(UrlConstants.termsNConditions),
      );
      // ..setBackgroundColor(background_black);
  }

  @override
  Widget build(BuildContext context) {

    print("request loading buildcontext");
    print("controller${controller.toString()}");


    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        surfaceTintColor:  Theme.of(context).scaffoldBackgroundColor,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: green,
          ),
          onPressed: () {
            context.pop();
          },
        ),
      ),
      body: WebViewWidget(

        controller: controller..setBackgroundColor(Theme.of(context).scaffoldBackgroundColor),
      ),
    );
  }
}
