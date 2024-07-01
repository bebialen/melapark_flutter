// import 'package:flutter/material.dart';
//
//
// class AppColors {
//   final Color bookingGreen;
//   final Color bookingGreen500;
//   final Color bookingWhite;
//   final Color bookingOffgrey;
//   final Color bookingGrey500;
//   final Color bookingGrey200;
//   final Color backgroundOffwhite;
//   final Color backgroundLightGrey;
//   final Color greenLight;
//   final Color greenDark;
//   final Color bookingGreenlight;
//   final Color tabGreen;
//   final Color bookingGrey;
//   final Color dimblack;
//   final Color black12;
//   final Color deeporange;
//   final Color backgroundBlack;
//   final Color green;
//   final Color semiblackshade;
//   final Color cyanacc;
//   final Color red;
//   final Color lightGreen;
//   final Color avt;
//   final Color pill;
//   final Color lighticon;
//
//   AppColors({
//     required this.bookingGreen,
//     required this.bookingGreen500,
//     required this.bookingWhite,
//     required this.bookingOffgrey,
//     required this.bookingGrey500,
//     required this.bookingGrey200,
//     required this.backgroundOffwhite,
//     required this.backgroundLightGrey,
//     required this.greenLight,
//     required this.greenDark,
//     required this.bookingGreenlight,
//     required this.tabGreen,
//     required this.bookingGrey,
//     required this.dimblack,
//     required this.black12,
//     required this.deeporange,
//     required this.backgroundBlack,
//     required this.green,
//     required this.semiblackshade,
//     required this.cyanacc,
//     required this.red,
//     required this.lightGreen,
//     required this.avt,
//     required this.pill,
//     required this.lighticon,
//   });
//
//   // ========================================================
//   // Main color theme
//   static final mainColors = AppColors(
//     bookingGreen: Color(0xFF3E7C0F),
//     bookingGreen500: Color(0xFF3E7C0F),
//     bookingWhite: Color(0xFFFFFFFF),
//     bookingOffgrey: Color(0xffd2d2d2),
//     bookingGrey500: Color(0xff444444),
//     bookingGrey200: Color(0xFFDCDCDC),
//     backgroundOffwhite: Color(0xfffaf9f9),
//     backgroundLightGrey: Color(0xFFC4C4C4),
//     greenLight: Color(0xFF59D400),
//     greenDark: Color(0xFF3E8701),
//     bookingGreenlight: Color(0xFF819E6D),
//     tabGreen: Color(0xFF538B31),
//     bookingGrey: Color(0xFF707070),
//     dimblack: Color(0x8A000000),
//     black12: Color(0x1F000000),
//     deeporange: Color(0xFFFF5722),
//     backgroundBlack: Color(0xFF000000),
//     green: Color(0xFF4CAF50),
//     semiblackshade: Color(0x61000000),
//     cyanacc: Color(0xFF18FFFF),
//     red: Color(0xFFFF0000),
//     lightGreen: Color(0xFF90EE90),
//     avt: Color(0xFF3B8B01),
//     pill: Color(0xFF3E7C0F),
//     lighticon: Color(0xFFCFE3C0),
//   );
//
//   // ========================================================
//   // Dark color theme
//   static final darkColors = AppColors(
//     bookingGreen: Color(0xFF2E5C0B),
//     bookingGreen500: Color(0xFF2E5C0B),
//     bookingWhite: Color(0xFFBBBBBB),
//     bookingOffgrey: Color(0xffb2b2b2),
//     bookingGrey500: Color(0xff333333),
//     bookingGrey200: Color(0xFFCCCCCC),
//     backgroundOffwhite: Color(0xffbfbfbf),
//     backgroundLightGrey: Color(0xFFB4B4B4),
//     greenLight: Color(0xFF4C9A00),
//     greenDark: Color(0xFF2E6801),
//     bookingGreenlight: Color(0xFF6C7D57),
//     tabGreen: Color(0xFF3C5F26),
//     bookingGrey: Color(0xFF505050),
//     dimblack: Color(0x6A000000),
//     black12: Color(0x0F000000),
//     deeporange: Color(0xFFCC461B),
//     backgroundBlack: Color(0xFF111111),
//     green: Color(0xFF3C8E3B),
//     semiblackshade: Color(0x50000000),
//     cyanacc: Color(0xFF14CCCC),
//     red: Color(0xFFCC0000),
//     lightGreen: Color(0xFF70C070),
//     avt: Color(0xFF2D6B01),
//     pill: Color(0xFF2E5C0B),
//     lighticon: Color(0xFFAFC1A0),
//   );
// }

// class CustomThemeExtension extends ThemeExtension<CustomThemeExtension> {
//   final Color bookingGreen;
//   final Color bookingGreen500;
//   final Color bookingWhite;
//   final Color bookingOffgrey;
//   final Color bookingGrey500;
//   final Color bookingGrey200;
//   final Color backgroundOffwhite;
//   final Color backgroundLightGrey;
//   final Color greenLight;
//   final Color greenDark;
//   final Color bookingGreenlight;
//   final Color tabGreen;
//   final Color bookingGrey;
//   final Color dimblack;
//   final Color black12;
//   final Color deeporange;
//   final Color backgroundBlack;
//   final Color green;
//   final Color semiblackshade;
//   final Color cyanacc;
//   final Color red;
//   final Color lightGreen;
//   final Color avt;
//   final Color pill;
//   final Color lighticon;
//
//   const CustomThemeExtension({
//     required this.bookingGreen,
//     required this.bookingGreen500,
//     required this.bookingWhite,
//     required this.bookingOffgrey,
//     required this.bookingGrey500,
//     required this.bookingGrey200,
//     required this.backgroundOffwhite,
//     required this.backgroundLightGrey,
//     required this.greenLight,
//     required this.greenDark,
//     required this.bookingGreenlight,
//     required this.tabGreen,
//     required this.bookingGrey,
//     required this.dimblack,
//     required this.black12,
//     required this.deeporange,
//     required this.backgroundBlack,
//     required this.green,
//     required this.semiblackshade,
//     required this.cyanacc,
//     required this.red,
//     required this.lightGreen,
//     required this.avt,
//     required this.pill,
//     required this.lighticon,
//   });
//
//   @override
//   CustomThemeExtension copyWith({
//     Color? bookingGreen,
//     Color? bookingGreen500,
//     Color? bookingWhite,
//     Color? bookingOffgrey,
//     Color? bookingGrey500,
//     Color? bookingGrey200,
//     Color? backgroundOffwhite,
//     Color? backgroundLightGrey,
//     Color? greenLight,
//     Color? greenDark,
//     Color? bookingGreenlight,
//     Color? tabGreen,
//     Color? bookingGrey,
//     Color? dimblack,
//     Color? black12,
//     Color? deeporange,
//     Color? backgroundBlack,
//     Color? green,
//     Color? semiblackshade,
//     Color? cyanacc,
//     Color? red,
//     Color? lightGreen,
//     Color? avt,
//     Color? pill,
//     Color? lighticon,
//   }) {
//     return CustomThemeExtension(
//       bookingGreen: bookingGreen ?? this.bookingGreen,
//       bookingGreen500: bookingGreen500 ?? this.bookingGreen500,
//       bookingWhite: bookingWhite ?? this.bookingWhite,
//       bookingOffgrey: bookingOffgrey ?? this.bookingOffgrey,
//       bookingGrey500: bookingGrey500 ?? this.bookingGrey500,
//       bookingGrey200: bookingGrey200 ?? this.bookingGrey200,
//       backgroundOffwhite: backgroundOffwhite ?? this.backgroundOffwhite,
//       backgroundLightGrey: backgroundLightGrey ?? this.backgroundLightGrey,
//       greenLight: greenLight ?? this.greenLight,
//       greenDark: greenDark ?? this.greenDark,
//       bookingGreenlight: bookingGreenlight ?? this.bookingGreenlight,
//       tabGreen: tabGreen ?? this.tabGreen,
//       bookingGrey: bookingGrey ?? this.bookingGrey,
//       dimblack: dimblack ?? this.dimblack,
//       black12: black12 ?? this.black12,
//       deeporange: deeporange ?? this.deeporange,
//       backgroundBlack: backgroundBlack ?? this.backgroundBlack,
//       green: green ?? this.green,
//       semiblackshade: semiblackshade ?? this.semiblackshade,
//       cyanacc: cyanacc ?? this.cyanacc,
//       red: red ?? this.red,
//       lightGreen: lightGreen ?? this.lightGreen,
//       avt: avt ?? this.avt,
//       pill: pill ?? this.pill,
//       lighticon: lighticon ?? this.lighticon,
//     );
//   }
//
//   @override
//   CustomThemeExtension lerp(ThemeExtension? other, double t) {
//     if (other is! CustomThemeExtension) {
//       return this;
//     }
//     return CustomThemeExtension(
//       bookingGreen: Color.lerp(bookingGreen, other.bookingGreen, t)!,
//       bookingGreen500: Color.lerp(bookingGreen500, other.bookingGreen500, t)!,
//       bookingWhite: Color.lerp(bookingWhite, other.bookingWhite, t)!,
//       bookingOffgrey: Color.lerp(bookingOffgrey, other.bookingOffgrey, t)!,
//       bookingGrey500: Color.lerp(bookingGrey500, other.bookingGrey500, t)!,
//       bookingGrey200: Color.lerp(bookingGrey200, other.bookingGrey200, t)!,
//       backgroundOffwhite: Color.lerp(backgroundOffwhite, other.backgroundOffwhite, t)!,
//       backgroundLightGrey: Color.lerp(backgroundLightGrey, other.backgroundLightGrey, t)!,
//       greenLight: Color.lerp(greenLight, other.greenLight, t)!,
//       greenDark: Color.lerp(greenDark, other.greenDark, t)!,
//       bookingGreenlight: Color.lerp(bookingGreenlight, other.bookingGreenlight, t)!,
//       tabGreen: Color.lerp(tabGreen, other.tabGreen, t)!,
//       bookingGrey: Color.lerp(bookingGrey, other.bookingGrey, t)!,
//       dimblack: Color.lerp(dimblack, other.dimblack, t)!,
//       black12: Color.lerp(black12, other.black12, t)!,
//       deeporange: Color.lerp(deeporange, other.deeporange, t)!,
//       backgroundBlack: Color.lerp(backgroundBlack, other.backgroundBlack, t)!,
//       green: Color.lerp(green, other.green, t)!,
//       semiblackshade: Color.lerp(semiblackshade, other.semiblackshade, t)!,
//       cyanacc: Color.lerp(cyanacc, other.cyanacc, t)!,
//       red: Color.lerp(red, other.red, t)!,
//       lightGreen: Color.lerp(lightGreen, other.lightGreen, t)!,
//       avt: Color.lerp(avt, other.avt, t)!,
//       pill: Color.lerp(pill, other.pill, t)!,
//       lighticon: Color.lerp(lighticon, other.lighticon, t)!,
//     );
//   }
//
//   static CustomThemeExtension light = const CustomThemeExtension(
//     bookingGreen: Color(0xFF3E7C0F),
//     bookingGreen500: Color(0xFF3E7C0F),
//     bookingWhite: Color(0xFFFFFFFF),
//     bookingOffgrey: Color(0xffd2d2d2),
//     bookingGrey500: Color(0xff444444),
//     bookingGrey200: Color(0xFFDCDCDC),
//     backgroundOffwhite: Color(0xfffaf9f9),
//     backgroundLightGrey: Color(0xFFC4C4C4),
//     greenLight: Color(0xFF59D400),
//     greenDark: Color(0xFF3E8701),
//     bookingGreenlight: Color(0xFF819E6D),
//     tabGreen: Color(0xFF538B31),
//     bookingGrey: Color(0xFF707070),
//     dimblack: Color(0x8A000000),
//     black12: Color(0x1F000000),
//     deeporange: Color(0xFFFF5722),
//     backgroundBlack: Color(0xFF000000),
//     green: Color(0xFF4CAF50),
//     semiblackshade: Color(0x61000000),
//     cyanacc: Color(0xFF18FFFF),
//     red: Color(0xFFFF0000),
//     lightGreen: Color(0xFF90EE90),
//     avt: Color(0xFF3B8B01),
//     pill: Color(0xFF3E7C0F),
//     lighticon: Color(0xFFCFE3C0),
//   );
//
//   static CustomThemeExtension dark = const CustomThemeExtension(
//     bookingGreen: Color(0xFF2E5C0B),
//     bookingGreen500: Color(0xFF2E5C0B),
//     bookingWhite: Color(0xFFBBBBBB),
//     bookingOffgrey: Color(0xffb2b2b2),
//     bookingGrey500: Color(0xff333333),
//     bookingGrey200: Color(0xFFCCCCCC),
//     backgroundOffwhite: Color(0xffbfbfbf),
//     backgroundLightGrey: Color(0xFFB4B4B4),
//     greenLight: Color(0xFF4C9A00),
//     greenDark: Color(0xFF2E6801),
//     bookingGreenlight: Color(0xFF6C7D57),
//     tabGreen: Color(0xFF3C5F26),
//     bookingGrey: Color(0xFF505050),
//     dimblack: Color(0x6A000000),
//     black12: Color(0x0F000000),
//     deeporange: Color(0xFFCC461B),
//     backgroundBlack: Color(0xFF111111),
//     green: Color(0xFF3C8E3B),
//     semiblackshade: Color(0x50000000),
//     cyanacc: Color(0xFF14CCCC),
//     red: Color(0xFFCC0000),
//     lightGreen: Color(0xFF70C070),
//     avt: Color(0xFF2D6B01),
//     pill: Color(0xFF2E5C0B),
//     lighticon: Color(0xFFAFC1A0),
//   );
// }

import 'dart:ui';

const Color background_grey = Color(0xFFEFEFEF);
const Color booking_green = Color(0xFF3E7C0F);
const Color booking_green500 = Color(0xFF3E7C0F);
const Color booking_white = Color(0xFFFFFFFF);
const Color booking_offgrey = Color(0xffd2d2d2);
const Color booking_grey500 = Color(0xff444444);
const Color booking_grey200 = Color(0xFFDCDCDC);
const Color background_offwhite = Color(0xfffaf9f9);
const Color background_lightGrey = Color(0xFFC4C4C4);
const Color green_light = Color(0xFF59D400);
const Color green_dark = Color(0xFF3E8701);
const Color booking_greenlight = Color(0xFF819E6D);
const Color tab_green = Color(0xFF538B31);
const booking_grey = Color(0xFF707070);
const dimblack = Color(0x8A000000); // used in fonts of t&c page
const black12 = Color(0x1F000000);

const deeporange = Color(0xFFFF5722);

const background_black = Color(0xFF000000);
const green = Color(0xFF4CAF50);
const semiblackshade = Color(0x61000000);
const cyanacc = Color(0xFF18FFFF);
const red = Color(0xFFFF0000);
const lightGreen = Color(0xFF90EE90);
const avt = Color(0xFF3B8B01);
const pill = Color(0xFF3E7C0F);
const lighticon = Color(0xFFCFE3C0);
const introActionText = Color(0xFF6B54A6);
