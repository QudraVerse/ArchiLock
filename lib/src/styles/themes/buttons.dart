import 'package:flutter/material.dart';
import 'colors.dart';
import 'typography.dart';

class AppButtons {
  static final ButtonStyle primaryButton = ElevatedButton.styleFrom(
    backgroundColor: AppColors.dark,
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    textStyle: AppTypography.bodyText,
  );
  // Add more button styles as needed
}
