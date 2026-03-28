import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/values.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DropdownWidget extends StatelessWidget {
  final String? selectedValue;
  final String dropdownTitle;
  final List<String> items;
  final Function(String) onChange;
  const DropdownWidget({super.key, required this.onChange, required this.selectedValue, required this.dropdownTitle, required this.items});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: items.isEmpty ? null : ()
      {
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (BuildContext context) {
            return Container(
              height: 90.h,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: CeColors.whiteColor,
                borderRadius: BorderRadius.only(topRight: Radius.circular(16),topLeft: Radius.circular(16))
              ),
              child: Column(
                children: [

                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16,vertical: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            dropdownTitle,
                            maxLines: 2,
                            style: TextStyleWrapper.textStyle400(color: CeColors.dropdownItemColor,fontSize: 17),
                          ),
                        ),

                        InkWell(
                          onTap: ()
                            {
                              Navigator.pop(context);
                            },
                            child: SvgPicture.asset("assets/images/close_icon.svg"))
                      ],
                    ),
                  ),

                  const SizedBox(height: 8,),

                  Divider(color: CeColors.borderColor,height: 1,),

                  const SizedBox(height: 8,),

                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: items.map((item){
                          return InkWell(
                            onTap: ()
                            {
                              Navigator.pop(context);
                              onChange(item);
                            },
                            child: Container(
                              width: 100.w - 32,
                              decoration: BoxDecoration(
                                color: selectedValue == item ? CeColors.selectedDropdownBgColor : CeColors.whiteColor,
                              ),
                              padding: EdgeInsets.symmetric(horizontal: 16,vertical: 8),
                              child: Text(
                                item,
                                maxLines: 10,
                                style: TextStyleWrapper.textStyle400(color: selectedValue == item ? CeColors.tabSelectedColor : CeColors.dropdownItemColor,fontSize: 16),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
      child: Container(
        height: CeValues.controlsHeight,
        width: 90.w,
        alignment: Alignment.centerLeft,
        padding: EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.0),
            border: Border.all(color: CeColors.borderColor)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                selectedValue ?? dropdownTitle,
                style: TextStyleWrapper.textStyle400(
                    color: selectedValue == null ? CeColors.hintTextColor : CeColors.valueColor,
                    fontSize: 16
                ),
              ),
            ),

            SvgPicture.asset("assets/images/caret_down.svg")
          ],
        ),
      ),
    );
  }
}
