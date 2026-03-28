import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';

class RawScrollbarWidget extends StatelessWidget {
  final Widget child;
  final ScrollController? controller;
  final ScrollbarOrientation? scrollbarOrientation;
  final Color thumbColor;
  final double radius;
  final double thickness;

  const RawScrollbarWidget({
    super.key,
    required this.child,
    required this.controller,
    this.scrollbarOrientation,
    this.thumbColor = ColorWrapper.onLayerPrimary,
    this.radius = 8,
    this.thickness = 4,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoScrollbar(
      controller: controller,
      // thumbColor: thumbColor,
      radius: Radius.circular(radius),
      thickness: thickness,
      // trackVisibility: true,
      thumbVisibility: true,
      // trackColor: ColorWrapper.backgroundColor,
      scrollbarOrientation: scrollbarOrientation,
      // crossAxisMargin: 50,
      child: child,
    );
  }
}
