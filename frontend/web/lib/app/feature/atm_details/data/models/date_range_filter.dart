/// Represents either a preset or a custom date range
class DateRangeFilter {
  final DateRangeSelection selection;
  final List<DateRangePreset> presets;

  const DateRangeFilter({
    required this.selection,
    required this.presets,
  });

  @override
  String toString() => selection.toLabel(); // Optional: add formatting
}

class DateRangeSelection {
  final DateTime? from;
  final DateTime? to;
  final String? presetLabel;

  const DateRangeSelection.custom({required this.from, required this.to})
      : presetLabel = null;

  const DateRangeSelection.preset(this.presetLabel)
      : from = null,
        to = null;

  /// All records, no filtering
  const DateRangeSelection.all()
      : from = null,
        to = null,
        presetLabel = 'All';

  bool get isCustom => from != null && to != null;
  bool get isPreset => presetLabel != null;

  String toLabel() {
    if (isPreset) return presetLabel!;
    if (isCustom && from != null && to != null) {
      return '${from!.toLocal()} - ${to!.toLocal()}';
    }
    return 'All';
  }
}

class DateRangePreset {
  final String label;
  final DateTime Function() getStartDate;

  DateRangePreset({required this.label, required this.getStartDate});

  static List<DateRangePreset> defaults() {
    final now = DateTime.now();
    return [
      DateRangePreset(
        label: 'Today',
        getStartDate: () => DateTime(now.year, now.month, now.day),
      ),
      DateRangePreset(
        label: 'This Week',
        getStartDate: () {
          final weekday = now.weekday;
          return now.subtract(Duration(days: weekday - 1)); 
        },
      ),
      DateRangePreset(
        label: 'This Month',
        getStartDate: () => DateTime(now.year, now.month, 1),
      ),
      DateRangePreset(
        label: 'Last 30 Days',
        getStartDate: () => now.subtract(const Duration(days: 30)),
      ),
      DateRangePreset(
        label: 'Last 90 Days',
        getStartDate: () => now.subtract(const Duration(days: 90)),
      ),
    ];
  }
}
