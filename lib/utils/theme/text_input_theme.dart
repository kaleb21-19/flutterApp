import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:practisemakeperfect/utils/constatnt/colors.dart';
import 'package:practisemakeperfect/utils/constatnt/size.dart';
import 'package:practisemakeperfect/utils/theme/text_them.dart';


class TInputDecorationTheme {
  // LIGHT
  static InputDecorationTheme lightInputDecorationTheme = InputDecorationTheme(
    filled: true,
    fillColor: Colors.grey.shade50,
    contentPadding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 16.w),
    hintStyle: TTextTheme.lightTextTheme.bodyMedium?.copyWith(color: Colors.grey),
    labelStyle: TTextTheme.lightTextTheme.bodyMedium?.copyWith(color: Colors.black87),
    errorStyle: TTextTheme.lightTextTheme.bodySmall?.copyWith(color: TColors.error),

    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(TSize.radiusMd),
      borderSide: BorderSide(color: Colors.grey, width: 1.w),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(TSize.radiusMd),
      borderSide: BorderSide(color: Colors.grey, width: 1.w),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(TSize.radiusMd),
      borderSide: BorderSide(color: TColors.primary, width: 1.8.w),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(TSize.radiusMd),
      borderSide: BorderSide(color: TColors.error, width: 1.5.w),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(TSize.radiusMd),
      borderSide: BorderSide(color: TColors.error, width: 1.8.w),
    ),
  );

  // DARK
  static InputDecorationTheme darkInputDecorationTheme = InputDecorationTheme(
    filled: true,
    fillColor: Colors.grey.shade900,
    contentPadding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 16.w),
    hintStyle: TTextTheme.darkTextTheme.bodyMedium?.copyWith(color: Colors.grey.shade500),
    labelStyle: TTextTheme.darkTextTheme.bodyLarge?.copyWith(color: Colors.white),
    errorStyle: TTextTheme.darkTextTheme.bodySmall?.copyWith(color: TColors.error),

    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(TSize.radiusMd),
      borderSide: BorderSide(color: Colors.grey, width: 1.w),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(TSize.radiusMd),
      borderSide: BorderSide(color: Colors.grey, width: 1.w),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(TSize.radiusMd),
      borderSide: BorderSide(color: TColors.primary, width: 1.8.w),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(TSize.radiusMd),
      borderSide: BorderSide(color: TColors.error, width: 1.5.w),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(TSize.radiusMd),
      borderSide: BorderSide(color: TColors.error, width: 1.8.w),
    ),
  );
}
