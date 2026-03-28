import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ops360/Common_Widgets/error_text.dart';
import 'package:ops360/Utils/Constants/colors.dart';

class ErrorTextBar extends StatelessWidget {
  final String error;
  final IconData? icon;

  const ErrorTextBar({super.key, required this.error, this.icon});

  @override
  Widget build(BuildContext context) {
    return ErrorText(
      error: error,
      icon: icon,
      padding: MaterialStateProperty.all<EdgeInsets>(
          const EdgeInsets.fromLTRB(12, 8, 12, 8)),
      shape: MaterialStateProperty.all<Decoration>(BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(8)),
          color: AppColor.redColor.withOpacity(0.1))),
      textStyle: MaterialStateProperty.all<TextStyle>(GoogleFonts.lato(
          textStyle: const TextStyle(
              color: AppColor.redColor, fontSize: 14, letterSpacing: -0.4))),
      spacing: MaterialStateProperty.all<double>(6),
      iconColor: MaterialStateProperty.all<Color>(AppColor.redColor),
    );
  }
}
