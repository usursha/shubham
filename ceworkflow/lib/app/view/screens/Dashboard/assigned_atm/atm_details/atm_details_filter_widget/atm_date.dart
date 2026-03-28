import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../../../../models/telemetry/telemetry_model.dart';
import '../../../../../../view_model/dashboard_controller/Assigned_Atm_Controllers/assigned_atm_controller.dart';

class AtmDateFilter extends ConsumerStatefulWidget {
  const AtmDateFilter({super.key});

  @override
  ConsumerState<AtmDateFilter> createState() => _AtmDateFilterState();
}

class _AtmDateFilterState extends ConsumerState<AtmDateFilter> {
  final List<String> timeIntervals = [
    'Today',
    'Yesterday',
    'Calendar',
  ];

  void _showCalendar() {
    // Variable to hold the selected date range
    DateTime? startDate;
    DateTime? endDate;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          content: Container(
            height: 400,
            child: Column(
              children: [
                Expanded(
                  child: SfDateRangePicker(
                    onSelectionChanged: (DateRangePickerSelectionChangedArgs args) {
                      if (args.value is PickerDateRange) {
                        final selectedRange = args.value as PickerDateRange;
                        startDate = selectedRange.startDate;
                        endDate = selectedRange.endDate;
                      }
                    },
                    selectionMode: DateRangePickerSelectionMode.range,
                  ),
                ),
                // OK button to confirm selection
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () {
                        if (startDate != null) {
                          String formattedDate = DateFormat("dd MMM ''yy").format(startDate!);

                          ref.read(assignedAtmController).selectedDate = startDate!;
                          ref.read(assignedAtmController).applyTimeFilter(formattedDate);
                          ref.read(assignedAtmController).notifyListeners();


                        }
                        Navigator.pop(context); // Close the dialog
                      },
                      child: Text("OK"),
                    ),
                    SizedBox(width: 8),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context); // Close the dialog without any action
                      },
                      child: Text("Cancel"),
                    ),
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }
  void _applyDateFilter(int index) {
    DateTime today = DateTime.now();
    DateTime yesterday = today.subtract(Duration(days: 1));

    String formatDate;

    if (index == 0) { // Today
      formatDate = DateFormat("dd MMM ''yy, hh:mm a").format(today);
      ref.read(assignedAtmController).selectedDate = today;
    } else if (index == 1) { // Yesterday
      formatDate = DateFormat("dd MMM ''yy, hh:mm a").format(yesterday);
      ref.read(assignedAtmController).selectedDate = yesterday;
    }

   // ref.read(assignedAtmController).applyTimeFilter(formatDate);
    ref.read(assignedAtmController).notifyListeners();
  }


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
                  'Date Range',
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

                                  if (index == 2) { // Calendar option
                                    ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                        screen: "Filter List Screen Atm History",
                                        action: "Taped on Calender under date tab"
                                    ));
                                    _showCalendar(); // Show calendar
                                  } else {
                                    ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                        screen: "Filter List Screen Atm History",
                                        action: "Taped on ${timeIntervals[index]} under date tab"
                                    ));
                                    ref.read(assignedAtmController).selectedSortBy = (selected ? index : -1);
                                    ref.read(assignedAtmController).notifyListeners();
                                  }
                                  // ref.read(assignedAtmController).selectedSortBy = (selected ? index : -1);
                                  // ref.read(assignedAtmController).notifyListeners();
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
