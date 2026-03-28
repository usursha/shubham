import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';

class LanguageCard extends StatelessWidget {
  final String title;
  final String subTitle;
  final Color titleColor;
  final Color backgroundColor;
  final bool isSelected;
  const LanguageCard({super.key, required this.title, required this.subTitle, required this.backgroundColor, required this.isSelected, required this.titleColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 8,horizontal: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(4)),
        color: backgroundColor,
        border: Border.all(color: isSelected ? ColorWrapper.onLayerInteractive : backgroundColor)
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            maxLines: 1,
            style: TextStyleWrapper.textStyle600(fontSize: 17.sp,color: titleColor),
          ),
          const SizedBox(height: 4,),
          Text(
            subTitle,
            maxLines: 1,
            style: TextStyleWrapper.textStyle400(fontSize: 16.sp,color: ColorWrapper.onLayerTertiary),
          ),
        ],
      ),
    );
  }
}
