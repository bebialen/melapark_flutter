import 'package:flutter/material.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:winpark/core/constants/darkTheme_Colors.dart';

class AppTheme {
  // final DarkUiColors darkColor;

  // AppTheme(
  //     this.darkColor
  //     );
  ThemeData theme() {
    return ThemeData.light().copyWith(
      scaffoldBackgroundColor: Colors.white,
      textTheme: Typography().black.apply(fontFamily: 'Muli'),
      appBarTheme: appBarTheme(),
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



  //============================/
  //dark theming
  ThemeData darkTheme() {
    return ThemeData(

      textTheme: Typography().white.apply(fontFamily: 'Muli'),
      appBarTheme: appBarThemeDark(),


     //background
      scaffoldBackgroundColor: backgroundBlack,

      bottomAppBarTheme: BottomAppBarTheme(
        color: backgroundBlack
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



      useMaterial3: true,
      datePickerTheme: DatePickerThemeData(

      ),

      // drawerTheme: DrawerThemeData(
      //   backgroundColor:
      // )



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


