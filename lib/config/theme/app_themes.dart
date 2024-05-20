import 'package:flutter/material.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';

class AppTheme {
  static ThemeData theme() {
    return ThemeData.light().copyWith(
      scaffoldBackgroundColor: Colors.white,
      textTheme: Typography().black.apply(fontFamily: 'Muli'),
      appBarTheme: appBarTheme(),
    );
  }

  static ThemeData darkTheme() {
    return ThemeData(
      scaffoldBackgroundColor: Colors.black,
      textTheme: Typography().white.apply(fontFamily: 'Muli'),
      appBarTheme: appBarThemeDark(),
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

  static AppBarTheme appBarThemeDark() {
    return const AppBarTheme(
      color: Colors.white,
      elevation: 5,
      centerTitle: true,
      iconTheme: IconThemeData(color: Colors.grey),
      titleTextStyle: TextStyle(color: Colors.blueGrey, fontSize: 18),
    );
  }
}
