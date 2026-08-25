import 'package:flutter/material.dart';

class YearPickerDialog {
  static Future<String?> show(BuildContext context, String currentText) async {
    final currentYear = DateTime.now().year;
    final parsedYear = int.tryParse(currentText.trim()) ?? (currentYear - 2);
    final initialDate = DateTime(parsedYear.clamp(1950, currentYear));

    final picked = await showDialog<DateTime>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Select Passing Year', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        content: SizedBox(
          width: 300,
          height: 280,
          child: YearPicker(
            firstDate: DateTime(1950),
            lastDate: DateTime(currentYear),
            selectedDate: initialDate,
            onChanged: (DateTime dt) => Navigator.pop(ctx, dt),
          ),
        ),
      ),
    );

    return picked?.year.toString();
  }
}
