import 'package:flutter/material.dart';
import 'package:hoho_skin/core/constants/app_colors.dart';

abstract final class AppText {
  static const title = TextStyle(
      fontFamily: 'Georgia', fontFamilyFallback: ['serif'], fontSize: 20, color: AppColors.deep);
  static const display = TextStyle(
      fontFamily: 'Georgia', fontFamilyFallback: ['serif'], fontSize: 30, height: 1.2, color: AppColors.deep);
  static const logo = TextStyle(
      fontFamily: 'Georgia', fontFamilyFallback: ['serif'], fontSize: 20, letterSpacing: 5, color: AppColors.deep);
  static const body = TextStyle(fontSize: 14, height: 1.5, color: AppColors.olive);
  static const price = TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.deep);
}
