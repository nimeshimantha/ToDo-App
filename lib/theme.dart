import 'package:flutter/material.dart';


final lightBlueScheme = ColorScheme.fromSeed(seedColor: Colors.lightBlue);


ThemeData appTheme() {
  return ThemeData(
    useMaterial3: true,
    colorScheme: lightBlueScheme,
    brightness: Brightness.light,
    scaffoldBackgroundColor: lightBlueScheme.surface,
    appBarTheme: AppBarTheme(
      backgroundColor: lightBlueScheme.surface,
      foregroundColor: lightBlueScheme.onSurface,
      elevation: 0,
      centerTitle: true,
    ),

    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: lightBlueScheme.primary,
      foregroundColor: lightBlueScheme.onPrimary,
    ),

    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    ),

    listTileTheme: const ListTileThemeData(
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
    ),
  );
}