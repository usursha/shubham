import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import 'package:table_calendar/table_calendar.dart';

customDatePicker({required BuildContext context,required Function(DateTime pickedDate) onSubmit})
{
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  return showDialog<void>(
    context: context,
    builder: (BuildContext context) {
      return Dialog(

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        backgroundColor: Colors.white,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 8,vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SfDateRangePicker(
                // onSelectionChanged: _onSelectionChanged,
                todayHighlightColor: ColorWrapper.hitachiRed,
                selectionColor: ColorWrapper.hitachiRed,
                backgroundColor: Colors.white,
                monthCellStyle: DateRangePickerMonthCellStyle(
                    textStyle: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w500
                    )
                ),
                enablePastDates: false,

                headerStyle: DateRangePickerHeaderStyle(
                    textAlign: TextAlign.center,
                    backgroundColor: Colors.white,
                    textStyle: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: Colors.black
                    )
                ),
                allowViewNavigation: true,
                headerHeight: 70,
                onCancel: ()
                {
                  Navigator.pop(context);
                },
                onSubmit: (pickedDate)
                {;
                Navigator.pop(context);

                if (pickedDate != null)
                {
                  onSubmit(pickedDate as DateTime);
                }
                  // setState(() {
                  //   ref
                  //       .watch(updateTicketDownTimeController)
                  //       .selectedDate = pickedDate as DateTime;
                  //   DateFormat dateFormat =
                  //   DateFormat("dd/MM/yyyy");
                  //
                  //   String string =
                  //   dateFormat.format(pickedDate);
                  //
                  //   ref
                  //       .watch(updateTicketDownTimeController)
                  //       .eat = string;
                  // });
                },


                showActionButtons: true,
                showNavigationArrow: true,
                confirmText: "Okay",
                cancelText: "Cancel",
                selectionMode: DateRangePickerSelectionMode.single,
                initialSelectedRange: PickerDateRange(
                    DateTime.now().subtract(const Duration(days: 4)),
                    DateTime.now().add(const Duration(days: 3))),

              ),
            ],
          ),
        ),
      );

      // return Dialog(
      //
      //   shape: RoundedRectangleBorder(
      //     borderRadius: BorderRadius.all(Radius.circular(10)),
      //   ),
      //   backgroundColor: Colors.white,
      //   child: Padding(
      //     padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      //     child:Column(
      //       mainAxisSize: MainAxisSize.min,
      //       children: [
      //         TableCalendar(
      //           firstDay: DateTime.utc(2020, 1, 1),
      //           lastDay: DateTime.utc(2030, 12, 31),
      //           focusedDay: _focusedDay,
      //           onDaySelected: (selectedDay, focusedDay) {
      //             _selectedDay = selectedDay;
      //             _focusedDay = focusedDay; // update focused day
      //           },
      //           selectedDayPredicate: (day) {
      //             return isSameDay(_selectedDay, day);
      //           },
      //             calendarStyle:CalendarStyle(
      //               todayDecoration: BoxDecoration(
      //                 color: ColorWrapper.hitachiRed,
      //                 shape: BoxShape.circle,
      //               ),
      //               selectedDecoration: BoxDecoration(
      //                 color: ColorWrapper.hitachiRed,
      //                 shape: BoxShape.circle,
      //               ),
      //               defaultTextStyle: TextStyle(
      //                 color: Colors.black,
      //                 fontWeight: FontWeight.w500,
      //               ),
      //             ),
      //           headerStyle: HeaderStyle(
      //             formatButtonVisible: false,
      //             titleCentered: true,
      //             titleTextStyle: TextStyle(
      //               fontSize: 17,
      //               fontWeight: FontWeight.bold,
      //               color: Colors.black,
      //             ),
      //             leftChevronIcon: Icon(Icons.chevron_left, color: Colors.black),
      //             rightChevronIcon: Icon(Icons.chevron_right, color: Colors.black),
      //           ),
      //           availableGestures: AvailableGestures.all,
      //         ),
      //         SizedBox(height: 16),
      //         Row(
      //           mainAxisAlignment: MainAxisAlignment.end,
      //           children: [
      //             TextButton(
      //               onPressed: () {
      //                 Navigator.pop(context); // Cancel button
      //               },
      //               child: Text(
      //                 'Cancel',
      //                 style: TextStyle(color: Colors.black),
      //               ),
      //             ),
      //             TextButton(
      //               onPressed: () {
      //                 if (_selectedDay != null) {
      //                   onSubmit(_selectedDay!); // Pass selected date
      //                 }
      //                 Navigator.pop(context); // Close dialog
      //               },
      //               child: Text(
      //                 'Okay',
      //                 style: TextStyle(color: ColorWrapper.hitachiRed),
      //               ),
      //             ),
      //           ],
      //         )
      //       ],
      //     ),
      //   ),
      // );
    },
  );
}