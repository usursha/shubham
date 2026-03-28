import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

class FilterButtonWidget extends StatelessWidget {
  const FilterButtonWidget({super.key, required this.filterCount, required this.onTap});
  final void Function()? onTap;
  final int filterCount;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 7.5, horizontal: 16),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            // Circular shape
            border: Border.all(
              color: ColorWrapper.brandControlBackgroundColor,
            ),
            color: ColorWrapper.whiteColor),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 8,
          children: [
            SvgPicture.asset("assets/images/filter_icon.svg"),
            Text(
              "Filter",
              style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.blackColor1),
            ),
            if (filterCount > 0)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 3),
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(2.0), color: ColorWrapper.primaryColor),
                child: Text(
                  "$filterCount",
                  style: TextStyleWrapper.textStyle400(fontSize: 11, color: ColorWrapper.onLayerInverse, height: 1),
                ),
              )
          ],
        ),
      ),
    );
  }
}
