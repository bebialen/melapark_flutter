import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData theme() {
    return ThemeData(
      scaffoldBackgroundColor: Colors.white,
      fontFamily: 'Muli',
      appBarTheme: appBarTheme(),
    );
  }

  static AppBarTheme appBarTheme() {
    return const AppBarTheme(
      color: Colors.white,
      elevation: 5,
      centerTitle: true,
      iconTheme: IconThemeData(color: Colors.grey),
      titleTextStyle: TextStyle(color: Colors.blueGrey, fontSize: 18),
    );
  }
}
