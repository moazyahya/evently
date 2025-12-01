import 'package:evently/common/theme/app_colors.dart';
import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.mainColor),
    scaffoldBackgroundColor: AppColors.lightBgColor,
    textTheme: _getThextTheme(AppColors.lightTextColor),
    hintColor: AppColors.greyColor,
    shadowColor: AppColors.greyColor,
    cardColor: AppColors.lightBgColor,
    hoverColor: AppColors.lightTextColor,
    focusColor: AppColors.mainColor,
    canvasColor: AppColors.lightBgColor,
    dividerColor: AppColors.mainColor,
    dividerTheme: DividerThemeData(color: AppColors.mainColor),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.lightBgColor,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: AppColors.mainColor,
        fontSize: 22,
        fontWeight: FontWeight.w400,
      ),
      iconTheme: IconThemeData(color: AppColors.mainColor),
    ),

    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.mainColor,
      showSelectedLabels: true,
      selectedLabelStyle: TextStyle(
        color: AppColors.lightBgColor,
        fontWeight: FontWeight.w700,
        fontSize: 12,
      ),
      elevation: 0,
      showUnselectedLabels: true,
      type: BottomNavigationBarType.fixed,

      unselectedItemColor: AppColors.lightBgColor,
      selectedItemColor: AppColors.lightBgColor,
    ),
  );
  static ThemeData darkTheme = ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.mainColor),
    scaffoldBackgroundColor: AppColors.darktBgColor,
    textTheme: _getThextTheme(AppColors.darkTextColor),
    hintColor: AppColors.darkTextColor,
    cardColor: AppColors.darktBgColor,
    shadowColor: AppColors.mainColor,
    hoverColor: AppColors.darkTextColor,
    focusColor: AppColors.lightBgColor,
    canvasColor: AppColors.mainColor,
    dividerColor: AppColors.mainColor,
    dividerTheme: DividerThemeData(color: AppColors.mainColor),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.darktBgColor,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: AppColors.mainColor,
        fontSize: 22,
        fontWeight: FontWeight.w400,
      ),
      iconTheme: IconThemeData(color: AppColors.mainColor),
    ),

    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.darktBgColor,
      showSelectedLabels: true,
      selectedLabelStyle: TextStyle(
        color: AppColors.darkTextColor,
        fontWeight: FontWeight.w700,
        fontSize: 12,
      ),
      elevation: 20,
      showUnselectedLabels: true,
      type: BottomNavigationBarType.fixed,

      unselectedItemColor: AppColors.lightBgColor,
      selectedItemColor: AppColors.lightBgColor,
    ),
  );
}

TextTheme _getThextTheme(Color textColor) {
  return TextTheme(
    labelSmall: TextStyle(
      color: textColor,
      fontSize: 10,
      fontWeight: FontWeight.w400,
    ),
    labelLarge: TextStyle(
      color: textColor,
      fontSize: 14,
      fontWeight: FontWeight.w400,
    ),
    bodySmall: TextStyle(
      color: textColor,
      fontSize: 12,
      fontWeight: FontWeight.w400,
    ),
    bodyLarge: TextStyle(
      color: textColor,
      fontSize: 16,
      fontWeight: FontWeight.w400,
    ),
    bodyMedium: TextStyle(
      color: textColor,
      fontSize: 14,
      fontWeight: FontWeight.w400,
    ),
    titleLarge: TextStyle(
      color: textColor,
      fontSize: 22,
      fontWeight: FontWeight.w400,
    ),
    titleMedium: TextStyle(
      color: textColor,
      fontSize: 16,
      fontWeight: FontWeight.w500,
    ),
    titleSmall: TextStyle(
      color: textColor,
      fontSize: 14,
      fontWeight: FontWeight.w500,
    ),
  );
}
