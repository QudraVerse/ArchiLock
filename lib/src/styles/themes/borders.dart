import 'package:flutter/material.dart';
import 'colors.dart';

class AppBorders {
  
  static const BorderRadius borderRadiusSmall =
      BorderRadius.all(Radius.circular(4.0));
  
  
  static const BorderRadius borderRadiusMedium =
      BorderRadius.all(Radius.circular(8.0));
  
  
  static const BorderRadius borderRadiusLarge =
      BorderRadius.all(Radius.circular(16.0));
  
  static Border primaryBorder =
      Border.all(color: AppColors.dark, width: 2.0);
  

  /// Dashed border to be added later
}
