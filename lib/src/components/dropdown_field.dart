import 'package:flutter/material.dart';
import '../styles/themes/colors.dart';

class DropdownField extends StatelessWidget {
  final String value;
  final List<String> items;
  final ValueChanged<String?> onChanged;
  final Color borderColor; // Add this parameter

  const DropdownField({
    super.key,
    required this.value,
    required this.items,
    required this.onChanged,
    this.borderColor = Colors.grey, // Default border color
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: value,
      isExpanded: true,
      items: items.map((item) {
        return DropdownMenuItem(
          value: item,
          child: Text(item),
        );
      }).toList(),
      onChanged: onChanged,
      decoration: InputDecoration(
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            color: AppColors.dark, // Border color
            width: 2, // Border width
          ),
          borderRadius: BorderRadius.circular(8), // Border radius
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 8),
      ),
    );
  }
}
