import 'package:flutter/material.dart';
import 'package:ops360/Common_Widgets/filter_widgets/models/filter_models.dart';

class FilterVars {
  final ValueNotifier<RangeValues> selectedRangeValues;
  final ValueNotifier<int> selectedSortId;
  final ValueNotifier<int> selectedFilterCount;
  final ValueNotifier<List<CheckboxData>>? selectedBankList;
  final ValueNotifier<List<CheckboxData>>? selectedGradeList;
  final ValueNotifier<List<CheckboxData>>? selectedStatusList;
  final ValueNotifier<List<CheckboxData>>? selectedUptimeStatusList;

  const FilterVars({
    required this.selectedRangeValues,
    required this.selectedSortId,
    required this.selectedFilterCount,
    this.selectedBankList,
    this.selectedGradeList,
    this.selectedStatusList,
    this.selectedUptimeStatusList,
  });

  FilterVars copyWith({
    final RangeValues? selectedRangeValues,
    final int? selectedSortId,
    final int? selectedFilterCount,
    final List<CheckboxData>? selectedBankList,
    final List<CheckboxData>? selectedGradeList,
    final List<CheckboxData>? selectedStatusList,
    final List<CheckboxData>? selectedUptimeStatusList,
  }) =>
      FilterVars(
        selectedRangeValues: ValueNotifier(selectedRangeValues ?? this.selectedRangeValues.value),
        selectedSortId: ValueNotifier(selectedSortId ?? this.selectedSortId.value),
        selectedFilterCount: ValueNotifier(selectedFilterCount ?? this.selectedFilterCount.value),
        selectedBankList: ValueNotifier(selectedBankList ?? this.selectedBankList?.value ?? []),
        selectedGradeList: ValueNotifier(selectedGradeList ?? this.selectedGradeList?.value ?? []),
        selectedStatusList: ValueNotifier(selectedStatusList ?? this.selectedStatusList?.value ?? []),
        selectedUptimeStatusList: ValueNotifier(selectedUptimeStatusList ?? this.selectedUptimeStatusList?.value ?? []),
      );
}
