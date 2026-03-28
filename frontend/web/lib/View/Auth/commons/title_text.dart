import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ops360/Utils/Constants/size.dart';

class TitleText extends StatelessWidget {
  final String title;
  final String? subtitle;

  const TitleText({super.key, required this.title, this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: GoogleFonts.lato(
                textStyle: TextStyle(
              color: Color(0xff2d2d2d),
              fontSize: 17.px,
              fontWeight: AppSize.fw600,
              letterSpacing: -0.4,
            ))),
        if (subtitle case var val?)
          Padding(
            padding: const EdgeInsets.only(top: 2.0),
            child: Text(val,
                style: GoogleFonts.lato(
                    textStyle: TextStyle(
                  color: Color(0xff737373),
                  fontSize: 15.px,
                  fontWeight: AppSize.fw400,
                  letterSpacing: -0.4,
                ))),
          ),
      ],
    );
  }
}
