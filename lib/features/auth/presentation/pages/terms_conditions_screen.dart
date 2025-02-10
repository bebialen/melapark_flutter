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
  late final WebViewController controller;
  bool isLoading = true;  // Track loading state

  @override
  void initState() {
    super.initState();
    print("Initializing WebView...");

    // Initialize WebViewController
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            // Update progress bar if necessary
            setState(() {
              isLoading = progress < 100;  // Show loading until the progress reaches 100%
            });
          },
          onPageStarted: (String url) {
            print("Page started loading: $url");
          },
          onPageFinished: (String url) {
            print("Page finished loading: $url");
            setState(() {
              isLoading = false; // Hide loading indicator once the page is fully loaded
            });
          },
          onHttpError: (HttpResponseError error) {
            print("HTTP error: ${error.response}");
            setState(() {
              isLoading = false; // Hide loading indzicator on error
            });
          },
          onWebResourceError: (WebResourceError error) {
            print("WebResource error: ${error.description}");
            setState(() {
              isLoading = false; // Hide loading indicator on error
            });
          },
        ),
      );

    // Adding post frame callback to ensure the controller is ready before loading
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.loadRequest(Uri.parse(UrlConstants.termsNConditions)); // Initial URL load
    });
  }
  @override
  void didUpdateWidget(covariant TermsConditionsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    print("Screen updated, reloading WebView...");
    controller.reload(); // Reload WebView when the screen is revisited
  }
  @override
  void dispose() {
    // Dispose of the controller properly when the widget is disposed
    controller.clearCache();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print("Building TermsConditionsScreen");

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        surfaceTintColor: Theme.of(context).scaffoldBackgroundColor,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: green,
          ),
          onPressed: () {
            context.pop(); // Go back to previous screen
          },
        ),
      ),
      body: Stack(
        children: [
          WebViewWidget(
            controller: controller,
          ),
          if (isLoading) // Show loading indicator while the page is loading
            Center(
              child: CircularProgressIndicator(),
            ),
        ],
      ),
    );
  }
}