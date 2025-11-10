import 'package:chat_app/config/colors.dart';
import 'package:flutter/material.dart';

var lighttheme = ThemeData.light().copyWith(
  brightness: Brightness.light,
  useMaterial3: true,
  appBarTheme: AppBarTheme(backgroundColor: Colors.white),
  colorScheme: ColorScheme.light(
    primary: Colors.blue,
    onPrimary: Colors.white,
    surface: Colors.white,
    onSurface: Colors.black,
    primaryContainer: Colors.blue.shade100,
    onPrimaryContainer: Colors.black,
    error: Colors.red,
    onError: Colors.white,
  ),
);
var darktheme = ThemeData.dark().copyWith(
  brightness: Brightness.dark,
  useMaterial3: true,
  appBarTheme: AppBarTheme(
    backgroundColor: darkcontainercolor, // Use primaryContainer color globally
  ),
  colorScheme: ColorScheme.dark(
    primary: darkprimarycolor,
    onPrimary: darkonbackgroundcolor,
    surface: darkbackgroundcolor,
    onSurface: darkonbackgroundcolor,
    primaryContainer: darkcontainercolor, // Ensure it's set in ColorScheme
    onPrimaryContainer: darkoncontainercolor,
    error: plugicon,
    onError: appbar,
  ),

  inputDecorationTheme: InputDecorationTheme(
    fillColor: darkbackgroundcolor,
    filled: true,
    border: UnderlineInputBorder(
      borderSide: BorderSide.none,
      borderRadius: BorderRadius.circular(10),
    ),
  ),
  textTheme: TextTheme(
    headlineLarge: TextStyle(
      fontSize: 35,
      color: darkprimarycolor,
      fontWeight: FontWeight.w800,
      fontFamily: "Poppins",
    ),
    headlineMedium: TextStyle(
      fontSize: 30,
      color: darkonbackgroundcolor,
      fontWeight: FontWeight.w700,
      fontFamily: "Poppins",
    ),
    headlineSmall: TextStyle(
      fontSize: 20,
      color: darkonbackgroundcolor,
      fontWeight: FontWeight.w600,
      fontFamily: "Poppins",
    ),
    bodyLarge: TextStyle(
      fontSize: 20,
      color: darkoncontainercolor,
      fontWeight: FontWeight.w600,
      fontFamily: "Poppins",
    ),
    bodyMedium: TextStyle(
      fontSize: 15,
      color: darkoncontainercolor,
      fontWeight: FontWeight.w400,
      fontFamily: "Poppins",
    ),
    labelLarge: TextStyle(
      fontSize: 20,
      color: darkoncontainercolor,
      fontWeight: FontWeight.w400,
      fontFamily: "Poppins",
    ),
    labelMedium: TextStyle(
      fontSize: 15,
      color: darkoncontainercolor,
      fontWeight: FontWeight.w400,
      fontFamily: "Poppins",
    ),
    labelSmall: TextStyle(
      fontSize: 10,
      color: darkoncontainercolor,
      fontWeight: FontWeight.w300,
      fontFamily: "Poppins",
    ),
  ),
);
