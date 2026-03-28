import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';

class DataTableColumnItem extends StatelessWidget {
  final String value;
  final int maxLines;
  const DataTableColumnItem(
    this.value, {
    super.key,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      value,
      maxLines: maxLines,
      style: TextStyleWrapper.textStyle600(
          fontSize: 15, color: ColorWrapper.onLayerPrimary),
    );
  }
}
