import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:gap/gap.dart';

class AppTitleValueWrapper extends StatelessWidget {
  final String label;
  final String value;
  final int rowFlex;
  final double labelMaxWidth;
  final int valueFlex;
  final bool isExpanded;
  final bool isEnabled;
  const AppTitleValueWrapper(
    this.label,
    this.value, {
    super.key,
    this.rowFlex = 1,
    this.valueFlex = 3,
    this.labelMaxWidth = 167,
    this.isExpanded = true,
    this.isEnabled = true,
  });

  const AppTitleValueWrapper.half(
    this.label,
    this.value, {
    super.key,
    this.rowFlex = 1,
    this.valueFlex = 3,
    this.isEnabled = true,
  })  : labelMaxWidth = 120,
        isExpanded = true;

  const AppTitleValueWrapper.list(
    this.label,
    this.value, {
    super.key,
    this.rowFlex = 1,
    this.valueFlex = 0,
    this.isExpanded = true,
    this.isEnabled = true,
  }) : labelMaxWidth = 82;

  Widget get titleWidget => ConstrainedBox(
        constraints: BoxConstraints(minWidth: labelMaxWidth),
        child: Text(
          label,
          style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerTertiary),
        ),
      );
  Widget get valueWidget => Text.rich(
        TextSpan(children: [
          const WidgetSpan(
              child: SizedBox(
            width: 4,
          )),
          TextSpan(
            text: ':',
            style: TextStyleWrapper.textStyle400(fontSize: 14, color: ColorWrapper.onLayerTertiary),
          ),
          const WidgetSpan(
              child: SizedBox(
            width: 4,
          )),
          TextSpan(
            text: value,
            style: TextStyleWrapper.textStyle600(
                fontSize: 14, color: isEnabled ? ColorWrapper.onLayerPrimary : ColorWrapper.onLayerTertiary),
          ),
        ]),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      );

  @override
  Widget build(BuildContext context) {
    if (isExpanded == false) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          titleWidget,
          valueWidget,
        ],
      );
    }

    return Expanded(
      flex: rowFlex,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          titleWidget,
          Expanded(
            flex: valueFlex,
            child: valueWidget,
          ),
        ],
      ),
    );
  }
}
