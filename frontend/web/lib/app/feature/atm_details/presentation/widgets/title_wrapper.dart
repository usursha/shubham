import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';

class AppTitleWrapper extends StatelessWidget {
  final String title;
  const AppTitleWrapper(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyleWrapper.textStyle600(fontSize: 16, color: ColorWrapper.onLayerPrimary),
    );
  }
}
