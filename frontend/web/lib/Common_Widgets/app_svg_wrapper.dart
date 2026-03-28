import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AppSvgWrapper extends StatelessWidget {
  final String assetName;
  final Color? color;
  final double height;
  final double width;
  final BoxFit fit;
  const AppSvgWrapper(
    this.assetName, {
    super.key,
    this.color,
    this.height = 24,
    this.width = 24,
    this.fit = BoxFit.contain,
  });

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      assetName,
      height: height,
      width: width,
      fit: fit,
      colorFilter: color != null ? ColorFilter.mode(color!, BlendMode.srcIn) : null,
    );
  }
}
