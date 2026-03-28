import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';

class AutoAssignToggle extends StatelessWidget {
  final String headerText;
  final String footerText;
  final int currentIndex;
  final int selectedIndex;
  final VoidCallback onTap;

  const AutoAssignToggle({
    super.key,
    required this.headerText,
    required this.footerText,
    required this.currentIndex,
    required this.selectedIndex,
    required this.onTap,
  });

  bool get isActive => currentIndex == selectedIndex;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 84,
        width: 300,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(
            color: isActive ? ColorWrapper.layerSecondary : ColorWrapper.borderDefault,
            width: 1,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    headerText,
                    style: TextStyleWrapper.textStyle600(
                      fontSize: 16,
                      color: ColorWrapper.onLayerPrimary,
                    ),
                  ),
                  Container(
                    width: 16.25,
                    height: 16.25,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isActive ? ColorWrapper.layerSecondary : ColorWrapper.onLayerTertiary,
                        width: 1.2,
                      ),
                    ),
                    child: isActive
                        ? Center(
                      child: Container(
                        width: 8.125,
                        height: 8.125,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: ColorWrapper.layerSecondary,
                        ),
                      ),
                    )
                        : null,
                  ),
                ],
              ),
            ),
            Text(
              footerText,
              style: TextStyleWrapper.textStyle400(
                fontSize: 15,
                color: ColorWrapper.onLayerSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
