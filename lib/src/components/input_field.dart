import 'package:flutter/material.dart';
import './../styles/themes/colors.dart';

class InputField extends StatelessWidget {
  final String labelText;
  final bool obscureText;
  final Color borderColor;
  final bool isRequired; // New boolean property
  final TextEditingController? controller; // Add controller

  const InputField({
    super.key,
    required this.labelText,
    this.obscureText = false,
    required this.borderColor,
    this.isRequired = false, // Default to false
    this.controller, // Add this line
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              labelText,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.dark,
              ),
            ),
            const Spacer(),
            if (isRequired) // Conditionally show asterisk
              const Text(
                '*',
                style: TextStyle(
                  color: AppColors.accent,
                  fontSize: 16,
                ),
              ),
          ],
        ),
        const SizedBox(height: 4),
        TextField(
          controller: controller, // Use the controller here
          obscureText: obscureText,
          decoration: InputDecoration(
            enabledBorder: OutlineInputBorder(
              borderSide: const BorderSide(
                color: AppColors.dark,
                width: 2.0,
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: const BorderSide(
                color: AppColors.dark,
                width: 1.0,
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            hintText: '',
          ),
        ),
      ],
    );
  }
}
