import 'package:flutter/material.dart';

class AppAllColours {
  // Modern Dark Theme Palette
  static const Color backgroundColor = Color(0xFF0B0E11); // Deep Dark Blue/Black
  static const Color container = Color(0xFF1E2329); // Lighter Card Background
  static const Color containerLight = Color(0xFF2B3139); // Hover/Active Card

  // Primary Brand Color (Yellow) - Kept for recognition but tweaked for dark mode contrast
  static const Color buttonBg = Color(0xFFFCD535); 
  static const Color buttonText = Color(0xFF0B0E11); // Dark text on yellow button

  // Typography
  static const Color text = Color(0xFFEAECEF); // Off-White for primary text (easier on eyes)
  static const Color whiteText = Color(0xFFFFFFFF);
  static const Color hintText = Color(0xFF848E9C); // Cool Grey for secondary text
  
  // Accents & Indicators
  static const Color green = Color(0xFF0ECB81); // Binance-style Green
  static const Color red = Color(0xFFF6465D); // Binance-style Red
  static const Color blackLine = Color(0xFF2B3139); // Divider color

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFFFCD535), Color(0xFFFBC02D)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient darkCardGradient = LinearGradient(
    colors: [Color(0xFF1E2329), Color(0xFF242A32)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
