import 'package:flutter/material.dart';
import 'package:archilock/src/styles/themes/colors.dart';
import 'themes/borders.dart';
import 'themes/shadows.dart';

class AppMixins {
  static BoxDecoration boxDecorationWithBorder({Color? color}) {
    return BoxDecoration(
      color: color ?? Colors.white,
      borderRadius: AppBorders.borderRadiusMedium,
      // boxShadow: const [AppShadows.primaryShadow],

      border: Border.all(
        color: AppColors.dark,
        width: 4.0,
      ),
    );
  }

  static BoxDecoration boxDecorationWithShadow({Color? color}) {
    return BoxDecoration(
      color: color ?? Colors.white,
      borderRadius: AppBorders.borderRadiusMedium,
      boxShadow: const [AppShadows.secondaryShadow],
      border: Border.all(
        color: AppColors.dark,
        width: 4.0,
      ),
    );
  }
  // Add more mixins as needed
}
