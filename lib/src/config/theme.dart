import 'package:flutter/material.dart';

final ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark,
  primaryColor: Color(0xFF1F1F1F),
  scaffoldBackgroundColor: Color(0xFF121212),
  appBarTheme: AppBarTheme(
    backgroundColor: Color(0xFF1F1F1F),
    foregroundColor: Colors.white,
    elevation: 2,
    centerTitle: true,
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Color(0xFF2E2E2E),
      foregroundColor: Colors.white,
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Color(0xFF1E1E1E),
    contentPadding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide.none,
    ),
    hintStyle: TextStyle(color: Colors.grey[400]),
  ),
  textTheme: TextTheme(
    bodyMedium: TextStyle(color: Colors.white),
    bodyLarge: TextStyle(color: Colors.white),
    titleMedium: TextStyle(color: Colors.white),
    labelLarge: TextStyle(color: Colors.white),
  ),
  iconTheme: IconThemeData(color: Colors.white),
  cardColor: Color(0xFF1E1E1E),
  dialogBackgroundColor: Color(0xFF1F1F1F),
  popupMenuTheme: PopupMenuThemeData(
    color: Color(0xFF2A2A2A),
    textStyle: TextStyle(color: Colors.white),
  ),
  dataTableTheme: DataTableThemeData(
    headingRowColor: MaterialStateProperty.all(Color(0xFF1F1F1F)),
    dataRowColor: MaterialStateProperty.all(Color(0xFF1E1E1E)),
    headingTextStyle: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
    dataTextStyle: TextStyle(color: Colors.white),
  ),
);
