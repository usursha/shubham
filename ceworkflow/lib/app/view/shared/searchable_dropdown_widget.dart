import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/values.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../Controllers/telemetry/telemetry_controller.dart';
import '../../models/telemetry/telemetry_model.dart';

class SearchableDropdownWidget extends StatelessWidget {
  final String? selectedValue;
  final String dropdownTitle;
  final List<String> items;
  final Function(String) onChange;
  final WidgetRef ref;
  const SearchableDropdownWidget({super.key, required this.onChange, required this.selectedValue, required this.dropdownTitle, required this.items, required this.ref});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: items.isEmpty ? null : ()
      {
        ref.read(telemetryServiceController).collectEvent(CollectEvents(
            screen: "Create Task Screen",
            action: "Taped on Searchable dropdown"
        ));
        List<String> filterItems = items;

        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (BuildContext context) {
            return StatefulBuilder(
              builder: (context, setState) {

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

                      Container(
                        height: CeValues.controlsHeight,
                        width: 90.w,
                        alignment: Alignment.centerLeft,
                        // padding: EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.0),
                            border: Border.all(color: CeColors.borderColor)),
                        child: TextField(
                          onChanged: (value)
                          {
                            setState(()
                            {
                              filterItems = items.where((item) => item.contains(value)).toList();
                            });

                          },
                          decoration: InputDecoration(
                              border: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.only(left: 15, right: 15, top: 8, bottom: 8),
                              hintText: 'Search here',
                              hintStyle: TextStyleWrapper.textStyle400(color: CeColors.hintTextColor,fontSize: 16.sp)
                          ),
                        ),
                      ),

                      const SizedBox(height: 8,),

                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: filterItems.map((item){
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
              }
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
