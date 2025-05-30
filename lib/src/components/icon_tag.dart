import 'package:flutter/material.dart';
import '../styles/themes/colors.dart';

class IconTag extends StatelessWidget {
  final String text;
  final Color color;
  final IconData icon;

  const IconTag({
    Key? key,
    required this.text,
    required this.color,
    required this.icon,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20.0),
        border: Border.all(color: color, width: 1.0),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 16.0),
          const SizedBox(width: 8.0),
          Text(
            text,
            style: const TextStyle(
              color: AppColors.dark,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
