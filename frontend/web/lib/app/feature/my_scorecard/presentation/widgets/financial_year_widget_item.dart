import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/title_value_wrapper/title_value_wrapper.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ops360/commons/extensions/string_extensions.dart';
import 'package:ops360/commons/images/images.dart';

class FinancialYearWidgetItem extends StatelessWidget {
  final bool isSelected;
  final String year;
  final String totalReward;
  final GestureTapCallback? onTap;

  const FinancialYearWidgetItem(
      {super.key, required this.isSelected, required this.onTap, required this.year, required this.totalReward});

  Color get iconColor => isSelected ? ColorWrapper.onLayerInteractive : ColorWrapper.onLayerTertiary;
  Color? get titleColor => isSelected ? null : ColorWrapper.onLayerTertiary;
  Color? get valueColor => isSelected ? ColorWrapper.chartIndigo : ColorWrapper.onLayerTertiary;
  Color get borderColor => isSelected ? ColorWrapper.borderSecondary : ColorWrapper.borderColor;
  String get icon => isSelected ? Images.calendarFilledIcon : Images.calendarOutlineIcon;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 336, maxHeight: 68),
        decoration: BoxDecoration(
            border: Border.all(color: borderColor),
            borderRadius: BorderRadius.circular(8),
            color: ColorWrapper.whiteColor),
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: 12,
          children: [
            SvgPicture.asset(
              icon,
              colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  year,
                  style: TextStyleWrapper.textStyle600(color: titleColor, fontSize: 16),
                ),
                TitleValueWrapper(
                  title: "Total Reward : ",
                  value: totalReward.addRupeeSymbol,
                  titleColor: titleColor,
                  valueColor: valueColor,
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
