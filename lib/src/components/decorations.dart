import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:archilock/src/styles/themes/colors.dart';

BoxDecoration decoration = BoxDecoration(
  color: AppColors.white,
  borderRadius: BorderRadius.only(
    topRight: Radius.circular(64.r),
    bottomRight: Radius.circular(32),
    bottomLeft: Radius.circular(32),
  ),
  boxShadow: [
    BoxShadow(
      color: Colors.black.withOpacity(0.2),
      offset: Offset(0, -4),
      blurRadius: 16,
    ),
  ],
);
