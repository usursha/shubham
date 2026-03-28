import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:monitoring/widgets/normal_text_field.dart';

class OutlinedTextField extends StatelessWidget {
  final String? label;
  final TextEditingController? controller;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final bool enabled;
  final bool obscureText;
  final String? error;
  final String? hint;
  final int? maxlines;
  final List<TextInputFormatter>? textInputFormatterList;

  const OutlinedTextField(
      {super.key,
      this.label,
      this.error,
      this.hint,
      this.controller,
      this.enabled = true,
      this.obscureText = false,
      this.suffixIcon,
      this.prefixIcon,
      this.textInputFormatterList,
      this.maxlines});

  @override
  Widget build(BuildContext context) {
    TextStyle textStyle({
      double fontSize = 16,
      double letterSpacing = -0.4,
      Color color = Colors.black,
      FontWeight fontWeight = FontWeight.bold,
    }) =>
        TextStyle(
            fontSize: fontSize,
            letterSpacing: letterSpacing,
            color: color,
            fontWeight: fontWeight);

    return NormalTextField(
      label: label,
      textInputFormatter: textInputFormatterList,
      labelStyle: MaterialStateProperty.resolveWith((states) {
        return textStyle();
      }),
      hintStyle: MaterialStateProperty.resolveWith((states) {
        return textStyle(color: Colors.grey.withValues(alpha: 0.3));
      }),
      textStyle: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.disabled)) {
          return textStyle(color: Colors.black.withValues(alpha: 0.3));
        }
        return textStyle(color: Colors.black);
      }),
      errorStyle: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.disabled)) {
          return textStyle(color: Colors.red.withValues(alpha: 0.3));
        }
        return textStyle(color: Colors.red);
      }),
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      controller: controller,
      backgroundColor: MaterialStateProperty.all<Color>(Colors.transparent),
      obscureText: obscureText,
      error: error,
      enabled: enabled,
      hint: hint,
      maxlines: maxlines,
      border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(
              color: Colors.grey.shade300, style: BorderStyle.solid, width: 1)),
      disabledBorder: OutlineInputBorder(
          borderRadius: const BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(
              color: Colors.grey.shade300.withOpacity(0.3),
              style: BorderStyle.solid,
              width: 1)),
      enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(
              color: Colors.grey.shade300.withOpacity(0.3),
              style: BorderStyle.solid,
              width: 1)),
      errorBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(
              color: Colors.red, style: BorderStyle.solid, width: 1)),
      focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(
              color: Colors.grey.shade300, style: BorderStyle.solid, width: 1)),
    );
  }
}
