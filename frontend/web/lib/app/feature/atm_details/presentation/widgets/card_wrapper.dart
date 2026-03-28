import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';

class AppCardWrapper extends StatelessWidget {
  final List<Widget> children;
  final double spacing;
  const AppCardWrapper({
    super.key,
    required this.children,
    this.spacing = 8,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: ColorWrapper.onLayerInverse,
        borderRadius: BorderRadius.circular(8),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        spacing: spacing, // default spacing 8
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }
}
