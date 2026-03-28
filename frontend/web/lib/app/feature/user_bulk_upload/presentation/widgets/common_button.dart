import 'package:flutter/cupertino.dart';
import 'package:flutter_framework/app/feature/button_wrapper/button_wrapper.dart';

class CommonButton extends StatelessWidget {
  final String text;
  final Color buttonColor;
  final VoidCallback onTap;
  const CommonButton(
      {super.key,
      required this.text,
      required this.buttonColor,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ButtonWrapper(text: text, buttonColor: buttonColor, onTap: onTap);
  }
}
