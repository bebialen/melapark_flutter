import 'package:flutter/material.dart';
import 'package:winpark/core/constants/darkTheme_Colors.dart';

class AppTheme {
  ThemeData theme() {
    return ThemeData.light().copyWith(
      scaffoldBackgroundColor: Colors.white,
      textTheme: Typography().black.apply(fontFamily: 'Muli'),
      appBarTheme: appBarTheme(),
      //background

      bottomAppBarTheme: BottomAppBarTheme(
        color: backgroundBlack,
        shadowColor: Colors.white,
      ),
      //primary colors
      primaryColorDark:primaryColorLight ,
      indicatorColor: secondaryColorLight,
      //text colors
      primaryColor: primaryTextColorLight,
      secondaryHeaderColor: secondaryTextColorLight,
      cardColor: listTrailingTextColorLight,
      hintColor: hintTextColorLight,
      dividerColor: buttonTextColorLight,
      //button colors
      splashColor: primaryButtonColorLight,
      shadowColor: secondaryButtonColorLight,
      //Other UI Colors
      canvasColor: errorColorLight,
      highlightColor: successColorLight,
      disabledColor: warningColorLight,

      dialogTheme: DialogTheme(
          backgroundColor: backgroundLight,
          titleTextStyle: TextStyle(color: primaryTextColorLight),
          contentTextStyle: TextStyle(color: secondaryTextColorLight)
      ),

      //card colors
      cardTheme: CardTheme(
          color: cardColorLight
      ),
      //Button Colors



      useMaterial3: true,
      datePickerTheme: DatePickerThemeData(

      ),
    );
  }
  AppBarTheme appBarTheme() {
    return  AppBarTheme(
      color: Colors.white,
      elevation: 5,
      centerTitle: true,
      iconTheme: IconThemeData(color: Colors.grey),
      titleTextStyle: TextStyle(color: Colors.blueGrey, fontSize: 18),
    );
  }
  //============================//
  //dark theming
  ThemeData darkTheme() {
    return ThemeData(


      textTheme: Typography().white.apply(fontFamily: 'Muli'),
      appBarTheme: appBarThemeDark(),
      //background
      scaffoldBackgroundColor: backgroundBlack,

      bottomAppBarTheme: BottomAppBarTheme(
        color: backgroundBlack,
            shadowColor: Colors.white,
      ),


      //primary colors
      primaryColorDark:primaryColor ,
      indicatorColor: secondaryColor,

      //text colors
      primaryColor: primaryTextColor,
      secondaryHeaderColor: secondaryTextColor,
      cardColor: listTrailingTextColor,
      hintColor: hintTextColor,
      dividerColor: buttonTextColor,

      //button colors
      splashColor: primaryButtonColor,
      shadowColor: secondaryButtonColor,
      //Other UI Colors
      canvasColor: errorColor,
      highlightColor: successColor,
      disabledColor: warningColor,

      //card colors
      cardTheme: CardTheme(
          color: cardColor
      ),
      //Button Colors

      dialogTheme: DialogTheme(
        backgroundColor: backgroundBlack,
        titleTextStyle: TextStyle(color: primaryTextColor),
        contentTextStyle: TextStyle(color: secondaryTextColor)
      ),



      useMaterial3: true,
      datePickerTheme: DatePickerThemeData(

      ),





    );
  }


  // static CardDarkTheme cardDarkTheme() {
  //   return const cardDarkTheme(
  //     color: Colors.white,
  //     elevation: 5,
  //     centerTitle: true,
  //     iconTheme: IconThemeData(color: Colors.grey),
  //     titleTextStyle: TextStyle(color: Colors.blueGrey, fontSize: 18),
  //   );
  // }



  static AppBarTheme appBarThemeDark() {
    return AppBarTheme(
      color: Colors.black54,
      elevation: 5,


      centerTitle: true,
      iconTheme: IconThemeData(color: Colors.grey),
      titleTextStyle: TextStyle(color: Colors.blueGrey, fontSize: 18),
    );
  }



}


