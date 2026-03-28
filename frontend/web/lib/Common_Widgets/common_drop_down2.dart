import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/responsive/responsive_width.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/core/utils/values.dart';

class CustomDropdown2<T> extends StatelessWidget {
  final List<T> items;
  final T? selectedItem;
  final void Function(T?)? onChanged;
  final String Function(T) itemLabelBuilder;
  final double width;
  final String hintText;
  final Color? backGroundColor;
  CustomDropdown2(
      {super.key,
      required this.width,
      required this.items,
      this.hintText = "Please select item",
      this.backGroundColor = Colors.white,
      this.selectedItem,
      this.onChanged,
      required this.itemLabelBuilder});

  @override
  Widget build(BuildContext context) {
    return DropdownButtonHideUnderline(
      child: DropdownButton2<T>(
        isExpanded: true,
        hint: Text(
          hintText,
          style: TextStyleWrapper.controlHintTextStyle(),
          overflow: TextOverflow.ellipsis,
        ),
        items: items
            .map((T item) => DropdownMenuItem<T>(
                  value: item,
                  child: Tooltip(
                    textAlign: TextAlign.left,
                    preferBelow: false,
                    excludeFromSemantics: false,
                    message: itemLabelBuilder(item),
                    verticalOffset: 10,
                    child: Text(
                      itemLabelBuilder(item),
                      style: TextStyleWrapper.textStyle500(),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  // Text(
                  //   itemLabelBuilder(item),
                  //   style: TextStyleWrapper.textStyle500(),
                  //   overflow: TextOverflow.ellipsis,
                  // ),
                ))
            .toList(),
        value: selectedItem,
        onChanged: onChanged,
        buttonStyleData: ButtonStyleData(
          height: ValueWrapper.controlHeight,
          width: width,
          padding: EdgeInsets.symmetric(
              horizontal: widgetSize(desktop: 1.w, tablet: 1.5.w, mobile: 2.w)),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(ValueWrapper.controlRadius),
            border: Border.all(
              color: ColorWrapper.controlBorderColor,
            ),
            color: backGroundColor,
          ),
        ),
        iconStyleData: IconStyleData(
          icon: const Icon(
            Icons.keyboard_arrow_down,
          ),
          iconSize: widgetSize(desktop: 14.sp, tablet: 14.sp, mobile: 14.sp),
          iconEnabledColor: ColorWrapper.textLightColor,
          iconDisabledColor: Colors.grey,
        ),
        dropdownStyleData: DropdownStyleData(
          maxHeight: 200,
          width: width,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(ValueWrapper.controlRadius),
            color: ColorWrapper.controlBGColor,
          ),
          // offset: const Offset(-20, 0),
          scrollbarTheme: ScrollbarThemeData(
            radius: const Radius.circular(ValueWrapper.controlRadius),
            thickness:
                MaterialStateProperty.all<double>(ValueWrapper.controlRadius),
            thumbVisibility: MaterialStateProperty.all<bool>(true),
          ),
        ),
        menuItemStyleData: MenuItemStyleData(
          padding: EdgeInsets.symmetric(
              horizontal: widgetSize(desktop: 1.w, tablet: 1.5.w, mobile: 2.w)),
        ),
      ),
    );
  }
}
