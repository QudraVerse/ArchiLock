import 'package:flutter/material.dart';
import '../styles/themes/colors.dart';

class TopSection extends StatelessWidget {
  final String title;
  final double iconSize;
  final VoidCallback? onTap; // Add this
  const TopSection({
    super.key,
    required this.title,
    this.iconSize = 48,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.10,
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: onTap, // Make the icon clickable
              child: Container(
                margin: const EdgeInsets.all(16.0),
                width: iconSize,
                height: iconSize,
                decoration: BoxDecoration(
                  color: AppColors.light,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.arrow_back,
                  color: AppColors.dark,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.light,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
