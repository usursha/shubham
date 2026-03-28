import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';

class TableHeaderItem extends StatelessWidget {
  final String title;
  final double? height;
  final double width;
  const TableHeaderItem(
      {super.key, required this.title, this.height, required this.width});

  Widget getHeaderText(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w400,
        letterSpacing: -0.4,
        color: Color(0XFF2D2D2D),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? 60,
      width: width,
      decoration: const BoxDecoration(
          color: Color(0xFFD9D9D9),
          border: Border(bottom: BorderSide(color: Color(0xFFB3B3B3)))),
      padding:
          EdgeInsets.only(left: 16.px, right: 8.px, top: 8.px, bottom: 8.px),
      child: getHeaderText(title),
    );
  }
}
