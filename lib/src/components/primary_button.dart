import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:archilock/src/styles/themes/colors.dart';

class PrimaryButton extends StatelessWidget {
  final String text;
  final String? highlightedText;
  final VoidCallback onPressed;
  final TextStyle? textStyle; // Optional text style
  final double borderRadius; // Border radius for the button
  final bool isOutlined;
  final Color backgroundColor;
  final Color borderColor;
  final Color? highlightedColor;

  const PrimaryButton({
    super.key,
    required this.text,
    this.highlightedText,
    required this.onPressed,
    this.textStyle,
    this.borderRadius = 8.0,
    this.isOutlined = false,
    this.backgroundColor = AppColors.dark,
    this.borderColor = AppColors.dark,
    this.highlightedColor = AppColors.accent,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 64.h,
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          shadowColor: AppColors.black.withOpacity(0.2),
          elevation: isOutlined ? 0 : 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius.r),
            side: isOutlined
                ? BorderSide(color: borderColor, width: 4.w)
                : BorderSide.none,
          ),
        ),
        child: Center(
          child: RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: "$text ",
                  style: textStyle ??
                      TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w600,
                        color: isOutlined ? AppColors.dark : AppColors.white,
                      ),
                ),
                TextSpan(
                  text: highlightedText,
                  style: textStyle?.copyWith(color: highlightedColor) ??
                      TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w600,
                        color: highlightedColor,
                      ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
