import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ops360/app/core/common/responsive_text_sizer.dart';

class CustomDropDownButton3 extends StatefulWidget {
  const CustomDropDownButton3({super.key});

  @override
  State<CustomDropDownButton3> createState() => _CustomDropDownButton3State();
}

class _CustomDropDownButton3State extends State<CustomDropDownButton3> {
  final List<String> items = [
    'Item1',
    'Item2',
    'Item3',
    'Item4',
    'Item5',
    'Item6',
    'Item7',
    'Item8',
  ];
  String? selectedValue;
  bool isMenuOpen = false;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: DropdownButtonHideUnderline(
          child: DropdownButton2<String>(
            customButton: Container(
              //margin: EdgeInsets.only(bottom: 16.0),
              decoration: BoxDecoration(
                color: ColorWrapper.whiteColor,
                borderRadius: BorderRadius.circular(12.0),
                border: Border.all(color: ColorWrapper.borderDefault,width: 1.0)
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  mainAxisSize: MainAxisSize.max,
                  children: [
                  Text(selectedValue ?? "Select Item",style: TextStyleWrapper.textStyle600(fontSize: context.responsiveFontSize(14),color: ColorWrapper.onLayerPrimary),),
                  //Icon(Icons.keyboard_arrow_down)
                  isMenuOpen ?  SvgPicture.asset("assets/images/down_arrow.svg") : SvgPicture.asset("assets/images/down_arrow1.svg")
                ],),
              ),
            ),
            focusNode: FocusNode(canRequestFocus: false, skipTraversal: true),
            isExpanded: true,
            onMenuStateChange: (bool isOpen) {
              setState(() {
                isMenuOpen = isOpen;
              });
            },
            hint: const Row(
              children: [
                Icon(
                  Icons.list,
                  size: 16,
                  color: Colors.yellow,
                ),
                SizedBox(
                  width: 4,
                ),
                Expanded(
                  child: Text(
                    'Select Item',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.yellow,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            items: items
                .map((String item) => DropdownMenuItem<String>(
              value: item,
              child: Text(
                item,
                style: TextStyleWrapper.textStyle400(fontSize: context.responsiveFontSize(14),color: ColorWrapper.onLayerPrimary),
                overflow: TextOverflow.ellipsis,
              ),
            ))
                .toList(),
            value: selectedValue,
            onChanged: (value) {
              setState(() {
                selectedValue = value;
              });
            },
            buttonStyleData: ButtonStyleData(
              height: 50,
              width: 300,
              elevation: 0,
              padding: const EdgeInsets.only(left: 14, right: 14),
              overlayColor: MaterialStateProperty.all<Color>(Colors.transparent),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: Colors.black,
                ),
                color: Colors.white,
              ),
            ),
            iconStyleData: const IconStyleData(
              icon: Icon(
                Icons.arrow_forward_ios_outlined,
              ),
              iconSize: 14,
              iconEnabledColor: Colors.yellow,
              iconDisabledColor: Colors.grey,
            ),
            dropdownStyleData: DropdownStyleData(
              maxHeight: 200,
              width: 284,
              offset: Offset(0, -8),


              // padding: EdgeInsets.only(top: 20),
              elevation: 10,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                border: Border.all(width: 0.1,color: ColorWrapper.blackColor),
                color: Colors.white,
              ),
              scrollbarTheme: ScrollbarThemeData(
                radius: const Radius.circular(40),

                crossAxisMargin:5,
                mainAxisMargin: 8,
                thickness: MaterialStateProperty.all(4),
                thumbVisibility: MaterialStateProperty.all(true),
              ),
            ),
            menuItemStyleData: MenuItemStyleData(
              height: 40,
              padding: const EdgeInsets.only(left: 14, right: 14)
            ),
          ),
        ),
      ),
    );
  }
}



class CommonDropdownButton<T> extends StatefulWidget {
  final List<T> items;
  final T? selectedValue;
  final ValueChanged<T?> onChanged;
  final String Function(T item)? itemLabelBuilder;
  final String? hintText;
  final Widget? prefixIcon;
  final Widget? customIcon;
  final bool isExpanded;
  final double? width;
  final double? height;
  final double borderRadius;
  final bool removeOverlay;
  final bool showIconToggle;
  final TextStyle? textStyle;
  final double? iconHeight;
  final double? iconWidth;
  final BoxDecoration? buttonDecoration;
  final BoxDecoration? dropdownDecoration;

  const CommonDropdownButton({
    super.key,
    required this.items,
    required this.selectedValue,
    required this.onChanged,
    this.itemLabelBuilder,
    this.hintText,
    this.prefixIcon,
    this.customIcon,
    this.isExpanded = true,
    this.width = 300,
    this.height = 50,
    this.borderRadius = 8,
    this.removeOverlay = true,
    this.showIconToggle = true,
    this.textStyle,
    this.buttonDecoration,
    this.dropdownDecoration,
    this.iconHeight = 11,
    this.iconWidth = 22
  });

  @override
  State<CommonDropdownButton<T>> createState() => _CommonDropdownButtonState<T>();
}


class _CommonDropdownButtonState<T> extends State<CommonDropdownButton<T>> {
  bool isMenuOpen = false;

  @override
  Widget build(BuildContext context) {
    debugPrint("assigned width ${widget.width}");
    return DropdownButtonHideUnderline(
      child: DropdownButton2<T>(
        isExpanded: widget.isExpanded,
        onMenuStateChange: (isOpen) {
          setState(() => isMenuOpen = isOpen);
        },
        customButton: Container(
          alignment: Alignment.center,
          decoration: widget.buttonDecoration ??
              BoxDecoration(
                color: ColorWrapper.whiteColor,
                borderRadius: BorderRadius.circular(widget.borderRadius),
                border: Border.all(color: ColorWrapper.borderDefault, width: 1.0),
              ),
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          width: widget.width,
          height: widget.height,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ConstrainedBox(
                constraints: BoxConstraints(maxWidth: widget.width!-(widget.width!*0.35)),
                child: Text(
                  widget.selectedValue != null
                      ? (widget.itemLabelBuilder?.call(widget.selectedValue as T) ?? widget.selectedValue.toString())
                      : (widget.hintText ?? "Select Item"),
                  overflow: TextOverflow.ellipsis,
                  style: widget.textStyle ??
                      TextStyleWrapper.textStyle600(
                        fontSize: 14,
                        color: ColorWrapper.onLayerPrimary,
                      ),
                ),
              ),
              widget.showIconToggle
                  ? (isMenuOpen
                  ? SvgPicture.asset("assets/images/down_arrow.svg",height: widget.iconHeight,width: widget.iconWidth)
                  : SvgPicture.asset("assets/images/down_arrow1.svg", height: widget.iconHeight, width: widget.iconWidth,))
                  : (widget.customIcon ?? const SizedBox.shrink()),
            ],
          ),
        ),
        items: widget.items
            .map(
              (item) => DropdownMenuItem<T>(
            value: item,
            child: Text(
              widget.itemLabelBuilder?.call(item) ?? item.toString(),
              style: TextStyleWrapper.textStyle400(
                fontSize: 14,
                color: ColorWrapper.onLayerPrimary,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        )
            .toList(),
        value: widget.selectedValue,
        onChanged: widget.onChanged,
        buttonStyleData: ButtonStyleData(
          height: widget.height,
          width: widget.width,
          elevation: 0,
          padding: const EdgeInsets.only(left: 14, right: 14),
          overlayColor: widget.removeOverlay ? WidgetStateProperty.all<Color>(Colors.transparent) : null,
        ),
        dropdownStyleData: DropdownStyleData(
          maxHeight: 200,
          width: widget.width,
          offset: const Offset(0, -8),
          scrollPadding: const EdgeInsets.only(right: 4,bottom: 6,top: 6),
         //elevation: 100,
          decoration: widget.dropdownDecoration ??
              BoxDecoration(
                color: Colors.white,
                // boxShadow: Bo,
                 borderRadius: BorderRadius.circular(widget.borderRadius),
                // boxShadow: const [BoxShadow(
                //   color: Colors.white,
                //   offset: Offset(0.0, 0.0),
                //   blurRadius: 8.0,
                //   spreadRadius: 8.0,
                // )]
                // border: Border.all(width: 0.1, color: ColorWrapper.blackColor),
              ),
          scrollbarTheme: ScrollbarThemeData(
            radius: const Radius.circular(40),
             mainAxisMargin: 2,
            // crossAxisMargin: 8,
            trackVisibility: WidgetStateProperty.all(true),
            trackColor: WidgetStateProperty.all(ColorWrapper.unSelectedTabColor),
            thumbColor: WidgetStateProperty.all(ColorWrapper.blackColor),
            thickness: WidgetStateProperty.all(4),
            thumbVisibility: WidgetStateProperty.all(true),
            trackBorderColor: WidgetStateProperty.all(Colors.transparent)
          ),
        ),
        menuItemStyleData: const MenuItemStyleData(
          height: 40,
          padding: EdgeInsets.symmetric(horizontal: 14),
        ),
      ),
    );
  }
}

