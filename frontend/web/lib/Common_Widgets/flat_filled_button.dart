import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ops360/Common_Widgets/normal_button.dart';
import 'package:ops360/Utils/Constants/colors.dart';
import 'package:ops360/Utils/Constants/size.dart';

class FlatFilledButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;

  const FlatFilledButton({super.key, required this.text, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return NormalButton(
        onPressed: onPressed,
        padding: MaterialStateProperty.all<EdgeInsets>(
            const EdgeInsets.fromLTRB(24, 16, 24, 16)),
        elevation: MaterialStateProperty.all<double>(0.0),
        shape: MaterialStateProperty.all<OutlinedBorder>(
            const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(8.0)))),
        backgroundColor: MaterialStateProperty.resolveWith<Color>((states) {
          if (states.contains(MaterialState.disabled)) {
            return AppColor.redColor.withOpacity(0.3);
          }
          return AppColor.redColor;
        }),
        foregroundColor: MaterialStateProperty.resolveWith<Color>((states) {
          if (states.contains(MaterialState.disabled)) {
            return Colors.white.withOpacity(0.3);
          }

          return Colors.white;
        }),
        textStyle: MaterialStateProperty.resolveWith<TextStyle>((states) {
          if (states.contains(MaterialState.disabled)) {
            return GoogleFonts.lato(
                textStyle: TextStyle(
              fontWeight: AppSize.fw800,
              color: Colors.white.withOpacity(0.3),
              fontSize: 16,
            ));
          }

          return GoogleFonts.lato(
              textStyle: const TextStyle(
            fontWeight: AppSize.fw800,
            color: Colors.white,
            fontSize: 16,
          ));
        }),
        text: text);
  }
}
