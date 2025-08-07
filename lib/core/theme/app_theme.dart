import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_color.dart';
import 'app_font.dart';

class AppTheme {
  AppTheme._();

  static ThemeData lightTheme() {
    return ThemeData(
      scaffoldBackgroundColor: AppColors.bgColor,
      brightness: Brightness.light,
      // appBarTheme: AppBarTheme(
      //   backgroundColor: AppColors.bgColor,
      //   centerTitle: true,
      //   elevation: 2.h,
      //   titleTextStyle: AppFont.bold.s16.copyWith(color: AppColors.white),
      // ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.primaryColor,
        foregroundColor: Colors.black,
        elevation: 2.h,
        extendedTextStyle: AppFont.normal.s14,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryColor,
          elevation: 2.h,
          textStyle: AppFont.normal.s14,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(6.r),
          ),
        ),
      ),
      iconTheme: const IconThemeData(
        color: AppColors.white,
      ),
      visualDensity: VisualDensity.adaptivePlatformDensity,
      fontFamily: GoogleFonts.dmSans().fontFamily,
      textTheme: TextTheme(
        bodySmall: AppFont.normal.s12,
        bodyMedium: AppFont.normal.s14,
        bodyLarge: AppFont.normal.s16,
      ).apply(
        bodyColor: AppColors.white,
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.primaryColor,
      ),
    );
  }

  static ThemeData darkTheme() {
    return ThemeData(
      scaffoldBackgroundColor: const Color(0xFF121212),
      brightness: Brightness.dark,
      appBarTheme: AppBarTheme(
        backgroundColor: const Color(0xFF1E1E1E),
        centerTitle: true,
        elevation: 2.h,
        titleTextStyle: AppFont.bold.s16.copyWith(color: Colors.white),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.primaryColor,
        foregroundColor: Colors.white,
        elevation: 2.h,
        extendedTextStyle: AppFont.normal.s14,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryColor,
          elevation: 2.h,
          textStyle: AppFont.normal.s14.copyWith(color: Colors.white),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(6.r),
          ),
        ),
      ),
      iconTheme: const IconThemeData(
        color: Colors.white,
      ),
      visualDensity: VisualDensity.adaptivePlatformDensity,
      fontFamily: GoogleFonts.dmSans().fontFamily,
      textTheme: TextTheme(
        bodySmall: AppFont.normal.s12,
        bodyMedium: AppFont.normal.s14,
        bodyLarge: AppFont.normal.s16,
      ).apply(
        bodyColor: Colors.white,
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.primaryColor,
      ),
      cardTheme: CardTheme(
        color: const Color(0xFF1E1E1E),
        elevation: 2.h,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6.r),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: Color(0xFF2E2E2E),
      ),
    );
  }
}
