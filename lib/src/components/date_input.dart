import 'package:flutter/material.dart';
import '../styles/themes/colors.dart';

class DatePickerRow extends StatelessWidget {
  final String dayValue;
  final String monthValue;
  final String yearValue;
  final ValueChanged<String?> onDayChanged;
  final ValueChanged<String?> onMonthChanged;
  final ValueChanged<String?> onYearChanged;

  const DatePickerRow({
    Key? key,
    required this.dayValue,
    required this.monthValue,
    required this.yearValue,
    required this.onDayChanged,
    required this.onMonthChanged,
    required this.onYearChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: DropdownButtonFormField<String>(
            value: dayValue, // Passed value for day
            isExpanded: true, // Make the dropdown fill the available width
            items: List.generate(31, (index) {
              final day = (index + 1).toString().padLeft(2, '0');
              return DropdownMenuItem(
                value: day,
                child: Text(day),
              );
            }),
            onChanged: onDayChanged, // Handle day change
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
          ),
        ),
        const SizedBox(width: 8), // Space between dropdowns
        Expanded(
          child: DropdownButtonFormField<String>(
            value: monthValue, // Passed value for month
            isExpanded: true, // Make the dropdown fill the available width
            items: List.generate(12, (index) {
              final month = (index + 1).toString().padLeft(2, '0');
              return DropdownMenuItem(
                value: month,
                child: Text(month),
              );
            }),
            onChanged: onMonthChanged, // Handle month change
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
          ),
        ),
        const SizedBox(width: 8), // Space between dropdowns
        Expanded(
          child: DropdownButtonFormField<String>(
            value: yearValue, // Passed value for year
            isExpanded: true, // Make the dropdown fill the available width
            items: List.generate(100, (index) {
              final year = (DateTime.now().year - index).toString();
              return DropdownMenuItem(
                value: year,
                child: Text(year),
              );
            }),
            onChanged: onYearChanged, // Handle year change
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
          ),
        ),
      ],
    );
  }
}
