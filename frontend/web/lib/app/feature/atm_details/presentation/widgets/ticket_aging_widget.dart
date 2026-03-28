import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/date_range_picker_wrapper/seperate_date_range_picker_wrapper.dart';
import 'package:flutter_framework/app/feature/radio_button_wrapper/radio_button_wrapper.dart';
import 'package:flutter_framework/app/feature/segment_control_wrapper/web_segmented_control_wrapper.dart';
import 'package:flutter_framework/app/feature/time_range_picker_wrapper/seperate_time_range_picker_wrapper.dart';
import 'package:intl/intl.dart';

import '../../data/models/ticket_aging.dart';
import '../../domain/entities/ticket_filter.dart';

extension TimeOfDayExtension on TimeOfDay {
  String to24hours() {
    final hour = this.hour.toString().padLeft(2, '0');
    final minute = this.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }
}

class TicketAgingWidget extends StatefulWidget {
  final String? selectedHour;
  final String? selectedDay;
  final String? ticketAgingDayStart;
  final String? ticketAgingDayEnd;
  final String? ticketAgingHrFrom;
  final String? ticketAgingHrTo;
  final RangeUnit selectedRangeUnit;
  final Function(RangeUnit) onUnitSelection;
  final Function(String?, String?, String?) onDaySelection;
  final Function(String?, String?, String?) onHourSelection;
  final List<TicketAgingHourOption> ticketAgingHourOptions;
  final List<TicketAgingDayOption> ticketAgingDayOptions;

  const TicketAgingWidget({
    super.key,
    required this.selectedHour,
    required this.selectedDay,
    required this.ticketAgingDayStart,
    required this.ticketAgingDayEnd,
    required this.ticketAgingHrFrom,
    required this.ticketAgingHrTo,
    required this.selectedRangeUnit,
    required this.onUnitSelection,
    required this.onDaySelection,
    required this.onHourSelection,
    required this.ticketAgingDayOptions,
    required this.ticketAgingHourOptions,
  });

  @override
  State<TicketAgingWidget> createState() => _TicketAgingWidgetState();
}

class _TicketAgingWidgetState extends State<TicketAgingWidget> {
  late RangeUnit _currentUnit;
  String? _selectedSortId;
  // String? _rangeFrom;
  // String? _rangeTo;

  TimeOfDay? _rangeTimeFrom;
  TimeOfDay? _rangeTimeTo;

  DateTime? _rangeFrom;
  DateTime? _rangeTo;

  int selectedTab = 0;

  @override
  void initState() {
    super.initState();
    _currentUnit = widget.selectedRangeUnit;
    _selectedSortId = _currentUnit == RangeUnit.days
        ? widget.selectedDay
        : widget.selectedHour;
    _rangeFrom = parseDateFromString(widget.ticketAgingDayStart);
    _rangeTo = parseDateFromString(widget.ticketAgingDayEnd);
    _rangeTimeFrom = _stringToTimeOfDay(widget.ticketAgingHrFrom);
    _rangeTimeTo = _stringToTimeOfDay(widget.ticketAgingHrTo);
  }

  void _handleUnitChange(RangeUnit newUnit) {
    if (newUnit == _currentUnit) return;
    setState(() {
      _currentUnit = newUnit;
      _selectedSortId = null;
      _rangeFrom = null;
      _rangeTo = null;
      _rangeTimeFrom = null;
      _rangeTimeTo = null;
    });
    widget.onUnitSelection(newUnit);
  }

  void _handleSelection(
      String dayOptionSelection, DateTime? from, DateTime? to) {
    bool isValid = true;

    if (from != null && to != null) {
      final fromDate = from;
      final toDate = to;
      if (!fromDate.isBefore(toDate)) {
        isValid = false;
      }

      if (!isValid) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
                "Please select a valid range where 'From' is before 'To'."),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }
    }

    setState(() {
      _selectedSortId = dayOptionSelection;
      _rangeFrom = from;
      _rangeTo = to;
    });

    widget.onDaySelection(
        dayOptionSelection,
        from == null ? null : formatDateToString(from),
        to == null ? null : formatDateToString(to));
  }

  void _handleTimeRangeSelection(
      String? selectedTimeRange, TimeOfDay? from, TimeOfDay? to) {
    bool isValid = true;
    final fromTime = from;
    final toTime = to;
    if (fromTime == null ||
        toTime == null ||
        !_isTimeBefore(fromTime, toTime)) {
      isValid = false;
    }

    // if (!isValid) {
    //   ScaffoldMessenger.of(context).showSnackBar(
    //     const SnackBar(
    //       content:
    //           Text("Please select a valid range where 'From' is before 'To'."),
    //       backgroundColor: Colors.red,
    //     ),
    //   );
    //   return;
    // }
    setState(() {
      _selectedSortId = selectedTimeRange;
      _rangeTimeFrom = from;
      _rangeTimeTo = to;
    });

    widget.onHourSelection(
        selectedTimeRange, from?.to24hours(), to?.to24hours());
  }

  Widget _buildDayList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ...widget.ticketAgingDayOptions.map((item) {
          return RadioButtonWrapper(
            title: item.ticketAgingDaysName,
            value: item.ticketAgingDaysName,
            groupValue: _selectedSortId,
            onTap: (_) {
              print('SELECTED ITEM : ${item.ticketAgingDaysName}');
              _handleSelection(item.ticketAgingDaysName, null, null);
            },
          );
        }),
        if (_selectedSortId == "Time Range") ...[
          const SizedBox(height: 12),
          SeparateDateRangePickerWrapper(
            onChange: (start, end) {
              _handleSelection("Time Range", start, end);
            },
            minDate: DateTime(1900),
            maxDate: DateTime(2500),
            enablePastDate: true,
            initialStartDate: _rangeFrom,
            initialEndDate: _rangeTo,
            boxWidth: 200,
          ),
        ],
      ],
    );
  }

  Widget _buildHourList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ...widget.ticketAgingHourOptions.map((item) {
          return RadioButtonWrapper(
            title: item.ticketAgingHrName,
            value: item.ticketAgingHrName,
            groupValue: _selectedSortId,
            onTap: (_) =>
                _handleTimeRangeSelection(item.ticketAgingHrName, null, null),
          );
        }),
        if (_selectedSortId == "Time Range") ...[
          const SizedBox(height: 12),
          Theme(
            data: ThemeData(
              colorScheme: const ColorScheme(
                surface: ColorWrapper.whiteColor,
                onSurface: ColorWrapper.controlTextColor,
                brightness: Brightness.light,
                primary: ColorWrapper.primaryColor,
                onPrimary: ColorWrapper.whiteColor,
                secondary: ColorWrapper.onLayerSecondary,
                onSecondary: ColorWrapper.whiteColor,
                error: ColorWrapper.controlErrorColor,
                onError: ColorWrapper.controlErrorColor,
              ),
              useMaterial3: true,
            ),
            child: SeparateTimeRangePickerWrapper(
              boxWidth: 200,
              initialStartTime: _rangeTimeFrom,
              initialEndTime: _rangeTimeTo,
              onChange: (start, end) =>
                  _handleTimeRangeSelection('Time Range', start, end),
            ),
          ),
        ],
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveSizer(
        context: context,
        builder: (context, orientation, type) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      "Select Format",
                      style: TextStyleWrapper.textStyle400(fontSize: 16),
                    ),
                    const Spacer(),
                    WebSegmentControlWrapper(
                      index: selectedTab,
                      height: 35,
                      enableBorder: true,
                      borderColor: ColorWrapper.borderColor,
                      selectedThumbColor: Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      backgroundColor: ColorWrapper.onLayerInverse,
                      selectedTextColor: ColorWrapper.activeBackgroundColor,
                      onChange: (int? value) {
                        if (value == null) return;
                        setState(() {
                          selectedTab = value;
                        });
                        _handleUnitChange(
                            RangeUnit.values.elementAt(selectedTab));
                      },
                      children: [
                        WebSegmentItem(
                            count: 0,
                            isBadge: true,
                            title: "Hours",
                            image: "assets/images/clock_icon.svg"),
                        WebSegmentItem(
                            count: 0,
                            isBadge: true,
                            title: "Days",
                            image: "assets/images/calender_icon.svg"),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _currentUnit == RangeUnit.days
                    ? _buildDayList()
                    : _buildHourList(),
              ],
            ),
          );
        });
  }

  TimeOfDay? _stringToTimeOfDay(String? timeStr) {
    if (timeStr == null) return null;
    try {
      final parts = timeStr.split(RegExp(r'[:\s]'));
      if (parts.length < 2) return null;

      int hour = int.parse(parts[0]);
      int minute = int.parse(parts[1]);

      if (parts.length == 3) {
        final period = parts[2].toLowerCase();
        if (period == 'pm' && hour < 12) hour += 12;
        if (period == 'am' && hour == 12) hour = 0;
      }
      return TimeOfDay(hour: hour, minute: minute);
    } catch (_) {
      return null;
    }
  }

  DateTime? parseDateFromString(String? dateStr) {
    if (dateStr == null) return null;
    try {
      return DateTime.parse(dateStr);
    } catch (e) {
      print('Error parsing date string: $e');
      return null;
    }
  }

  String formatTime24Hour(String time24) {
    DateFormat inputFormat = DateFormat("HH:mm");
    DateTime time = inputFormat.parse(time24);

    DateFormat outputFormat = DateFormat("HH:mm");
    return outputFormat.format(time);
  }

  String formatDateToString(DateTime date) {
    final DateFormat formatter = DateFormat('yyyy-MM-dd');
    return formatter.format(date);
  }

  bool _isTimeBefore(TimeOfDay from, TimeOfDay to) {
    final fromMinutes = from.hour * 60 + from.minute;
    final toMinutes = to.hour * 60 + to.minute;
    return fromMinutes < toMinutes;
  }
}
