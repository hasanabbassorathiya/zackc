import 'package:flutter/material.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/App_Color_image/All_Colors/all_colors.dart';
// import 'package:cryptoandcoapp/widgets/dark_color.dart';
// import 'package:cryptoandcoapp/widgets/light_color.dart';
// import 'package:cryptoandcoapp/widgets/text.dart';

class MyTheme {
  static ThemeData themeData(bool isDarkTheme, BuildContext context) {
    // We are forcing a "Modern Dark" aesthetic as the primary look for now, 
    // but preserving the boolean structure if light mode is strictly required later.
    // For a crypto app, Dark Mode is the standard "Pro" look.
    
    return ThemeData(
      // Primary Colors
      primaryColor: AppAllColours.backgroundColor,
      scaffoldBackgroundColor: AppAllColours.backgroundColor, // Sets global background
      
      // Card & Container Colors
      cardColor: AppAllColours.container,
      canvasColor: AppAllColours.backgroundColor,
      
      // Brightness & Color Scheme
      brightness: Brightness.dark,
      colorScheme: const ColorScheme.dark(
        primary: AppAllColours.buttonBg,
        secondary: AppAllColours.buttonBg,
        surface: AppAllColours.container,
        onPrimary: AppAllColours.buttonText,
        onSurface: AppAllColours.text,
      ),

      // Text Theme (Global Typography)
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: AppAllColours.text),
        bodyMedium: TextStyle(color: AppAllColours.text),
        titleMedium: TextStyle(color: AppAllColours.text),
        titleSmall: TextStyle(color: AppAllColours.hintText),
      ),

      // AppBar Theme
      appBarTheme: const AppBarTheme(
        backgroundColor: AppAllColours.backgroundColor,
        elevation: 0.0,
        iconTheme: IconThemeData(color: AppAllColours.text),
        titleTextStyle: TextStyle(
          color: AppAllColours.text,
          fontSize: 20,
          fontWeight: FontWeight.bold,
          fontFamily: 'Manrope',
        ),
      ),

      // Input Decoration (TextFields)
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppAllColours.container,
        hintStyle: const TextStyle(color: AppAllColours.hintText),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: const BorderSide(color: AppAllColours.buttonBg, width: 1.5),
        ),
      ),

      // Button Theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppAllColours.buttonBg,
          foregroundColor: AppAllColours.buttonText,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        ),
      ),

      fontFamily: 'Manrope', // Enforce Manrope globally
      visualDensity: VisualDensity.adaptivePlatformDensity,
    );
  }
}
