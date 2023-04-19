import 'package:flutter/material.dart';

class DoryThemes {
  static ThemeData get lightTheme => ThemeData(
      useMaterial3: true,
      colorSchemeSeed: Colors.red,
      fontFamily: 'GmarketSansTTF',
      splashColor: Colors.white,
      textTheme: _textTheme,
      appBarTheme: _appBarTheme,
      visualDensity: VisualDensity.adaptivePlatformDensity,
      brightness: Brightness.light);

  static ThemeData get darkTheme => ThemeData(
      colorSchemeSeed: Colors.lime,
      fontFamily: 'GmarketSansTTF',
      splashColor: Colors.white,
      textTheme: _textTheme,
      visualDensity: VisualDensity.adaptivePlatformDensity,
      brightness: Brightness.dark);

  // * AppBar의 기본 테마
  static const AppBarTheme _appBarTheme =
      AppBarTheme(backgroundColor: Colors.white, iconTheme: IconThemeData(color: Colors.black), elevation: 0);

  static const TextTheme _textTheme = TextTheme(
    headlineLarge: TextStyle(
      fontSize: 32,
      fontWeight: FontWeight.w400,
      // color: DoryColors.primaryColor,
    ),
    subtitle1: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w500,
    ),
    subtitle2: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w400,
    ),
    bodyText1: TextStyle(
      fontSize: 15,
      fontWeight: FontWeight.w300,
    ),
    bodyText2: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w300,
    ),
    button: TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w300,
    ),
  );
}
