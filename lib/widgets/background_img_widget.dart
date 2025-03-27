import 'package:flutter/material.dart';

class BackgroundImageWidget extends StatefulWidget {
  const BackgroundImageWidget({Key? key}) : super(key: key);

  @override
  _BackgroundImageWidgetState createState() => _BackgroundImageWidgetState();
}

class _BackgroundImageWidgetState extends State<BackgroundImageWidget> {
  bool isDarkMode = false;  // Default to light mode

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Check if the current theme is dark mode and update state
    bool currentIsDarkMode = Theme.of(context).brightness == Brightness.dark;
    if (currentIsDarkMode != isDarkMode) {
      setState(() {
        isDarkMode = currentIsDarkMode;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // print("${isDarkMode.toString()}-----");
    return IgnorePointer(
      ignoring: true, // Prevents interactions from being blocked
      child: Center(
        child: Opacity(
          opacity: 0.1,
          child: Image.asset(
            'assets/images/csml_appbar_img.png',
            color: isDarkMode ? Colors.green : null, // Apply green color filter for dark mode
            width: 250,
            height: 250,
          ),
        ),
      ),
    );
  }
}
