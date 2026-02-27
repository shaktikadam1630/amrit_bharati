import 'package:flutter/material.dart';

class AppTheme {
  // Website Colors (Exact style like screenshot)
  static const Color primaryOrange = Color(0xFFF26522);
  static const Color pageBackground = Color(0xFFF4F4F4);
  // alias for quick usage
  static const Color pageBg = Color(0xFFF4F4F4);
  static const Color headingText = Color(0xFF333333);
  static const Color normalText = Color(0xFF555555);
  static const Color borderColor = Color(0xFFCCCCCC);
  static const Color white = Color(0xFFFFFFFF);
  static const Color errorRed = Color(0xFFD32F2F);

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,

    scaffoldBackgroundColor: pageBackground,

    colorScheme: const ColorScheme.light(
      primary: primaryOrange,
      onPrimary: white,
      surface: white,
      onSurface: headingText,
      error: errorRed,
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: white,
      foregroundColor: headingText,
      elevation: 0,
      centerTitle: true,
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(color: borderColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(color: borderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(color: primaryOrange, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(color: errorRed),
      ),
      labelStyle: const TextStyle(
        color: normalText,
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryOrange,
        foregroundColor: white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        padding: const EdgeInsets.symmetric(vertical: 14),
        textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
      ),
    ),

    textTheme: const TextTheme(
      headlineSmall: TextStyle(
        fontFamily: 'Poppins',
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: headingText,
      ),
      bodyMedium: TextStyle(
        fontFamily: 'Poppins',
        fontSize: 14,
        color: normalText,
      ),
    ),
  );

  static const LinearGradient lightGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [white, pageBg],
  );

  // Soft shadow for cards / forms
  static const List<BoxShadow> softShadow = [
    BoxShadow(color: Color(0x1A000000), blurRadius: 12, offset: Offset(0, 6)),
  ];

  // Animation durations
  static const Duration shortAnimationDuration = Duration(milliseconds: 300);
  static const Duration mediumAnimationDuration = Duration(milliseconds: 500);
  static const Duration longAnimationDuration = Duration(milliseconds: 800);
  static const Duration veryLongAnimationDuration = Duration(
    milliseconds: 1200,
  );

  // Curves
  static const Curve smoothCurve = Curves.easeInOut;
  static const Curve enteringCurve = Curves.easeOut;
  static const Curve bounceCurve = Curves.elasticOut;
}
