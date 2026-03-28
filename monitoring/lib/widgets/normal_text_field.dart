import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';

class NormalTextField extends StatelessWidget {
  final String? label;
  final TextEditingController? controller;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final bool enabled;
  final bool obscureText;
  final String? error;
  final String? hint;

  final int? maxlines;

  final WidgetStateProperty<Color>? backgroundColor;
  final WidgetStateProperty<TextStyle>? labelStyle;
  final WidgetStateProperty<TextStyle>? textStyle;
  final WidgetStateProperty<TextStyle>? errorStyle;
  final WidgetStateProperty<TextStyle>? hintStyle;

  final InputBorder? enabledBorder;
  final InputBorder? errorBorder;
  final InputBorder? focusedBorder;
  final InputBorder? border;
  final InputBorder? disabledBorder;
  final List<TextInputFormatter>? textInputFormatter;

  const NormalTextField(
      {super.key,
      this.label,
      this.error,
      this.hint,
      this.maxlines,
      this.controller,
      this.enabled = true,
      this.backgroundColor,
      this.labelStyle,
      this.textStyle,
      this.errorStyle,
      this.hintStyle,
      this.border,
      this.enabledBorder,
      this.disabledBorder,
      this.errorBorder,
      this.focusedBorder,
      this.obscureText = false,
      this.suffixIcon,
      this.textInputFormatter,
      this.prefixIcon});

  @override
  Widget build(BuildContext context) {
    Color? backGrndColor = backgroundColor
        ?.resolve(<WidgetState>{if (!enabled) WidgetState.disabled});

    TextStyle? lblStyle =
        labelStyle?.resolve(<WidgetState>{if (!enabled) WidgetState.disabled});

    TextStyle? txtStyle =
        textStyle?.resolve(<WidgetState>{if (!enabled) WidgetState.disabled});

    TextStyle? errStyle =
        errorStyle?.resolve(<WidgetState>{if (!enabled) WidgetState.disabled});

    TextStyle? hntStyle =
        hintStyle?.resolve(<WidgetState>{if (!enabled) WidgetState.disabled});

    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label case var lbl?)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              lbl,
              style: lblStyle,
            ),
          ),
        TextField(
          cursorColor: CustomColors.blackColor,
          controller: controller,
          style: txtStyle,
          textAlign: TextAlign.start,
          enabled: enabled,
          autofillHints: [label ?? ""],
          key: ValueKey(label ?? ""),
          obscureText: obscureText,
          maxLines: maxlines,
          inputFormatters: label == "Token"
              ? [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(6),
                ]
              : textInputFormatter,
          decoration: InputDecoration(
              suffixIcon: suffixIcon,
              prefixIcon: prefixIcon,
              hintText: hint,
              hintStyle: hntStyle,
              isDense: true,
              contentPadding: const EdgeInsets.only(
                  left: 16, right: 16, top: 12, bottom: 12),
              filled: false,
              fillColor: backGrndColor,
              errorText: error,
              errorStyle: errStyle,
              border: border,
              disabledBorder: disabledBorder,
              focusedBorder: focusedBorder,
              enabledBorder: enabledBorder,
              errorBorder: errorBorder),
        ),
      ],
    );
  }
}
