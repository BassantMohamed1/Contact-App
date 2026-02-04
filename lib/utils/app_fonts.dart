import 'package:flutter/material.dart';
import 'package:contact/utils/app_colors.dart';

abstract class AppFonts {
  static TextStyle titleLarge({Color color = AppColors.gold}) => TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: color,
  );

  static TextStyle titleMedium({Color color = AppColors.gold}) => TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.bold,
      color: color,
  );

  static TextStyle bodySmall({Color color = AppColors.gold}) => TextStyle(
      fontSize: 10,
      fontWeight: FontWeight.normal,
      color: color,
  );
}