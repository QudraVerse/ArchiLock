import 'package:flutter/material.dart';
import 'package:archilock/src/styles/themes/Typography.dart';

class LabeledRadio extends StatelessWidget {
  final String label;
  final bool value;
  final ValueChanged<bool?> onChanged;

  const LabeledRadio({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Transform.scale(
          scale: 1.5,
          child: Radio<bool>(
            value: true,
            groupValue: value,
            onChanged: (bool? newValue) {
              onChanged(newValue);
            },
          ),
        ),
        const SizedBox(width: 16), // Space between radio button and label
        Text(
          label,
          style: AppTypography.heading3.copyWith(fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}
