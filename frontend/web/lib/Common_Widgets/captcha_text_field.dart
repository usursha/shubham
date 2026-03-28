import 'package:flutter/material.dart';
import 'package:ops360/Common_Widgets/normal_text_field.dart';
import 'package:ops360/Utils/Constants/colors.dart';

class CaptchaTextField extends StatefulWidget {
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
  final MaterialStateProperty<Color>? buttonBackgroundColor;
  final MaterialStateProperty<Color>? buttonIconColor;

  final InputBorder? enabledBorder;
  final InputBorder? errorBorder;
  final InputBorder? focusedBorder;
  final InputBorder? border;
  final InputBorder? disabledBorder;

  const CaptchaTextField(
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
      this.border,
      this.enabledBorder,
      this.disabledBorder,
      this.errorBorder,
      this.focusedBorder,
      this.obscureText = false,
      this.suffixIcon,
      this.prefixIcon,
      this.buttonBackgroundColor,
      this.buttonIconColor});

  @override
  State<CaptchaTextField> createState() => _CaptchaTextFieldState();
}

class _CaptchaTextFieldState extends State<CaptchaTextField> {
  @override
  Widget build(BuildContext context) {
    TextStyle? lblTextStyle = widget.labelStyle
        ?.resolve(<MaterialState>{if (!widget.enabled) MaterialState.disabled});

    Color? btnBackgrndColor = widget.buttonBackgroundColor
        ?.resolve(<MaterialState>{if (!widget.enabled) MaterialState.disabled});

    Color? btnIconColor = widget.buttonIconColor
        ?.resolve(<MaterialState>{if (!widget.enabled) MaterialState.disabled});

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label case var lbl?)
          Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Text(lbl, style: lblTextStyle),
          ),
        Row(
          children: [
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  border: Border(
                      top: BorderSide(
                          color: AppColor.greyExtraLightColor, width: 1),
                      left: BorderSide(
                          color: AppColor.greyExtraLightColor, width: 1),
                      bottom: BorderSide(
                          color: AppColor.greyExtraLightColor, width: 1),
                      right: BorderSide(
                          color: AppColor.greyExtraLightColor, width: 1)),
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(8),
                      bottomLeft: Radius.circular(8),
                      topRight: Radius.circular(8),
                      bottomRight: Radius.circular(8)),
                ),
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(8),
                      bottomLeft: Radius.circular(8),
                      topRight: Radius.circular(8),
                      bottomRight: Radius.circular(8)),
                  child: Image.network(
                    '',
                    height: 48,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 48,
                        color: AppColor.greyExtraLightColor,
                      );
                    },
                  ),
                ),
              ),
            ),
            const SizedBox(width: 6),
            GestureDetector(
              onTap: () {},
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                    color: btnBackgrndColor,
                    borderRadius: const BorderRadius.only(
                      topRight: Radius.circular(8),
                      bottomRight: Radius.circular(8),
                      topLeft: Radius.circular(8),
                      bottomLeft: Radius.circular(8),
                    )),
                child: Icon(
                  Icons.sync,
                  size: 24,
                  color: btnIconColor,
                ),
              ),
            )
          ],
        ),
        const SizedBox(height: 8),
        NormalTextField(
          hintStyle: widget.hintStyle,
          hint: widget.hint,
          border: widget.border,
          disabledBorder: widget.disabledBorder,
          enabledBorder: widget.enabledBorder,
          errorBorder: widget.errorBorder,
          focusedBorder: widget.focusedBorder,
          enabled: widget.enabled,
          error: widget.error,
          obscureText: widget.obscureText,
          backgroundColor: widget.backgroundColor,
          controller: widget.controller,
          suffixIcon: widget.suffixIcon,
          prefixIcon: widget.prefixIcon,
          errorStyle: widget.errorStyle,
          textStyle: widget.textStyle,
        ),
      ],
    );
  }
}
