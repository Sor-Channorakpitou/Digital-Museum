import 'package:flutter/material.dart';

class AppColors {
  static const Color accent = Color(0xFFB45309);
  static const Color background = Color(0xFFFFFFFF);
  static const Color text = Color(0xFF09090B);
  static const Color secondaryText = Color(0xFF71717A);
  static const Color panelBackground = Color(0xFF18181B);
  static const Color border = Color(0xFFE4E4E7);
}

class AppTheme {
  static const String fontSerif = 'DMSerifDisplay';  
  static const String fontSans = 'KantumruyPro';

  static ThemeData theme({String language = 'en'}) {
    final String fontFamily = language == 'km' ? fontSans : fontSerif;

    return ThemeData(
      useMaterial3: true,
      // default background 
      scaffoldBackgroundColor: AppColors.background,
      fontFamily: fontFamily,

      // Main color, root of the color palette
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.accent
      ),

      // Text styling
      textTheme: TextTheme(
        headlineLarge: TextStyle(
          fontFamily: fontFamily,
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: AppColors.text
        ),

        bodyMedium: TextStyle(
          fontFamily: fontFamily,
          fontSize: 14,
          color: AppColors.secondaryText
        )
      ),

      // Button default styling
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.panelBackground,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8)
          ),
        )
      ),
      
    );
  }

}
