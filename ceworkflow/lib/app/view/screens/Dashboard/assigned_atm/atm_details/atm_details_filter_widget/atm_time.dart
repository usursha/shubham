import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';

import '../../../../../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../../../../models/telemetry/telemetry_model.dart';
import '../../../../../../view_model/dashboard_controller/Assigned_Atm_Controllers/assigned_atm_controller.dart';
class AtmTimeFilter extends ConsumerStatefulWidget {
  const AtmTimeFilter({super.key});

  @override
  ConsumerState<AtmTimeFilter> createState() => _AtmTimeFilterState();
}

class _AtmTimeFilterState extends ConsumerState<AtmTimeFilter> {

  final List<String> timeIntervals = [
    '1pm - 2pm ',
    '3pm - 4pm',
    '5pm - 6pm',
    '7pm - 8pm',
    '9am - 10am',
    '11am -12pm'
  ];

  String? _selectedTimeInterval;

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
                    'Time Range',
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
                        timeIntervals.length,
                          (int index){
                          return Padding(
                           padding: const EdgeInsets.only(right: 10, bottom: 10),
                            child: ChoiceChip(
                              checkmarkColor: ref.read(assignedAtmController).selectedSortBy == index
                                  ? Colors.white
                                  : Color(0XFF737373),
                              showCheckmark: false,
                              selectedColor: Color(0XFFB1000E),
                              label: Text(
                                timeIntervals[index],

                                style: TextStyleWrapper.textStyle400(
                                  fontSize: 16.px,
                                  color: ref.read(assignedAtmController).selectedSortBy ==index
                                      ?Colors.white:Color(0XFF737373),
                                ),
                              ),
                              selected: ref.read(assignedAtmController).selectedSortBy == index,
                              onSelected: (bool selected) {
                                setState(() {
                                  ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                      screen: "Filter List Screen Atm History",
                                      action: "Taped on time ${timeIntervals[index]} Under ATM Time"
                                  ));
                                  ref.read(assignedAtmController).selectedSortBy = (selected ? index : -1);
                                  ref.read(assignedAtmController).notifyListeners();
                                });
                              },
                            ),

                          );
                          }
                      ),
                    ),
                  )
                ],
              ),
            ),
          )
        ],
    );
  }
}
