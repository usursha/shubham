import 'package:flutter/material.dart';
import 'package:flutter_framework/app/feature/date_range_picker_wrapper/seperate_date_range_picker_wrapper.dart';
import 'package:flutter_framework/app/feature/radio_button_wrapper/radio_button_wrapper.dart';

import 'package:intl/intl.dart';

import '../../domain/entities/ticket_filter.dart';

class CreationDateWidget extends StatefulWidget {
  final String? creationDate;
  final String? creationDateFrom;
  final String? creationDateTo;
  final Function(String?, String?, String?) onSelection;
  final List<CreationDateOption> options;

  const CreationDateWidget({
    super.key,
    required this.creationDate,
    required this.creationDateFrom,
    required this.creationDateTo,
    required this.onSelection,
    required this.options,
  });

  @override
  State<CreationDateWidget> createState() => _CreationDateWidgetState();
}

class _CreationDateWidgetState extends State<CreationDateWidget> {
  String? _selectedOption;
  DateTime? _fromDate;
  DateTime? _toDate;

  @override
  void initState() {
    super.initState();
    _selectedOption = widget.creationDate;
    _fromDate = parseDateFromString(widget.creationDateFrom);
    _toDate = parseDateFromString(widget.creationDateTo);
  }

  void _handleSelection(String? value, DateTime? from, DateTime? to) {
    bool isValid = true;

    if (value == "Date Range" && from != null && to != null) {
      final fromParsed = from;
      final toParsed = to;
      if (!fromParsed.isBefore(toParsed)) {
        isValid = false;
      }
    }

    if (!isValid) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content:
              Text("Please select a valid range where 'From' is before 'To'."),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      _selectedOption = value;
      _fromDate = from;
      _toDate = to;
    });

    widget.onSelection(value, from == null ? null : formatDateToString(from),
        to == null ? null : formatDateToString(to));
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ...widget.options.map((item) {
            return RadioButtonWrapper(
              title: item.creationDateName,
              value: item.creationDateName,
              groupValue: _selectedOption,
              onTap: (_) => _handleSelection(item.creationDateName, null, null),
            );
          }).toList(),
          if (_selectedOption == "Date Range") ...[
            const SizedBox(height: 12),
            SeparateDateRangePickerWrapper(
              onChange: (start, end) {
                _handleSelection("Date Range", start, end);
              },
              minDate: DateTime(1900),
              maxDate: DateTime(2500),
              enablePastDate: true,
              initialStartDate: _fromDate,
              initialEndDate: _toDate,
              boxWidth: 200,
            ),
          ],
        ],
      ),
    );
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

  String formatDateToString(DateTime date) {
    final DateFormat formatter = DateFormat('yyyy-MM-dd');
    return formatter.format(date);
  }
}
