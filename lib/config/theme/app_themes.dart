import 'package:flutter/material.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:winpark/core/constants/darkTheme_Colors.dart';

class AppTheme {
  ThemeData theme() {
    return ThemeData.light().copyWith(
      scaffoldBackgroundColor: Colors.white,
      unselectedWidgetColor: background_grey,
      textTheme: Typography().black.apply(fontFamily: 'Muli'),
      appBarTheme: appBarTheme(),
      //background

      bottomAppBarTheme: BottomAppBarTheme(
        color: booking_white,
        shadowColor: booking_grey,
      ),

      //switch theme

      switchTheme: SwitchThemeData(
        // overlayColor: Color

      ),

      //Drop down theme





      //Gf button theme
      buttonTheme: ButtonThemeData(
        highlightColor: Colors.grey,


        colorScheme: ColorScheme(
          primary: secondaryButtonColorLight, // Primary color

          secondary: Colors.green, // Secondary color
          // secondaryVariant: Colors.greenAccent, // A variant of the secondary color
          surface: Colors.white, // Surface color
          background: Colors.grey[500]!, // Background color
          error: Colors.red, // Error color
          onPrimary: Colors.black12, // Color on primary
          onSecondary: Colors.black, // Color on secondary
          onSurface: Colors.black, // Color on surface
          onBackground: Colors.black, // Color on background
          onError: Colors.white, // Color on error
          brightness: Brightness.light, // Brightness (light or dark)
        ),
        splashColor: Colors.lightBlueAccent, // Border color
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
      // color: Colors.white,
      backgroundColor: Colors.white,
      elevation: 5,
      centerTitle: true,
      // iconTheme: IconThemeData(color: Colors.grey),
      titleTextStyle: TextStyle(color: Colors.black, fontSize: 18),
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
      //background secondary
      unselectedWidgetColor: backgroundBlack,

      bottomAppBarTheme: BottomAppBarTheme(
        color: backgroundBlack,
            shadowColor: Colors.blueGrey,
      ),

      //GF button Theme

      buttonTheme: ButtonThemeData(
        highlightColor: Colors.grey,


        colorScheme: ColorScheme(
          primary: secondaryButtonColor, // Primary color

          secondary: Colors.green, // Secondary color
          // secondaryVariant: Colors.greenAccent, // A variant of the secondary color
          surface: Colors.white, // Surface color
          background: Colors.grey[500]!, // Background color
          error: Colors.red, // Error color
          onPrimary: Colors.black12, // Color on primary
          onSecondary: Colors.black, // Color on secondary
          onSurface: Colors.black, // Color on surface
          onBackground: Colors.black, // Color on background
          onError: Colors.white, // Color on error
          brightness: Brightness.light, // Brightness (light or dark)
        ),
        splashColor: Colors.lightBlueAccent, // Border color
      ),

      // //Bottom App
      // buttonTheme: ButtonThemeData(
      //   highlightColor: Colors.grey,
      //
      //
      //   colorScheme: ColorScheme(
      //     primary: secondaryButtonColorLight, // Primary color
      //
      //     secondary: Colors.green, // Secondary color
      //     // secondaryVariant: Colors.greenAccent, // A variant of the secondary color
      //     surface: Colors.white, // Surface color
      //     background: Colors.grey[500]!, // Background color
      //     error: Colors.red, // Error color
      //     onPrimary: Colors.black12, // Color on primary
      //     onSecondary: Colors.black, // Color on secondary
      //     onSurface: Colors.black, // Color on surface
      //     onBackground: Colors.black, // Color on background
      //     onError: Colors.white, // Color on error
      //     brightness: Brightness.light, // Brightness (light or dark)
      //   ),
      //   splashColor: Colors.lightBlueAccent, // Border color
      // ),


      //primary colors
      primaryColorDark:primaryColor ,
      indicatorColor: secondaryColor,

      //text colors
      primaryColor: primaryTextColor, //black
      secondaryHeaderColor: secondaryTextColor,//dimblack
      cardColor: listTrailingTextColor, //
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
          color: cardColor,
              // shadowColor:Colors.grey,
        // elevation:
      ),
      //Button Colors

      // buttonTheme: ButtonThemeData(
      //   buttonColor:
      //
      //
      //
      // ),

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


