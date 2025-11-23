import 'package:flutter/material.dart';

class TColors {
  //  Brand Colors (Primary must remain D32F2F as requested)
  static const Color primary = Color(0xFFD32F2F); 
  static const Color secondary = Color(0xFFFFA726); 
  static const Color accent = Color(0xFF6C757D); 

  //  Functional / State Colors (Deeper, less cartoonish hues)
  static const Color success = Color(0xFF388E3C); 
  static const Color warning = Color(0xFFFBC02D); 
  static const Color error = Color(0xFFD32F2F); 
  static const Color info = Color(0xFF1976D2); 

  //  Neutral / Grayscale Palette (Refined for professionalism and better contrast)
  static const Color black = Color(0xFF000000);
  static const Color white = Color(0xFFFFFFFF);
  
  static const Color dark = Color(0xFF121212); 
  static const Color darkGray = Color(0xFF333333); 
  static const Color gray = Color(0xFF757575); 
  static const Color mediumGray = Color(0xFFBDBDBD); 
  static const Color lightGray = Color(0xFFEEEEEE); 
  static const Color ultraLightGray = Color(0xFFF5F5F5); 

  //  Text Colors (Optimized for readability)
  static const Color textPrimary = Color(0xFF1D1F23); 
  static const Color textSecondary = Color(0xFF5A5A5A); 
  static const Color textTertiary = Color(0xFF9E9E9E); 
  static const Color textLight = Color(0xFFFFFFFF);

  //  Light Theme Backgrounds
  static const Color background = Color(0xFFF5F5F5);
  static const Color surface = Color(0xFFFFFFFF); 

  //  Dark Theme Backgrounds
  static const Color darkBackground = Color(0xFF1A1A1A); 
  static const Color darkSurface = Color(0xFF2C2C2C); 

  //  Gradients (Updated to use derived primary colors)
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFFE53935), Color(0xFFD32F2F)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient successGradient = LinearGradient(
    colors: [Color(0xFF43A047), Color(0xFF66BB6A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  //  Shadows & Elevation Styles (Slightly softer for a modern, floating effect)
  static List<BoxShadow> lightShadow = [
    BoxShadow(
      color: Colors.black.withOpacity(0.04), 
      blurRadius: 10,
      spreadRadius: 0, 
      offset: const Offset(0, 4),
    ),
  ];

  static List<BoxShadow> darkShadow = [
    BoxShadow(
      color: Colors.black.withOpacity(0.4),
      blurRadius: 12,
      spreadRadius: 0,
      offset: const Offset(0, 6),
    ),
  ];
}
