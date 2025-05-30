import 'package:flutter/material.dart';
import '../styles/themes/colors.dart'; 


class Tag extends StatelessWidget {
  final String text;
  final Color color;

  const Tag({
    Key? key,
    required this.text,
    required this.color,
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
      child: Text(
        text,
        style: const TextStyle(
          color: AppColors.dark,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
