import 'package:flutter/material.dart';
import 'themes/colors.dart';
import 'themes/typography.dart';
import 'themes/borders.dart';
import 'themes/shadows.dart';
import 'themes/spacing.dart';
import 'themes/buttons.dart';

import 'variables.dart';

final ThemeData appTheme = ThemeData(
  // Colors
  primaryColor: AppColors.dark,

  // Typography
  textTheme: TextTheme(
    headlineLarge: AppTypography.heading1,
    headlineMedium: AppTypography.heading2,
    headlineSmall: AppTypography.heading3,
    bodyLarge: AppTypography.bodyText,
    labelMedium: AppTypography.tinyBold,
    labelSmall: AppTypography.miniscule,
  ),

  // Button themes
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: AppButtons.primaryButton,
  ),

  // Input decoration theme
  inputDecorationTheme: const InputDecorationTheme(
    border: OutlineInputBorder(
      borderRadius: AppBorders.borderRadiusSmall,
      borderSide: BorderSide(color: AppColors.dark, width: 1.0),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: AppBorders.borderRadiusSmall,
      borderSide: BorderSide(color: AppColors.dark, width: 2.0),
    ),
    contentPadding: EdgeInsets.symmetric(
      horizontal: AppSpacing.medium,
      vertical: AppSpacing.small,
    ),
    labelStyle: AppTypography.bodyText,
  ),

  // App bar theme
  appBarTheme: const AppBarTheme(
    backgroundColor: AppColors.dark,
    elevation: AppVariables.elevation,
    titleTextStyle: AppTypography.heading2,
    iconTheme: IconThemeData(color: AppColors.light),
  ),

  // Card theme
  cardTheme: CardTheme(
    color: AppColors.light,
    elevation: AppVariables.elevation,
    shadowColor: AppShadows.primaryShadow.color,
    shape: const RoundedRectangleBorder(
      borderRadius: AppBorders.borderRadiusSmall,
    ),
    margin: const EdgeInsets.all(AppSpacing.medium),
  ),

  // Icon theme
  iconTheme: const IconThemeData(
    color: AppColors.dark,
    size: AppSpacing.large,
  ),

  // Floating action button theme
  floatingActionButtonTheme: const FloatingActionButtonThemeData(
    backgroundColor: AppColors.dark,
    foregroundColor: AppColors.light,
    elevation: AppVariables.elevation,
  ),

  // Divider theme
  dividerTheme: DividerThemeData(
    color: AppColors.gray.withOpacity(0.2),
    thickness: 1.0,
    space: AppSpacing.small,
  ),
);
