import 'package:flutter/material.dart';
import 'package:hoho_skin/core/constants/app_colors.dart';

abstract final class AppTheme {
  static ThemeData get light => ThemeData(
        colorScheme: ColorScheme.fromSeed(
            seedColor: AppColors.deep, primary: AppColors.deep, surface: AppColors.ivory),
        scaffoldBackgroundColor: AppColors.ivory,
        appBarTheme: const AppBarTheme(
            backgroundColor: AppColors.ivory, scrolledUnderElevation: 0, centerTitle: true),
        filledButtonTheme: FilledButtonThemeData(
            style: FilledButton.styleFrom(minimumSize: const Size(120, 50))),
      );
}
