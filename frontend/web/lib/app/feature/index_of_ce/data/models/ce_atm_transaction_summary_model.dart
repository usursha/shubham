import 'dart:convert';
import 'package:json_annotation/json_annotation.dart';

part 'ce_atm_transaction_summary_model.g.dart';

CEATMTransactionSummaryModel ceAtmTransactionSummaryModelFromJson(String str) =>
    CEATMTransactionSummaryModel.fromJson(json.decode(str) as Map<String, dynamic>);

String ceAtmTransactionSummaryModelToJson(CEATMTransactionSummaryModel data) =>
    json.encode(data.toJson());

@JsonSerializable(explicitToJson: true)
class CEATMTransactionSummaryModel {
  @JsonKey(name: 'monthSummary')
  final MonthSummaryModel? monthSummary;

  @JsonKey(
    name: 'weeklySummaries',
    fromJson: _weeklyFromJson,
    toJson: _weeklyToJson,
  )
  final Map<String, List<WeekdaySummaryModel>> weeklySummaries;

  const CEATMTransactionSummaryModel({
    this.monthSummary,
    this.weeklySummaries = const {},
  });

  factory CEATMTransactionSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$CEATMTransactionSummaryModelFromJson(json);

  Map<String, dynamic> toJson() => _$CEATMTransactionSummaryModelToJson(this);

  // Edge-safe: handles null, {}, wrong shapes
  static Map<String, List<WeekdaySummaryModel>> _weeklyFromJson(Object? raw) {
    if (raw == null) return <String, List<WeekdaySummaryModel>>{};
    if (raw is! Map) return <String, List<WeekdaySummaryModel>>{};
    final out = <String, List<WeekdaySummaryModel>>{};
    raw.forEach((k, v) {
      if (k is String && v is List) {
        final list = <WeekdaySummaryModel>[];
        for (final e in v) {
          if (e is Map<String, dynamic>) {
            list.add(WeekdaySummaryModel.fromJson(e));
          } else if (e is Map) {
            list.add(WeekdaySummaryModel.fromJson(e.cast<String, dynamic>()));
          }
        }
        out[k] = list;
      }
    });
    return out;
  }

  static Object _weeklyToJson(Map<String, List<WeekdaySummaryModel>> value) {
    return value.map((k, v) => MapEntry(k, v.map((e) => e.toJson()).toList()));
  }
}

@JsonSerializable()
class MonthSummaryModel {
  // srno can be "1" string in sample; keep String?
  @JsonKey(name: 'srno')
  final String? srno;

  @JsonKey(name: 'section')
  final String? section;

  @JsonKey(name: 'achieved', fromJson: _toDouble)
  final double? achieved;

  @JsonKey(name: 'target', fromJson: _toDouble)
  final double? target;

  const MonthSummaryModel({
    this.srno,
    this.section,
    this.achieved,
    this.target,
  });

  factory MonthSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$MonthSummaryModelFromJson(json);

  Map<String, dynamic> toJson() => _$MonthSummaryModelToJson(this);

  static double? _toDouble(Object? v) {
    if (v == null) return null;
    if (v is num) return v.toDouble();
    if (v is String) {
      final p = double.tryParse(v);
      return p;
    }
    return null;
    }
}

@JsonSerializable()
class WeekdaySummaryModel {
  @JsonKey(name: 'srno')
  final int? srno;

  @JsonKey(name: 'section')
  final String? section;

  @JsonKey(name: 'weekNum')
  final int? weekNum;

  @JsonKey(name: 'weekdayName')
  final String? weekdayName;

  @JsonKey(name: 'achieved', fromJson: MonthSummaryModel._toDouble)
  final double? achieved;

  @JsonKey(name: 'target', fromJson: MonthSummaryModel._toDouble)
  final double? target;

  const WeekdaySummaryModel({
    this.srno,
    this.section,
    this.weekNum,
    this.weekdayName,
    this.achieved,
    this.target,
  });

  factory WeekdaySummaryModel.fromJson(Map<String, dynamic> json) =>
      _$WeekdaySummaryModelFromJson(json);

  Map<String, dynamic> toJson() => _$WeekdaySummaryModelToJson(this);
}

