import 'package:another_flushbar/flushbar_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:monitoring/utils/app_flushbar.dart';

class TableChildItem extends StatelessWidget {
  final String value;
  final double? height;
  final double width;
  final Color? fontColor;
  final Widget? child;
  final void Function()? onTap;

  const TableChildItem(
      {super.key,
      required this.value,
      this.height,
      required this.width,
      this.fontColor,
      this.onTap,
      this.child});

  Widget getHeaderText(String title) {
    return Text(
      value.isEmpty ? "N/A" : value,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w400,
        letterSpacing: -0.4,
        color: fontColor ?? Color(0XFF2D2D2D),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? 70,
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Tooltip(
        message: "double tap to copy",
        // textAlign: TextAlign.right,
        preferBelow: false,
        // excludeFromSemantics: false,
        // verticalOffset: 10,
        child: GestureDetector(
            onTap: onTap,
            onDoubleTap: () {
              Clipboard.setData(ClipboardData(text: value));
              FlushbarHelper.createSuccess(
                message: 'Copied to clipboard',
              )..show(context);
            },
            child: child ?? getHeaderText(value)),
      ),
    );
  }
}
