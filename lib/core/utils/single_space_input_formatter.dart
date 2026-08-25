import 'package:flutter/services.dart';

class SingleSpaceInputFormatter extends TextInputFormatter {
  const SingleSpaceInputFormatter();

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.startsWith(' ')) {
      return oldValue;
    }
    if (newValue.text.contains('  ')) {
      return oldValue;
    }
    return newValue;
  }
}
