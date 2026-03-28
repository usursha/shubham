import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../Utils/Constants/size.dart';

class TableChildItem extends StatelessWidget {
  final String value;
  final double? height;
  final double width;
  final Color? fontColor;
  final Widget? child;
  final void Function()? onTap;
  final TextAlign? textAlign;
  final Alignment? alignment;

  Widget getHeaderText(String title) {
    return Text(
      value.isEmpty ? "N/A" : value,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      textAlign: textAlign,
      style: GoogleFonts.lato(
        textStyle: TextStyle(
          fontSize: 15,
          fontWeight: AppSize.fw400,
          letterSpacing: -0.4,
          color: fontColor ?? Color(0XFF2D2D2D),
        ),
      ),
    );
  }

  const TableChildItem(
      {super.key,
      required this.value,
      this.height,
      required this.width,
      this.fontColor,
      this.onTap,
      this.child,
      this.textAlign,
      this.alignment});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? 70,
      width: width,
      alignment: alignment ?? Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Tooltip(
        message: "double tap to copy",
        textAlign: TextAlign.right,
        preferBelow: false,
        excludeFromSemantics: false,
        verticalOffset: 25,
        child: InkWell(
            onTap: onTap,
            onDoubleTap: () {
              Clipboard.setData(ClipboardData(text: value));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Copied to clipboard')),
              );
            },
            child: child ?? getHeaderText(value)),
      ),
    );
  }
}
