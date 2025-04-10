import 'package:flutter/material.dart';

class BackgroundImageWidget extends StatefulWidget {
  const BackgroundImageWidget({Key? key}) : super(key: key);

  @override
  _BackgroundImageWidgetState createState() => _BackgroundImageWidgetState();
}

class _BackgroundImageWidgetState extends State<BackgroundImageWidget> {
  bool isDarkMode = false;
  // Default to light mode

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Check if the current theme is dark mode and update state
    final isDark = MediaQuery.of(context).platformBrightness == Brightness.dark;

    bool currentIsDarkMode = Theme.of(context).brightness == Brightness.dark;
    bool currentIsLightMode = Theme.of(context).brightness == Brightness.light;
    // print('the light mode value is ${currentIsLightMode.toString()}');
    if (isDark != isDarkMode) {
      setState(() {
        isDarkMode = isDark;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    print("${isDarkMode.toString()}-----");
    return IgnorePointer(
      ignoring: true, // Prevents interactions from being blocked
      child: Center(
        child: Opacity(
          opacity: 0.1,
          child: Image.asset(
            'assets/images/csml_appbar_img.png',
            color: isDarkMode ? Colors.white : null, // Apply green color filter for dark mode
            width: 250,
            height: 250,
          ),
        ),
      ),
    );
  }
}
