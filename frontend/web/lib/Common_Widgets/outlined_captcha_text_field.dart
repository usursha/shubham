import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ops360/Common_Widgets/captcha_text_field.dart';
import 'package:ops360/Utils/Constants/colors.dart';

class OutlinedCaptchaTextField extends StatelessWidget {
  final String? label;
  final TextEditingController? controller;
  final bool enabled;
  final String? error;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final bool obscureText;
  final String? hint;

  const OutlinedCaptchaTextField(
      {super.key,
      this.controller,
      this.error,
      this.enabled = true,
      this.label,
      this.prefixIcon,
      this.suffixIcon,
      this.obscureText = false,
      this.hint});

  @override
  Widget build(BuildContext context) {
    return CaptchaTextField(
      label: label,
      labelStyle: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.disabled)) {
          return GoogleFonts.lato(
              textStyle: TextStyle(
                  fontSize: 16, color: AppColor.blackColor.withOpacity(0.3)));
        }
        return GoogleFonts.lato(
            textStyle:
                const TextStyle(fontSize: 16, color: AppColor.blackColor));
      }),
      hintStyle: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.disabled)) {
          return GoogleFonts.lato(
              textStyle: TextStyle(
                  fontSize: 16,
                  color: AppColor.greyLightColor.withOpacity(0.3)));
        }
        return GoogleFonts.lato(
            textStyle:
                const TextStyle(fontSize: 16, color: AppColor.greyLightColor));
      }),
      textStyle: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.disabled)) {
          return GoogleFonts.lato(
              textStyle: TextStyle(
                  fontSize: 16, color: AppColor.blackColor.withOpacity(0.3)));
        }
        return GoogleFonts.lato(
            textStyle:
                const TextStyle(fontSize: 16, color: AppColor.blackColor));
      }),
      errorStyle: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.disabled)) {
          return GoogleFonts.lato(
              textStyle: TextStyle(
                  fontSize: 0, color: AppColor.redDarkColor.withOpacity(0.3)));
        }
        return GoogleFonts.lato(
            textStyle:
                const TextStyle(fontSize: 0, color: AppColor.redDarkColor));
      }),
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      controller: controller,
      backgroundColor: MaterialStateProperty.all<Color>(Colors.transparent),
      buttonBackgroundColor: MaterialStateProperty.resolveWith<Color>((states) {
        if (states.contains(MaterialState.disabled)) {
          return AppColor.greyExtraLightColor.withOpacity(0.3);
        }
        return AppColor.greyExtraLightColor;
      }),
      buttonIconColor: MaterialStateProperty.resolveWith<Color>((states) {
        if (states.contains(MaterialState.disabled)) {
          return AppColor.blackColor.withOpacity(0.3);
        }
        return AppColor.blackColor;
      }),
      obscureText: obscureText,
      error: error,
      enabled: enabled,
      hint: hint,
      border: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(
              color: AppColor.greyExtraLightColor,
              style: BorderStyle.solid,
              width: 1)),
      disabledBorder: OutlineInputBorder(
          borderRadius: const BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(
              color: AppColor.greyExtraLightColor.withOpacity(0.3),
              style: BorderStyle.solid,
              width: 1)),
      enabledBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(
              color: AppColor.greyExtraLightColor,
              style: BorderStyle.solid,
              width: 1)),
      errorBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(
              color: AppColor.redDarkColor,
              style: BorderStyle.solid,
              width: 1)),
      focusedBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(
              color: AppColor.greyExtraLightColor,
              style: BorderStyle.solid,
              width: 1)),
    );
  }
}
