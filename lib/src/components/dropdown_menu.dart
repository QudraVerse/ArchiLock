import 'package:flutter/material.dart';
import './../styles/themes/colors.dart';

class MyDropdownMenu extends StatefulWidget {
  final String labelText;
  final List<String> options;
  final Color borderColor;
  final String? selectedValue;
  final ValueChanged<String?> onChanged;
  final String hintText;

  const MyDropdownMenu({
    super.key,
    required this.labelText,
    required this.options,
    required this.borderColor,
    this.selectedValue,
    required this.onChanged,
    required this.hintText,
  });

  @override
  _DropdownMenuState createState() => _DropdownMenuState();
}

class _DropdownMenuState extends State<MyDropdownMenu> {
  String? _selectedValue;

  @override
  void initState() {
    super.initState();
    _selectedValue = widget.selectedValue;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.labelText,
          style: const TextStyle(
              fontSize: 16, color: AppColors.dark, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 4),
        Container(
          height: 48.0,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: widget.borderColor,
              width: 2,
            ),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: _selectedValue,
              items: widget.options.map((String option) {
                return DropdownMenuItem<String>(
                  value: option,
                  child: Text(option),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  _selectedValue = newValue;
                  widget.onChanged(newValue);
                });
              },
              isExpanded: true,
              icon: const Icon(Icons.arrow_drop_down),
              iconSize: 24, // Adjust icon size if needed
              style: const TextStyle(color: AppColors.dark),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              alignment: Alignment.centerRight, // Center the arrow icon
              selectedItemBuilder: (BuildContext context) {
                return widget.options
                    .map<DropdownMenuItem<String>>((String option) {
                  return DropdownMenuItem<String>(
                    value: option,
                    child: Text(option),
                  );
                }).toList();
              },
            ),
          ),
        ),
      ],
    );
  }
}
