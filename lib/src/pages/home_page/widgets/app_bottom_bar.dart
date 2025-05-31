import 'package:flutter/material.dart';
import 'package:archilock/src/styles/themes/colors.dart';

class AppBottomBar extends StatelessWidget {
  const AppBottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100, // Increased height to fully contain icons
      child: Stack(
        alignment: Alignment.bottomCenter,
        clipBehavior: Clip.none, // 👈 allows children to overflow outside the bounds
        children: [
          // Dark background bar
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 60,
              decoration: const BoxDecoration(
                color: AppColors.dark,
                borderRadius: BorderRadius.vertical(top: Radius.circular(60)),
              ),
            ),
          ),

          // Floating icons (outside bar)
          Positioned(
            top: 10, // Float above the bar (now visible!)
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center, // Center the whole row
              children: const [
                _IconButtonFrame(icon: Icons.home),
                SizedBox(width: 30),  // Small gap between icons
                _IconButtonFrame(icon: Icons.archive),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _IconButtonFrame extends StatelessWidget {
  final IconData icon;

  const _IconButtonFrame({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 55,
      height: 55,
      decoration: BoxDecoration(
        color: AppColors.accent, // 👈 Fully transparent background
        borderRadius: BorderRadius.circular(18),
      ),
      child: Icon(icon, color: Colors.white),
    );
  }
}
