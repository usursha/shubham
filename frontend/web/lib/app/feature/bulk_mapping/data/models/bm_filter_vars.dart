import 'package:flutter/material.dart';
import 'package:ops360/Common_Widgets/filter_widgets/models/filter_models.dart';

/// BM = Bulk Mapping
class BMFilterVars {
  List<String> selectedBanks;
  List<String> selectedCity;

  BMFilterVars({
    required this.selectedBanks,
    required this.selectedCity,
  });

  // copyWith is essential for state management
  BMFilterVars copyWith({
    List<String>? selectedBanks,
    List<String>? selectedCity,
  }) {
    return BMFilterVars(
      selectedBanks: selectedBanks ?? List.from(this.selectedBanks),
      selectedCity: selectedCity ?? List.from(this.selectedCity),
    );
  }

  int get appliedFilterCount {
    int count = 0;
    if (selectedBanks.isNotEmpty) {
      count++;
    }
    if (selectedCity.isNotEmpty) {
      count++;
    }
    return count;
  }

  void clear() {
    selectedBanks.clear();
    selectedCity.clear();
  }
}
