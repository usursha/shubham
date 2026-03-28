import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../Utils/Constants/colors.dart';
import '../../../../../Utils/Constants/size.dart';


class CommonText extends StatelessWidget {
  final String text;
  final Color? color;
  final TextAlign? textAlign;

  const CommonText({
    Key? key,
    required this.text,
    this.color,
    this.textAlign,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      style: GoogleFonts.lato(
        color: color ?? AppColor.whiteColor,
        letterSpacing: -0.4,
        fontWeight: AppSize.fw600,
        fontSize: 10.0,
      ),
    );
  }
}