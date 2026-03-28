import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ops360/Common_Widgets/obscured_outlined_text_field.dart';

class OutlinedPasswordTextField extends StatelessWidget {
  final String label;
  final TextEditingController? controller;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final bool enabled;
  final String? error;
  final String? hint;

  final MaterialStateProperty<Color>? backgroundColor;
  final MaterialStateProperty<TextStyle>? labelStyle;
  final MaterialStateProperty<TextStyle>? textStyle;
  final MaterialStateProperty<TextStyle>? errorStyle;
  final MaterialStateProperty<TextStyle>? hintStyle;

  final InputBorder? enabledBorder;
  final InputBorder? errorBorder;
  final InputBorder? focusedBorder;
  final InputBorder? border;
  final InputBorder? disabledBorder;
  final List<TextInputFormatter>? textInputFormatterList;

  const OutlinedPasswordTextField(
      {super.key,
      required this.label,
      this.error,
      this.hint,
      this.controller,
      this.enabled = true,
      this.backgroundColor,
      this.labelStyle,
      this.textStyle,
      this.errorStyle,
      this.hintStyle,
      this.errorBorder,
      this.enabledBorder,
      this.focusedBorder,
      this.disabledBorder,
      this.border,
      this.textInputFormatterList,
      this.suffixIcon,
      this.prefixIcon});

  @override
  Widget build(BuildContext context) {
    return ObscuredOutlinedTextField(
      textInputFormatterList: textInputFormatterList,
      label: label,
      controller: controller,
      enabled: enabled,
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      textStyle: textStyle,
      labelStyle: labelStyle,
      backgroundColor: backgroundColor,
      errorStyle: errorStyle,
      hint: hint,
      hintStyle: hintStyle,
      focusedBorder: focusedBorder,
      errorBorder: errorBorder,
      enabledBorder: enabledBorder,
      disabledBorder: disabledBorder,
      border: border,
      error: error,
      obscureText: true,
    );
  }
}
