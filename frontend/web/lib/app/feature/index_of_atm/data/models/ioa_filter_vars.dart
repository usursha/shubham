import 'package:flutter/material.dart';
import 'package:ops360/Common_Widgets/filter_widgets/models/filter_models.dart';

/// IOA = Index Of ATM
class IOAFilterVars {
  int selectedSortId;
  List<String> selectedBanks;
  List<String> selectedGrade;
  List<String> selectedStatus;
  List<String> selectedUptimeStatus;

  IOAFilterVars({
    required this.selectedSortId,
    required this.selectedBanks,
    required this.selectedGrade,
    required this.selectedStatus,
    required this.selectedUptimeStatus,
  });

  // copyWith is essential for state management
  IOAFilterVars copyWith({
    int? selectedSortId,
    List<String>? selectedBanks,
    List<String>? selectedGrade,
    List<String>? selectedStatus,
    List<String>? selectedUptimeStatus,
  }) {
    return IOAFilterVars(
      selectedSortId: selectedSortId ?? this.selectedSortId,
      selectedBanks: selectedBanks ?? List.from(this.selectedBanks),
      selectedGrade: selectedGrade ?? List.from(this.selectedGrade),
      selectedStatus: selectedStatus ?? List.from(this.selectedStatus),
      selectedUptimeStatus: selectedUptimeStatus ?? List.from(this.selectedUptimeStatus),
    );
  }

  int get appliedFilterCount {
    int count = 0;
    if (selectedBanks.isNotEmpty) {
      count++;
    }
    if (selectedGrade.isNotEmpty) {
      count++;
    }
    if (selectedStatus.isNotEmpty) {
      count++;
    }
    if (selectedUptimeStatus.isNotEmpty) {
      count++;
    }
    return count;
  }

  void clear() {
    selectedBanks.clear();
    selectedGrade.clear();
    selectedStatus.clear();
    selectedUptimeStatus.clear();
    selectedSortId = 0;
  }
}
