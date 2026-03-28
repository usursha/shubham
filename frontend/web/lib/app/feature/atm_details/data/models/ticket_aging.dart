import 'package:flutter/material.dart';

/// Unit of the range.
enum RangeUnit { hours, days }

/// How the range was chosen.
enum RangeKind { all, preset, custom }

/// Immutable preset definition in [unit] with inclusive [from]..[to].
/// The values are counts of the given unit from "now" backward.
/// Example (hours): 0–6 means last 0–6 hours (now-6h .. now).
class RangePreset {
  final String id;
  final String label;
  final RangeUnit unit;
  final int from;
  final int to;

  const RangePreset({
    required this.id,
    required this.label,
    required this.unit,
    required this.from,
    required this.to,
  }) : assert(from >= 0),
       assert(to >= 0),
       assert(to >= from);

  RangePreset copyWith({
    String? id,
    String? label,
    RangeUnit? unit,
    int? from,
    int? to,
  }) => RangePreset(
        id: id ?? this.id,
        label: label ?? this.label,
        unit: unit ?? this.unit,
        from: from ?? this.from,
        to: to ?? this.to,
      );
}

/// The user’s current selection.
class RangeSelection {
  final RangeKind kind;
  final String? presetId; // when kind == preset
  final int? customFrom;  // when kind == custom
  final int? customTo;    // when kind == custom

  const RangeSelection._(this.kind, {this.presetId, this.customFrom, this.customTo});

  factory RangeSelection.all() => const RangeSelection._(RangeKind.all);

  factory RangeSelection.preset(String presetId) =>
      RangeSelection._(RangeKind.preset, presetId: presetId);

  factory RangeSelection.custom({required int from, required int to}) {
    assert(from >= 0 && to >= 0 && to >= from);
    return RangeSelection._(RangeKind.custom, customFrom: from, customTo: to);
  }

  RangeSelection copyWith({
    RangeKind? kind,
    String? presetId,
    int? customFrom,
    int? customTo,
  }) =>
      RangeSelection._(
        kind ?? this.kind,
        presetId: presetId ?? this.presetId,
        customFrom: customFrom ?? this.customFrom,
        customTo: customTo ?? this.customTo,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RangeSelection &&
          kind == other.kind &&
          presetId == other.presetId &&
          customFrom == other.customFrom &&
          customTo == other.customTo;

  @override
  int get hashCode => Object.hash(kind, presetId, customFrom, customTo);
}

/// The full filter state: which unit is active, the selection, and available presets.
class RangeFilter {
  final RangeUnit unit;
  final RangeSelection selection;
  final List<RangePreset> presets;

  const RangeFilter({
    required this.unit,
    required this.selection,
    required this.presets,
  });

  /// Switch unit and optionally swap to sensible defaults.
  RangeFilter switchUnit(RangeUnit nextUnit, {bool resetToAll = true}) {
    final nextPresets = presets.where((p) => p.unit == nextUnit).toList();
    final nextSelection = resetToAll
        ? RangeSelection.all()
        : _mapSelectionAcrossUnits(selection, nextUnit, nextPresets);
    return copyWith(unit: nextUnit, selection: nextSelection, presets: nextPresets);
  }

  /// Resolves the selection to a concrete [from,to] pair in unit counts.
  /// Returns null if selection is invalid or preset missing.
  ({int from, int to})? resolveRange() {
    switch (selection.kind) {
      case RangeKind.all:
        final maxTo = _maxToInUnit(unit);
        return (from: 0, to: maxTo);
      case RangeKind.preset:
        final p = presets.firstWhere(
          (e) => e.id == selection.presetId,
          // orElse: () => const RangePreset(
          //   id: '__invalid__',
          //   label: 'Invalid',
          //   unit: RangeUnit.hours,
          //   from: 0,
          //   to: -1,
          // ),
        );
        if (p.to >= p.from && p.unit == unit && p.to >= 0) {
          return (from: p.from, to: p.to);
        }
        return null;
      case RangeKind.custom:
        final f = selection.customFrom, t = selection.customTo;
        if (f != null && t != null && f >= 0 && t >= f) return (from: f, to: t);
        return null;
    }
  }

  /// Converts the relative window to an absolute DateTimeRange.
  /// Example: hours 0–6 => [now - 6h, now].
  DateTimeRange? toDateTimeRange(DateTime now) {
    final r = resolveRange();
    if (r == null) return null;
    final fromDelta = _toDuration(r.from, unit);
    final toDelta = _toDuration(r.to, unit);
    final start = now.subtract(toDelta);
    final end = now.subtract(fromDelta);
    return DateTimeRange(start: start, end: end);
  }

  /// Human label for the current selection.
  String toLabel({String allLabelHours = 'All (12 hours)', String allLabelDays = 'All (12 days)'}) {
    switch (selection.kind) {
      case RangeKind.all:
        return unit == RangeUnit.hours ? allLabelHours : allLabelDays;
      case RangeKind.preset:
        final p = presets.firstWhere(
          (e) => e.id == selection.presetId,
          orElse: () => RangePreset(
            id: '__missing__',
            label: unit == RangeUnit.hours ? 'Custom hours' : 'Custom days',
            unit: unit,
            from: 0,
            to: 0,
          ),
        );
        return p.label;
      case RangeKind.custom:
        final r = resolveRange();
        if (r == null) return unit == RangeUnit.hours ? 'Custom hours' : 'Custom days';
        final u = unit == RangeUnit.hours ? 'hours' : 'days';
        return '${r.from}–${r.to} $u';
    }
  }

  RangeFilter copyWith({
    RangeUnit? unit,
    RangeSelection? selection,
    List<RangePreset>? presets,
  }) =>
      RangeFilter(
        unit: unit ?? this.unit,
        selection: selection ?? this.selection,
        presets: presets ?? this.presets,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RangeFilter &&
          unit == other.unit &&
          selection == other.selection &&
          _listEquals(presets, other.presets);

  @override
  int get hashCode => Object.hash(unit, selection, Object.hashAll(presets));

  // --- helpers ---

  static Duration _toDuration(int value, RangeUnit unit) =>
      unit == RangeUnit.hours ? Duration(hours: value) : Duration(days: value);

  static bool _listEquals(List<RangePreset> a, List<RangePreset> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      final x = a[i], y = b[i];
      if (x.id != y.id || x.label != y.label || x.unit != y.unit || x.from != y.from || x.to != y.to) {
        return false;
      }
    }
    return true;
  }

  static int _maxToInUnit(RangeUnit unit) {
    // Defaults for "All" if you don’t pass a preset that expresses it.
    return unit == RangeUnit.hours ? 24 : 12;
  }

  static RangeSelection _mapSelectionAcrossUnits(
    RangeSelection sel,
    RangeUnit nextUnit,
    List<RangePreset> nextPresets,
  ) {
    if (sel.kind == RangeKind.preset) {
      // Try to map by preset id if you maintain parallel ids across units.
      if (nextPresets.any((p) => p.id == sel.presetId)) {
        return RangeSelection.preset(sel.presetId!);
      }
      return RangeSelection.all();
    }
    if (sel.kind == RangeKind.custom) {
      // Keep numeric values, meaning “counts of the unit”.
      // If you want to convert 6 hours -> 1 day, handle here.
      return RangeSelection.custom(from: sel.customFrom!, to: sel.customTo!);
    }
    return RangeSelection.all();
  }
}

/// Preset builders (customize as needed).
class RangePresets {
  static List<RangePreset> hours({
    int allTotalHours = 24,
    bool includeAll = true,
    List<({int from, int to, String label})> bins = const [
      (from: 0, to: 6, label: '0–6 hours'),
      (from: 6, to: 12, label: '6–12 hours'),
      (from: 12, to: 18, label: '12–18 hours'),
      (from: 18, to: 24, label: '18–24 hours'),
    ],
  }) {
    final list = <RangePreset>[];
    if (includeAll) {
      list.add(RangePreset(
        id: 'hours_all',
        label: 'All ($allTotalHours hours)',
        unit: RangeUnit.hours,
        from: 0,
        to: allTotalHours,
      ));
    }
    for (final b in bins) {
      list.add(RangePreset(
        id: 'h_${b.from}_${b.to}',
        label: b.label,
        unit: RangeUnit.hours,
        from: b.from,
        to: b.to,
      ));
    }
    return list;
  }

  static List<RangePreset> days({
    int allTotalDays = 12,
    bool includeAll = true,
    List<({int from, int to, String label})> bins = const [
      (from: 1, to: 4, label: '1–4 days'),
      (from: 4, to: 8, label: '4–8 days'),
      (from: 8, to: 12, label: '8–12 days'),
      (from: 12, to: 16, label: '12–16 days'),
    ],
  }) {
    final list = <RangePreset>[];
    if (includeAll) {
      list.add(RangePreset(
        id: 'days_all',
        label: 'All ($allTotalDays days)',
        unit: RangeUnit.days,
        from: 0,
        to: allTotalDays,
      ));
    }
    for (final b in bins) {
      list.add(RangePreset(
        id: 'd_${b.from}_${b.to}',
        label: b.label,
        unit: RangeUnit.days,
        from: b.from,
        to: b.to,
      ));
    }
    return list;
  }
}