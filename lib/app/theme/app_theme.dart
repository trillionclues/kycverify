import 'package:flutter/material.dart';
import 'package:kycverify/app/theme/app_colors.dart';
import 'package:kycverify/app/theme/app_typography.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get dark => ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.accent,
      surface: AppColors.surface,
      error: AppColors.error,
    ),
    textTheme: AppTypography.textTheme,
    useMaterial3: true,
  );
}