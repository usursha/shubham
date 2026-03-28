import 'package:custom_sliding_segmented_control/custom_sliding_segmented_control.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/enums/image_type_enum.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/image_type.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';

class WebSegmentControlWrapper1 extends StatelessWidget {
  final List<WebSegmentItem> children;
  final int index;
  final bool enableCount;
  final bool enableBadge;
  final bool disable;
  final bool enableCircle;
  final Color backgroundColor;
  final Function(int?) onChange;
  final bool Function(int?)? onTapSegment;
  final CustomSegmentedController<int>? controller;
  final TextStyle? countTextStyle;
  final TextStyle? titleTextStyle;
  final double? height;
  final EdgeInsets? padding;
  final BorderRadius? borderRadius;
  final double? lineHeight;
  final Color selectedTextColor;
  final Color unselectedTextColor;
  final Color? selectedThumbColor;
  final Color? borderColor;
  final EdgeInsets? imageMargin;
  final bool enableBorder;
  final double? containerWidth;
  const WebSegmentControlWrapper1({
    super.key,
    this.backgroundColor = const Color(0xFFF0F0F0),
    this.height,
    required this.children,
    required this.index,
    required this.onChange,
    this.enableBadge = false,
    this.disable = false,
    this.enableCount = false,
    this.enableCircle = false,
    this.countTextStyle,
    this.titleTextStyle,
    this.padding,
    this.borderRadius,
    this.lineHeight,
    this.onTapSegment,
    this.controller,
    this.selectedTextColor = ColorWrapper.whiteColor,
    this.unselectedTextColor = ColorWrapper.textColor,
    this.selectedThumbColor,
    this.borderColor,
    this.imageMargin,
    this.containerWidth,
    this.enableBorder = false,
  });

  @override
  Widget build(BuildContext context) {
    Map<int, Widget> items = {};
    for (var item in children) {
      items[children.indexOf(item)] = Stack(
        alignment: Alignment.centerLeft,
        children: [
          Container(
            padding: padding ?? const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            width: containerWidth,
            alignment: Alignment.center,
            height: height ?? 40,
            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (item.title.isNotEmpty)
                  Text(item.title,
                      style: titleTextStyle == null
                          ? TextStyleWrapper.textStyle400(
                          color: disable
                              ? ColorWrapper.layerLevel3
                              : index == children.indexOf(item)
                              ? selectedTextColor
                              : unselectedTextColor,
                          fontSize: 16,
                          height: 1)
                          : titleTextStyle?.copyWith(
                          color: disable
                              ? ColorWrapper.layerLevel3
                              : index == children.indexOf(item)
                              ? selectedTextColor
                              : unselectedTextColor,
                          height: lineHeight ?? 1.33,
                          fontWeight: index == children.indexOf(item) ? FontWeight.w600 : FontWeight.w400)),
                if (item.image.isNotEmpty)
                  Container(
                      margin: imageMargin ?? const EdgeInsets.only(left: 8),
                      child: CheckImageType.getType(image: item.image) == ImageType.svg
                          ? SvgPicture.asset(
                        item.image,
                        colorFilter: ColorFilter.mode(
                            disable
                                ? ColorWrapper.layerLevel3
                                : index == children.indexOf(item)
                                ? selectedTextColor
                                : unselectedTextColor,
                            BlendMode.srcIn),
                        width: 20,
                        height: 20,
                      )
                          : Image.asset(
                        item.image,
                        color: disable
                            ? ColorWrapper.layerLevel3
                            : index == children.indexOf(item)
                            ? selectedTextColor
                            : unselectedTextColor,
                        width: 20,
                        height: 20,
                      )),
                // TODO: count  to have dynamic color variables
                if (enableCount)
                  Container(
                      height: 16,
                      // width: 16,
                      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                      margin: const EdgeInsets.only(left: 8),
                      decoration: BoxDecoration(
                          color: disable
                              ? ColorWrapper.layerLevel3
                              : index == children.indexOf(item)
                              ? ColorWrapper.whiteColor
                              : ColorWrapper.controlColor,
                          borderRadius: const BorderRadius.all(Radius.circular(2))),
                      alignment: Alignment.center,
                      child: Text(item.count.toString(),
                          style: countTextStyle == null
                              ? TextStyleWrapper.textStyle400(
                              height: 0.9,
                              fontSize: 11,
                              color: disable
                                  ? ColorWrapper.backgroundColor
                                  : index == children.indexOf(item)
                                  ? ColorWrapper.controlTextColor
                                  : ColorWrapper.whiteColor)
                              : countTextStyle!.copyWith(
                              color: disable
                                  ? ColorWrapper.backgroundColor
                                  : index == children.indexOf(item)
                                  ? ColorWrapper.controlTextColor
                                  : ColorWrapper.whiteColor))),
                if (enableCircle)
                  Container(
                      height: 16,
                      margin: const EdgeInsets.only(left: 8),
                      alignment: Alignment.topRight,
                      child: Container(
                        width: 7,
                        height: 7,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: disable
                                ? ColorWrapper.layerLevel3
                                : index == children.indexOf(item)
                                ? ColorWrapper.whiteColor
                                : ColorWrapper.controlColor),
                      )),
              ],
            ),
          ),
        ],
      );
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: SizedBox(
        height: height ?? 40,
        child: CustomSlidingSegmentedControl<int>(
          customSegmentSettings: CustomSegmentSettings(),
          initialValue: index,
          dividerSettings: enableBorder
              ? DividerSettings(
              thickness: 1,
              indent: 0,
              endIndent: 1,
              decoration: BoxDecoration(color: borderColor ?? ColorWrapper.borderColor),
              isHideAutomatically: false)
              : const DividerSettings(),
          isShowDivider: enableBorder,
          height: height ?? 40,
          padding: 0,
          children: items,
          innerPadding: EdgeInsets.zero,
          decoration: BoxDecoration(
            color: backgroundColor,
            border: enableBorder ? Border.all(color: borderColor ?? ColorWrapper.borderColor, width: 1) : null,
            borderRadius: borderRadius ?? BorderRadius.circular(8),
          ),
          thumbDecoration: BoxDecoration(
            color: disable ? ColorWrapper.disableBackgroundColor : selectedThumbColor ?? ColorWrapper.controlColor,
            borderRadius: borderRadius ?? BorderRadius.circular(8),
          ),

          onTapSegment: onTapSegment,
          controller: controller,
          // duration: const Duration(milliseconds: 10),
          // curve: Curves.easeIn,
          onValueChanged: onChange,
        ),
      ),
    );
  }
}

class WebSegmentItem {
  String title;
  String image;
  int count;
  bool isBadge;

  WebSegmentItem({this.title = "", this.image = "", this.count = 0, this.isBadge = false});
}
