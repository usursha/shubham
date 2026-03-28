import 'package:ceworkflow/app/view_model/dashboard_controller/Assigned_Atm_Controllers/assigned_atm_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../view_model/dashboard_controller/home_screen_controller.dart';
class AtmCategoryFilter extends ConsumerStatefulWidget {
  const AtmCategoryFilter({super.key});

  @override
  ConsumerState<AtmCategoryFilter> createState() => _AtmCategoryFilterState();
}

class _AtmCategoryFilterState extends ConsumerState<AtmCategoryFilter> {
  List<String> _options = [
    'All',
    'Cash',
    'Communication',
    'Hardware Fault',
    'No Transaction',
    'Supervisory',
    // 'Site Visit'
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 8,vertical: 8),
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  height: 10,
                ),
                Text(
                  'Sort By',
                  style: TextStyleWrapper.textStyle600(
                    fontSize: 16,
                    color: Color(0XFF2D2D2D),
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Expanded(
                    child: Wrap(
                      children: List<Widget>.generate(
                       ref.read(assignedAtmController).ticketHistoryResponseModel!.data.tabData.length,
                            (int index) {
                          return Padding(
                            padding:
                            const EdgeInsets.only(right: 10, bottom: 10),
                            child: ChoiceChip(
                              checkmarkColor: ref.read(assignedAtmController).selectedSortBy == index
                                  ? Colors.white
                                  : Color(0XFF737373),
                              showCheckmark: false,
                              selectedColor: Color(0XFFB1000E),
                              label: Text(
                                ref.read(assignedAtmController).ticketHistoryResponseModel!.data.tabData[index].tabName,
                                style: TextStyleWrapper.textStyle400(
                                  fontSize: 16.px,
                                  color: ref.read(assignedAtmController).selectedSortBy ==index
                                    ?Colors.white:Color(0XFF737373),
                                ),
                              ),
                              selected: ref.read(assignedAtmController).selectedSortBy == index,
                              onSelected: (bool selected) {
                                setState(() {
                                  ref.read(assignedAtmController).selectedSortBy = (selected ? index : -1);
                                  ref.read(assignedAtmController).selectedTab = ref.read(assignedAtmController).ticketHistoryResponseModel!.data.tabData[index].tabName;
                                  ref.read(assignedAtmController).notifyListeners();
                                });
                              },
                            ),
                          );
                        },
                      ).toList(),
                    )),
              ],
            ),
          ),
        )
      ],
    );
  }
}
