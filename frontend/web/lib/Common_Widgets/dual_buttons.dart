import 'package:flutter/material.dart';
import 'package:ops360/Common_Widgets/flat_filled_button.dart';
import 'package:ops360/Common_Widgets/outlined_flat_button.dart';
import 'package:ops360/commons/extensions/string_extensions.dart';

class DualButtons extends StatelessWidget {
  final String? positiveButtonText;
  final String? negativeButtonText;
  final VoidCallback? onPressedPositiveButton;
  final VoidCallback? onPressedNegativeButton;

  DualButtons(
      {super.key,
      this.positiveButtonText,
      this.negativeButtonText,
      this.onPressedPositiveButton,
      this.onPressedNegativeButton})
      : assert(positiveButtonText.isNotNullAndWithChars ||
            negativeButtonText.isNotNullAndWithChars);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (negativeButtonText case var text? when text.isNotNullAndWithChars)
          OutlinedFlatButton(
            text: text,
            onPressed: onPressedNegativeButton,
          ),
        if ((positiveButtonText, negativeButtonText) case (var b1, var b2)
            when b1.isNotNullAndWithChars || b2.isNotNullAndWithChars)
          const SizedBox(width: 12),
        if (positiveButtonText case var text? when text.isNotNullAndWithChars)
          FlatFilledButton(
            text: text,
            onPressed: onPressedPositiveButton,
          )
      ],
    );
  }
}
