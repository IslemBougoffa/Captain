import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:Captain/core/constants/app_constants.dart';

class AppTheme {
  // Colors
  static const Color primaryColor = Color(0xFFFDCF61);
  static const Color backgroundColor = Color(0xFF212121);
  static const Color whiteColor = Color(0xFFFFFFFF);
  static const Color errorColor = Color(0xFFFF4757);
  static const Color textPrimaryColor = Color(0xFF181818);
  static const Color borderColor = Color(0xFFE8E8E8);
  static const Color greyLightHoverColor = Color(0xFFDEDEDE);
  static const Color greyLightColor = Color(0xFF333333);
  static const Color greyDashLightColor = Color(0xFF626262);
  static const Color greyNormalHoverColor = Color(0xFFFAFAFA);
  static const Color greyDarkColor = Color(0xFF626262);
  static const Color greyDarkerColor = Color(0xFF414141);
  static const Color yellowLight = Color(0xFFFEF0CE);
  static const Color redColor = Color(0xFFF75555);
  static const Color pinkColor = Color(0xFFFDDDDD);
  static const Color blackColor = Color(0xFF000000);
  static const Color greenColor = Color(0xFF0CC25F);
  static const Color successSnackBarColor = Color(0xFFCEF3DF);
  static const Color orangeColor = Color(0xFFFF7403);
  static const Color lightGreyColor = Color(0xFFBABABA);
  static const Color offWhiteColor = Color(0xFFE9E9E9);
  static const Color chatDividerColor = Color(0xFF4D4D4D);

  ///
  /// | NAME           | SIZE |  WEIGHT |
  /// |----------------|------|---------|
  /// | displayLarge   | 57.0 | light   |
  /// | displayMedium  | 45.0 | light   |
  /// | displaySmall   | 36.0 | regular |
  /// | headlineLarge  | 32.0 | regular |
  /// | headlineMedium | 28.0 | regular |
  /// | headlineSmall  | 24.0 | regular |
  /// | titleLarge     | 22.0 | medium  |
  /// | titleMedium    | 20.0 | regular |
  /// | titleSmall     | 14.0 | medium  |
  /// | bodyLarge      | 16.0 | regular |
  /// | bodyMedium     | 14.0 | regular |
  /// | bodySmall      | 12.0 | regular |
  /// | labelLarge     | 14.0 | medium  |
  /// | labelMedium    | 12.0 | medium  |
  /// | labelSmall     | 10.0 | regular |
  ///
  /// ..here "light" is `FontWeight300`, "regular" is `FontWeight400` and
  /// "medium" is `FontWeight500`.
  ///

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      primarySwatch: Colors.blue,
      primaryColor: primaryColor,
      scaffoldBackgroundColor: backgroundColor,
      fontFamily: AppConstants.fontFamily,
      iconTheme: IconThemeData(color: whiteColor),
      appBarTheme: const AppBarTheme(
        backgroundColor: backgroundColor,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: whiteColor),
        titleTextStyle: TextStyle(color: textPrimaryColor, fontSize: 18, fontWeight: FontWeight.w600, fontFamily: AppConstants.fontFamily),
      ),
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        brightness: Brightness.dark,
        primary: primaryColor,
        onPrimary: whiteColor,
        secondary: textPrimaryColor,
        onSecondary: textPrimaryColor,
        error: errorColor,
        onError: errorColor,
        surface: backgroundColor,
        onSurface: backgroundColor,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: AppTheme.whiteColor,
          elevation: 0,
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, fontFamily: AppConstants.fontFamily),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primaryColor,
          side: const BorderSide(color: primaryColor),
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, fontFamily: AppConstants.fontFamily),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: whiteColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primaryColor, width: 2),
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
      cardTheme: CardThemeData(
        color: whiteColor,
        elevation: 2,
        shadowColor: Colors.black.withValues(alpha: 0.1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      textTheme: TextTheme(
        /// Display styles
        displayLarge: TextStyle(fontSize: 57.sp, fontWeight: FontWeight.w400, color: textPrimaryColor, fontFamily: AppConstants.fontFamily),
        displayMedium: TextStyle(fontSize: 45.sp, fontWeight: FontWeight.w400, color: textPrimaryColor, fontFamily: AppConstants.fontFamily),
        displaySmall: TextStyle(fontSize: 36.sp, fontWeight: FontWeight.w400, color: textPrimaryColor, fontFamily: AppConstants.fontFamily),

        /// Headline styles
        headlineLarge: TextStyle(fontSize: 32.sp, fontWeight: FontWeight.w400, color: textPrimaryColor, fontFamily: AppConstants.fontFamily),
        headlineMedium: TextStyle(fontSize: 28.sp, fontWeight: FontWeight.w400, color: textPrimaryColor, fontFamily: AppConstants.fontFamily),
        headlineSmall: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.w400, color: textPrimaryColor, fontFamily: AppConstants.fontFamily),

        /// Title styles
        titleLarge: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.w500, color: textPrimaryColor, fontFamily: AppConstants.fontFamily),
        titleMedium: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w500, color: textPrimaryColor, fontFamily: AppConstants.fontFamily),
        titleSmall: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500, color: textPrimaryColor, fontFamily: AppConstants.fontFamily),

        /// Body styles
        bodyLarge: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w400, color: textPrimaryColor, fontFamily: AppConstants.fontFamily),
        bodyMedium: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w400, color: textPrimaryColor, fontFamily: AppConstants.fontFamily),
        bodySmall: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w400, color: textPrimaryColor, fontFamily: AppConstants.fontFamily),

        /// Label styles
        labelLarge: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500, color: textPrimaryColor, fontFamily: AppConstants.fontFamily),
        labelMedium: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w500, color: textPrimaryColor, fontFamily: AppConstants.fontFamily),
        labelSmall: TextStyle(fontSize: 10.sp, fontWeight: FontWeight.w500, color: textPrimaryColor, fontFamily: AppConstants.fontFamily),
      ),

      datePickerTheme: DatePickerThemeData(
        backgroundColor: backgroundColor,
        dividerColor: greyDarkColor,
        headerBackgroundColor: backgroundColor,
        headerForegroundColor: whiteColor,

        ///month name and icon theme
        subHeaderForegroundColor: whiteColor,

        ///today theme
        todayForegroundColor: WidgetStatePropertyAll(primaryColor),
        todayBorder: BorderSide.none,

        ///week name theme
        weekdayStyle: TextStyle(color: greyDarkColor, fontFamily: AppConstants.fontFamily, fontSize: 14.w, fontWeight: FontWeight.w400),

      ),
    );
  }

  // static ThemeData? get lightTheme => null;
  static ThemeData get lightTheme {
  return ThemeData(
    brightness: Brightness.light,
    primarySwatch: Colors.blue,
    primaryColor: primaryColor,
    scaffoldBackgroundColor: whiteColor,
    fontFamily: AppConstants.fontFamily,
    iconTheme: const IconThemeData(color: blackColor),
    appBarTheme: const AppBarTheme(
      backgroundColor: whiteColor,
      elevation: 0,
      centerTitle: true,
      iconTheme: IconThemeData(color: blackColor),
      titleTextStyle: TextStyle(
        color: blackColor,
        fontSize: 18,
        fontWeight: FontWeight.w600,
        fontFamily: AppConstants.fontFamily,
      ),
    ),
    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryColor,
      brightness: Brightness.light,
      primary: primaryColor,
      onPrimary: blackColor,
      secondary: greyDarkColor,
      onSecondary: blackColor,
      error: errorColor,
      onError: whiteColor,
      surface: whiteColor,
      onSurface: blackColor,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: blackColor,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          fontFamily: AppConstants.fontFamily,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: primaryColor,
        side: const BorderSide(color: primaryColor),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          fontFamily: AppConstants.fontFamily,
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: offWhiteColor,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: borderColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: borderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: primaryColor, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    ),
    cardTheme: CardThemeData(
      color: whiteColor,
      elevation: 2,
      shadowColor: Colors.black.withValues(alpha: 0.1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    textTheme: TextTheme(
      displayLarge: TextStyle(fontSize: 57.sp, fontWeight: FontWeight.w400, color: blackColor, fontFamily: AppConstants.fontFamily),
      displayMedium: TextStyle(fontSize: 45.sp, fontWeight: FontWeight.w400, color: blackColor, fontFamily: AppConstants.fontFamily),
      displaySmall: TextStyle(fontSize: 36.sp, fontWeight: FontWeight.w400, color: blackColor, fontFamily: AppConstants.fontFamily),

      headlineLarge: TextStyle(fontSize: 32.sp, fontWeight: FontWeight.w400, color: blackColor, fontFamily: AppConstants.fontFamily),
      headlineMedium: TextStyle(fontSize: 28.sp, fontWeight: FontWeight.w400, color: blackColor, fontFamily: AppConstants.fontFamily),
      headlineSmall: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.w400, color: blackColor, fontFamily: AppConstants.fontFamily),

      titleLarge: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.w500, color: blackColor, fontFamily: AppConstants.fontFamily),
      titleMedium: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w500, color: blackColor, fontFamily: AppConstants.fontFamily),
      titleSmall: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500, color: blackColor, fontFamily: AppConstants.fontFamily),

      bodyLarge: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w400, color: blackColor, fontFamily: AppConstants.fontFamily),
      bodyMedium: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w400, color: blackColor, fontFamily: AppConstants.fontFamily),
      bodySmall: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w400, color: blackColor, fontFamily: AppConstants.fontFamily),

      labelLarge: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500, color: blackColor, fontFamily: AppConstants.fontFamily),
      labelMedium: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w500, color: blackColor, fontFamily: AppConstants.fontFamily),
      labelSmall: TextStyle(fontSize: 10.sp, fontWeight: FontWeight.w500, color: blackColor, fontFamily: AppConstants.fontFamily),
    ),
  );
}

}
