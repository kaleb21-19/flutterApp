
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:practisemakeperfect/utils/constatnt/colors.dart';

class TTextTheme {
  /// A helper to reduce repeated code
  static TextStyle base({
    required double size,
    required FontWeight weight,
    required Color color,
    double height = 1.4,
    double letterSpacing = 0.2,
  }) {
    return TextStyle(
      fontSize: size.sp,
      fontWeight: weight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
   
    );
  }

  // ---------------- LIGHT THEME ----------------
  static TextTheme lightTextTheme = TextTheme(
    // DISPLAY — biggest text for hero, banners
    displayLarge: base(
      size: 36,
      weight: FontWeight.w800,
      color: TColors.textPrimary,
      height: 1.15,
      letterSpacing: 0,
    ),
    displayMedium: base(
      size: 30,
      weight: FontWeight.w700,
      color: TColors.textPrimary,
      height: 1.2,
    ),

    // HEADLINES — page titles
    headlineLarge: base(
      size: 26,
      weight: FontWeight.w700,
      color: TColors.textPrimary,
      height: 1.25,
    ),
    headlineMedium: base(
      size: 22,
      weight: FontWeight.w600,
      color: TColors.textPrimary,
      height: 1.28,
    ),
    headlineSmall: base(
      size: 20,
      weight: FontWeight.w600,
      color: TColors.textPrimary,
      height: 1.32,
    ),

    // TITLES — section titles, card titles
    titleLarge: base(
      size: 18,
      weight: FontWeight.w700,
      color: TColors.textPrimary,
      height: 1.36,
    ),
    titleMedium: base(
      size: 16,
      weight: FontWeight.w600,
      color: TColors.textPrimary,
      height: 1.38,
    ),
    titleSmall: base(
      size: 14,
      weight: FontWeight.w600,
      color: TColors.textPrimary,
      height: 1.4,
    ),

    // BODY — paragraphs
    bodyLarge: base(
      size: 16,
      weight: FontWeight.w400,
      color: TColors.textSecondary,
      height: 1.55,
    ),
    bodyMedium: base(
      size: 14,
      weight: FontWeight.w400,
      color: TColors.textSecondary,
      height: 1.5,
    ),
    bodySmall: base(
      size: 12,
      weight: FontWeight.w400,
      color: TColors.textTertiary,
      height: 1.45,
    ),

    // LABELS — captions, chips, buttons
    labelLarge: base(
      size: 14,
      weight: FontWeight.w700,
      color: TColors.textPrimary,
      letterSpacing: 0.6,
    ),
    labelMedium: base(
      size: 12,
      weight: FontWeight.w600,
      color: TColors.textSecondary,
      letterSpacing: 0.4,
    ),
    labelSmall: base(
      size: 10,
      weight: FontWeight.w500,
      color: TColors.textTertiary,
      letterSpacing: 0.3,
    ),
  );

  // ---------------- DARK THEME ----------------
  static TextTheme darkTextTheme = TextTheme(
    displayLarge: base(
      size: 36,
      weight: FontWeight.w800,
      color: TColors.white,
      height: 1.15,
    ),
    displayMedium: base(
      size: 30,
      weight: FontWeight.w700,
      color: TColors.white,
    ),

    headlineLarge: base(
      size: 26,
      weight: FontWeight.w700,
      color: TColors.white,
    ),
    headlineMedium: base(
      size: 22,
      weight: FontWeight.w600,
      color: TColors.white,
    ),
    headlineSmall: base(
      size: 20,
      weight: FontWeight.w600,
      color: TColors.white,
    ),

    titleLarge: base(
      size: 18,
      weight: FontWeight.w700,
      color: TColors.white,
    ),
    titleMedium: base(
      size: 16,
      weight: FontWeight.w600,
      color: TColors.white,
    ),
    titleSmall: base(
      size: 14,
      weight: FontWeight.w600,
      color: TColors.gray,
    ),

    bodyLarge: base(
      size: 16,
      weight: FontWeight.w400,
      color: TColors.gray,
    ),
    bodyMedium: base(
      size: 14,
      weight: FontWeight.w400,
      color: TColors.gray,
    ),
    bodySmall: base(
      size: 12,
      weight: FontWeight.w400,
      color: TColors.gray,
    ),

    labelLarge: base(
      size: 14,
      weight: FontWeight.w700,
      color: TColors.white,
    ),
    labelMedium: base(
      size: 12,
      weight: FontWeight.w600,
      color: TColors.gray,
    ),
    labelSmall: base(
      size: 10,
      weight: FontWeight.w500,
      color: TColors.gray,
    ),
  );
}
