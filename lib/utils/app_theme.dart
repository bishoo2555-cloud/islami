import 'package:flutter/material.dart';

import 'app_colors.dart';

class appTheme{
  static final ThemeData DarkTheme = ThemeData(
    primaryColor: AppColors.primaryColor,
    scaffoldBackgroundColor: AppColors.transparnts ,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
    selectedItemColor: AppColors.white ,
    unselectedItemColor: AppColors.black ,
    ),
      textTheme: TextTheme(
        headlineLarge: TextStyle(
          fontSize: 16 ,
          fontWeight: FontWeight.bold ,
          color: AppColors.white
        )
      ) ,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.black,
      iconTheme: IconThemeData(
        color: AppColors.primaryColor
      ),
    )
  );

}