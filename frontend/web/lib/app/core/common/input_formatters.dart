import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class RangeFormatter extends TextInputFormatter {
  final RangeValues range;

  RangeFormatter({required this.range});
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    int newVal = int.tryParse(newValue.text) ?? 0;
    if (newVal >= range.start && newVal <= range.end) {
      return newValue;
    }
    return TextEditingValue(text: ' ');
  }
}

class NoLeadingSpaceFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.startsWith(' ')) {
      final String trimedText = newValue.text.trimLeft();

      return TextEditingValue(
        text: trimedText,
        selection: TextSelection(
          baseOffset: trimedText.length,
          extentOffset: trimedText.length,
        ),
      );
    }

    return newValue;
  }
}

class NoSpaceFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.contains(' ')) {
      final String trimedText = newValue.text.replaceAll(' ', '');

      return TextEditingValue(
        text: trimedText,
        selection: TextSelection(
          baseOffset: trimedText.length,
          extentOffset: trimedText.length,
        ),
      );
    }

    return newValue;
  }
}


class AlphabetSpaceInputFormatter extends TextInputFormatter {
  final RegExp _regExp = RegExp(r'^[a-zA-Z ]*$');

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    if (newValue.text.length < oldValue.text.length) {
      return newValue;
    }


    if (_regExp.hasMatch(newValue.text)) {
      return newValue;
    }

    return oldValue;
  }
}
