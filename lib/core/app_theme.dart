import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:otex_app/core/constants/app_colors.dart';

abstract final class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.white,
    fontFamily: "Tajawal",
    colorScheme: ColorScheme.fromSeed(
      primary: AppColors.blue,
      onPrimary: AppColors.lightBlue,
      primaryFixed: AppColors.darkBlue,
      secondary: AppColors.white,
      onSecondary: AppColors.black,
      onSecondaryFixed: AppColors.semiBlack,
      onSurface: AppColors.green,
      error: AppColors.red,
      onError: AppColors.orange,
      seedColor: Colors.deepPurple,
      brightness: Brightness.light,
    ),
    textTheme: TextTheme(
      headlineLarge: TextStyle(
        fontSize: 24.sp,
        fontWeight: FontWeight.w500,
        color: AppColors.semiBlack,
      ),
      labelLarge: TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeight.w500,
        color: AppColors.semiBlack,
      ),
      bodyLarge: TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w500,
        color: AppColors.semiBlack.withValues(alpha: 0.5),
      ),
      bodyMedium: TextStyle(
        fontSize: 12.sp,
        fontWeight: FontWeight.w400,
        color: AppColors.semiBlack,
      ),
      bodySmall: TextStyle(
        fontSize: 10.sp,
        fontWeight: FontWeight.w400,
        color: AppColors.semiBlack,
      ),
    ),

    appBarTheme: AppBarTheme(
      scrolledUnderElevation: 0,
      backgroundColor: AppColors.white,
      titleTextStyle: TextStyle(
        fontSize: 20.sp,
        fontWeight: FontWeight.w500,
        color: AppColors.black,
      ),
      centerTitle: false,
      surfaceTintColor: AppColors.black,
      foregroundColor: AppColors.black,
    ),
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: AppColors.blue,
      selectionHandleColor: AppColors.blue,
      selectionColor: AppColors.blue.withValues(alpha: 0.2),
    ),
  );
}
