import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:archilock/src/utils/app_const.dart';
import 'colors.dart';

class AppTypography {
  static TextStyle heading1 = TextStyle(
    fontFamily: AppConst.fontFamily,
    fontSize: 20.sp,
    fontWeight: FontWeight.bold,
    color: AppColors.dark,
  );

  static TextStyle bodyLarge = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w500,
    color: AppColors.dark,
  );

  static const TextStyle heading2 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    color: AppColors.dark,
  );

  static const TextStyle heading3 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.normal,
    color: AppColors.dark,
  );

  static const TextStyle bodyText = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.normal,
    color: AppColors.dark,
  );

  static TextStyle small = TextStyle(
    decoration: TextDecoration.underline,
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: AppColors.dark,
  );

  static TextStyle tinyBold = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.bold,
    color: AppColors.dark,
  );

  static const TextStyle miniscule = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.bold,
    color: AppColors.gray,
  );

  static TextStyle head1 = TextStyle(
    fontSize: 20.sp,
    fontWeight: FontWeight.w700,
    height: 33.89 / 24,
    color: AppColors.dark,
  );

  static TextStyle subtitle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w400,
    height: 21 / 18,
    color: AppColors.dark,
  );

  static TextStyle highlightedText = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    height: 33.89 / 24,
    color: AppColors.accent,
  );

  static TextStyle buttonText = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    height: 29.05 / 24,
    color: AppColors.light,
    letterSpacing: 0.5,
  );

  static TextStyle locationStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 17.05 / 14,
    color: AppColors.darkGray,
    letterSpacing: 0.5,
  );

  static TextStyle dateStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 17.05 / 14,
    color: AppColors.gray,
    letterSpacing: 0.5,
  );

  static TextStyle dateStyle2 = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w600,
    height: 12.05 / 10,
    color: AppColors.darkGray,
    letterSpacing: 0.5,
  );

  static TextStyle headTitle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.dark,
    letterSpacing: 0.5,
  );

  static TextStyle pricingNumberStyle = TextStyle(
    fontWeight: FontWeight.w700,
    fontSize: 50,
    color: AppColors.dark,
  );

  static TextStyle planTitle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.dark,
  );
}
