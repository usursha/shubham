import 'package:flutter/cupertino.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';

class CustomTableHeaderItem extends StatelessWidget {
  final String title;
  final double? height;
  const CustomTableHeaderItem(
      {super.key, required this.title, this.height});

  Widget getHeaderText(String title) {
    return Text(
      title,
      textAlign: TextAlign.left,
      style: TextStyleWrapper.textStyle600(fontSize: 15,color: ColorWrapper.onLayerPrimary,letterSpacing: -0.23),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.centerLeft,
      height: height ?? 36,
      decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: ColorWrapper.borderDefault,width: 0.8))),
      padding: const EdgeInsets.only(left: 12),
      child: getHeaderText(title),
    );
  }
}