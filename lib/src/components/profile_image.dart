import 'package:flutter/material.dart';
import '../styles/themes/colors.dart';
import '../styles/mixins.dart';

class ProfileImageSection extends StatelessWidget {
  final VoidCallback onTap;
  final String label;

  const ProfileImageSection({
    super.key,
    required this.onTap,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 100,
            height: 100,
            decoration: AppMixins.boxDecorationWithShadow(),
            child: const Icon(Icons.camera_alt_outlined, size: 32.0),
          ),
          const SizedBox(height: 8),
          RichText(
            text: TextSpan(
              text: 'Ajouter ', // Default color text
              style: const TextStyle(
                color: AppColors.dark,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
              children: [
                TextSpan(
                  text: label, // Different color text
                  style: const TextStyle(
                    color: AppColors.accent,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
