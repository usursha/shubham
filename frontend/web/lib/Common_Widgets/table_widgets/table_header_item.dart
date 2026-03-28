import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';

class TableHeaderItem extends StatelessWidget {
  final String title;
  final double? height;
  final double width;
  const TableHeaderItem({super.key, required this.title, this.height, required this.width});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? 60,
      width: width,
      decoration: const BoxDecoration(color: ColorWrapper.onLayerDisabled),
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      child: Text(
        title,
        style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
      ),
    );
  }
}
