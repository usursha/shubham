import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';

class CustomNetworkImage extends StatelessWidget {
  final String name;
  final String imagePath;
  final double? height;
  final double? width;
  const CustomNetworkImage({super.key, required this.name, required this.imagePath, this.height, this.width});

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: CachedNetworkImage(
        imageUrl: imagePath,
        width: height ?? 32.0,
        height: width ?? 32.0,
        alignment: Alignment.center,
        fit: BoxFit.cover,
        placeholder: (context, url) => const CircularProgressIndicator(),
        errorWidget: (context, url, error) => Container(
            height: height ?? 32,
            width: width ?? 32,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: ColorWrapper.controlBGColor, borderRadius: BorderRadius.circular(50)),
            child: Text(
              name.substring(0, 1).toUpperCase(),
              style: TextStyleWrapper.textStyle600(fontSize: 16, color: ColorWrapper.onLayerPrimary),
            )),
      ),
    );
  }
}
