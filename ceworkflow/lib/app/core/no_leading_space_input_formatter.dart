
import 'package:flutter/services.dart';

class NoLeadingSpaceInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue,
      TextEditingValue newValue,
      ) {
    // Block input if it starts with a space
    if (newValue.text.startsWith(' ')) {
      return oldValue;
    }
    return newValue;
  }
}
