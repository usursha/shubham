import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ops360/Common_Widgets/normal_button.dart';
import 'package:ops360/Utils/Constants/colors.dart';
import 'package:ops360/Utils/Constants/size.dart';

class LabelButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;

  const LabelButton({super.key, required this.text, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return NormalButton(
        onPressed: onPressed,
        elevation: MaterialStateProperty.all<double>(0.0),
        backgroundColor: MaterialStateProperty.all<Color>(Colors.transparent),
        foregroundColor: MaterialStateProperty.all<Color>(Colors.transparent),
        textStyle: MaterialStateProperty.resolveWith<TextStyle>((states) {
          if (states.contains(MaterialState.disabled)) {
            return GoogleFonts.lato(
                textStyle: TextStyle(
              fontWeight: AppSize.fw800,
              color: AppColor.redColor.withOpacity(0.3),
              fontSize: 15,
            ));
          }

          return GoogleFonts.lato(
              textStyle: const TextStyle(
            fontWeight: AppSize.fw800,
            color: AppColor.redColor,
            fontSize: 15,
          ));
        }),
        text: text);
  }
}
