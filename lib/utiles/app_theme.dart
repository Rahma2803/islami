import 'package:flutter/material.dart';
import 'package:islami/utiles/app_colors.dart';
import 'package:islami/utiles/app_styles.dart';

class AppTheme {
  static ThemeData darkTheme = ThemeData(
    scaffoldBackgroundColor: Colors.transparent,
    //canvasColor: AppColors.primaryColor,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      selectedItemColor: AppColors.whiteColor,
      unselectedItemColor: AppColors.blackColor,
      showSelectedLabels: true
    ),
    textTheme: TextTheme(
      headlineMedium: AppStyles.bold16white
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.blackColor,
      centerTitle: true,
      iconTheme: IconThemeData(
        color: AppColors.primaryColor
      )
    )
  );
}