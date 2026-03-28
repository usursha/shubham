import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ops360/Common_Widgets/normal_text_field.dart';
import 'package:ops360/Utils/Constants/colors.dart';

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
    return NormalTextField(
      label: label,
      textInputFormatter: textInputFormatterList,
      labelStyle: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.disabled)) {
          return GoogleFonts.lato(
              textStyle: TextStyle(
                  fontSize: 16,
                  letterSpacing: -0.4,
                  color: AppColor.blackColor,
                  fontWeight: FontWeight.bold));
        }
        return GoogleFonts.lato(
            textStyle: const TextStyle(
                fontSize: 16,
                letterSpacing: -0.4,
                color: AppColor.blackColor,
                fontWeight: FontWeight.bold));
      }),
      hintStyle: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.disabled)) {
          return GoogleFonts.lato(
              textStyle: TextStyle(
                  fontSize: 16,
                  letterSpacing: -0.4,
                  color: AppColor.greyLightColor.withOpacity(0.3)));
        }
        return GoogleFonts.lato(
            textStyle: const TextStyle(
                fontSize: 16,
                letterSpacing: -0.4,
                color: AppColor.greyLightColor));
      }),
      textStyle: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.disabled)) {
          return GoogleFonts.lato(
              textStyle: TextStyle(
                  fontSize: 16,
                  letterSpacing: -0.4,
                  color: AppColor.blackColor.withOpacity(0.3)));
        }
        return GoogleFonts.lato(
            textStyle: const TextStyle(
                fontSize: 16, letterSpacing: -0.4, color: AppColor.blackColor));
      }),
      errorStyle: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.disabled)) {
          return GoogleFonts.lato(
              textStyle: TextStyle(
                  fontSize: 0,
                  letterSpacing: -0.4,
                  color: AppColor.redDarkColor.withOpacity(0.3)));
        }
        return GoogleFonts.lato(
            textStyle: const TextStyle(
                fontSize: 0,
                letterSpacing: -0.4,
                color: AppColor.redDarkColor));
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
