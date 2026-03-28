/// IOA = Index Of ATM
class SelectedFilterModel {
  int selectedLeaveDateRange;
  List<String> selectedCity;
  List<String> selectedArea;
  DateTime? startDate;
  DateTime? endDate;

  SelectedFilterModel({
    required this.selectedLeaveDateRange,
    required this.selectedCity,
    required this.selectedArea,
    this.startDate,
    this.endDate,
  });

  static final empty = SelectedFilterModel(selectedLeaveDateRange: 0, selectedCity: [], selectedArea: []);

  // copyWith is essential for state management
  SelectedFilterModel copyWith({
    int? selectedLeaveDateRange,
    List<String>? selectedCity,
    List<String>? selectedArea,
    DateTime? startDate,
    DateTime? endDate,
  }) {
    return SelectedFilterModel(
      selectedLeaveDateRange: selectedLeaveDateRange ?? this.selectedLeaveDateRange,
      selectedCity: selectedCity ?? List.from(this.selectedCity),
      selectedArea: selectedArea ?? List.from(this.selectedArea),
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
    );
  }

  int get appliedFilterCount {
    int count = 0;
    if (selectedLeaveDateRange != 0) {
      count++;
    }
    if (selectedCity.isNotEmpty) {
      count++;
    }
    if (selectedArea.isNotEmpty) {
      count++;
    }
    return count;
  }
}
