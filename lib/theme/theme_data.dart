import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:health_example/theme/app_colors.dart';

ThemeData appTheme = ThemeData(
  scaffoldBackgroundColor: AppColors.background,
  colorScheme: ColorScheme.light(
    primary: AppColors.primary,
    secondary: AppColors.accent,
  ),
  floatingActionButtonTheme: FloatingActionButtonThemeData(
    sizeConstraints: BoxConstraints(
      minWidth: 56,
      minHeight: 56,
    ),
    backgroundColor: AppColors.floatingActionButton,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16.0),
    ),
  ),
  appBarTheme: AppBarTheme(
    backgroundColor: AppColors.background,
    elevation: 0,
    iconTheme: const IconThemeData(color: AppColors.textPrimary),
    shape: const Border(
      bottom: BorderSide(
        color: AppColors.borderColor,
        width: 0.5,
      ),
    ),
  ),
  textTheme: GoogleFonts.merriweatherTextTheme(),
  dividerColor: AppColors.divider,
);
