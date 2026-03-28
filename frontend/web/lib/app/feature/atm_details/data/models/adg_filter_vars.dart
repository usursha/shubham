import 'package:flutter/material.dart';
import 'package:ops360/Common_Widgets/filter_widgets/models/filter_models.dart';
import 'package:ops360/commons/extensions/int_extension.dart';

/// ADG = ATM Details Gallery
class ADGFilterVars {
  String selectedDate;
  DateTime? selectedStartDate;
  DateTime? selectedEndDate;
  String selectedTicketType;
  List<String> selectedStatusList;

  ADGFilterVars({
    required this.selectedDate,
    required this.selectedStartDate,
    required this.selectedEndDate,
    required this.selectedTicketType,
    required this.selectedStatusList,
  });

  ADGFilterVars copyWith({
    final String? selectedDate,
    final DateTime? selectedStartDate,
    final DateTime? selectedEndDate,
    final String? selectedTicketType,
    final List<String>? selectedStatusList,
  }) =>
      ADGFilterVars(
        selectedDate: selectedDate ?? this.selectedDate,
        selectedStartDate: selectedStartDate ?? this.selectedStartDate,
        selectedEndDate: selectedEndDate ?? this.selectedEndDate,
        selectedTicketType: selectedTicketType ?? this.selectedTicketType,
        selectedStatusList: selectedStatusList ?? this.selectedStatusList,
      );

  bool get isDateRangeSelected => selectedDate == "Date Range";

  /// send empty if selected is [selectedDate] = "Date Range"
  String get isSelectedDateOrEmpty => isDateRangeSelected ? "" : selectedDate;

  int get appliedFilterCount {
    int count = 0;

    if (selectedTicketType.isNotEmpty && selectedTicketType != 'All') {
      count++;
    }
    if (selectedStatusList.isNotEmpty) {
      count++;
    }
    if (selectedDate.isNotEmpty || (selectedStartDate != null && selectedEndDate != null)) {
      count++;
    }
    return count;
  }

  void clear() {
    selectedStatusList.clear();
    selectedStartDate = null;
    selectedEndDate = null;
    selectedDate = '';
  }
}
