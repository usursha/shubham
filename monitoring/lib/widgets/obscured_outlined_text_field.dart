import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:monitoring/widgets/outlined_text_field.dart';

class ObscuredOutlinedTextField extends StatefulWidget {

  final String? label;
  final TextEditingController? controller;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final bool enabled;
  final bool obscureText;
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

  const ObscuredOutlinedTextField(
      {super.key,
        this.label,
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
        this.prefixIcon,
        this.textInputFormatterList,
        this.obscureText = true,
        this.suffixIcon});

  @override
  State<ObscuredOutlinedTextField> createState() =>
      _ObscuredOutlinedTextFieldState();
}

class _ObscuredOutlinedTextFieldState extends State<ObscuredOutlinedTextField> {
  bool isPasswordVisible = false;
  bool enabled = true;

  @override
  void initState() {
    super.initState();
    isPasswordVisible = !widget.obscureText;
    enabled = widget.enabled;
  }

  @override
  void didUpdateWidget(ObscuredOutlinedTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.obscureText != oldWidget.obscureText) {
      isPasswordVisible = !widget.obscureText;
    }

    if (widget.enabled != oldWidget.enabled) {
      enabled = widget.enabled;
    }
  }

  @override
  Widget build(BuildContext context) {
    return OutlinedTextField(
      label: widget.label,
      textInputFormatterList: widget.textInputFormatterList,
      hint: widget.hint,
      controller: widget.controller,
      enabled: widget.enabled,
      obscureText: !isPasswordVisible,
      error: widget.error,
      maxlines: 1,
      prefixIcon: widget.prefixIcon,
      suffixIcon: widget.suffixIcon ??
          GestureDetector(
            onTap: () {
              setState(() {
                isPasswordVisible = !isPasswordVisible;
              });
            },
            child: Padding(
                padding: const EdgeInsets.only(left: 16, right: 16),
                child: Icon(
                  isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                  color: enabled
                      ? const Color(0xff737373)
                      : const Color(0xff737373).withOpacity(0.3),
                )),
          ),
    );
  }
}
