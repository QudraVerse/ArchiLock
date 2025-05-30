import 'package:flutter/material.dart';
import 'package:archilock/src/styles/themes/colors.dart';
import 'package:archilock/src/styles/themes/Typography.dart';
import 'package:easy_localization/easy_localization.dart';
class FullScreenLoading extends StatelessWidget {
  final String paragraphText;

  const FullScreenLoading(
      {super.key, this.paragraphText = "Loading right now..."});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // White background
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: AppTypography.head1,
                children: [
                  TextSpan(text: 'ARCH'.tr(), style: AppTypography.heading1),
                  TextSpan(text: 'I'.tr(), style: AppTypography.highlightedText),
                  TextSpan(text: 'LOCK'.tr(), style: AppTypography.heading1),
                ],
              ),
            ),
            const SizedBox(height: 8.0), // Adjust spacing if needed
            Text(
              paragraphText,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16.0,
                color: AppColors.darkGray, // Text color for paragraph
              ),
            ),
            const SizedBox(height: 32.0), // Space between paragraph and spinner
            const CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}
