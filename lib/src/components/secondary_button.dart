import 'package:flutter/material.dart';
import 'package:archilock/src/styles/themes/colors.dart';

class SecondaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final TextStyle? textStyle; // Optional text style
  final double borderRadius; // Border radius for the button

  const SecondaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.textStyle,
    this.borderRadius = 8.0, // Default border radius
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 64,
      width: double.infinity,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(borderRadius),
          border: Border.all(
            color: AppColors.dark,
            width: 3.0,
          ),
        ),
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.light,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius),
            ),
            side: BorderSide.none, // Remove default border if any
          ),
          child: Text(
            text,
            style: textStyle ??
                const TextStyle(
                    color: AppColors.dark,
                    fontSize: 18), // Default text style if not provided
          ),
        ),
      ),
    );
  }
}
