import 'package:json_annotation/json_annotation.dart';
import 'package:ops360/commons/json_converters/int_converter.dart';
import 'package:ops360/commons/json_converters/string_converter.dart';

part 'ioa_target_mtd_model.g.dart';

@JsonSerializable()
class IOATargetMtdModel {
  @JsonKey(name: "monthSummary")
  final MonthSummary monthSummary;
  @JsonKey(name: "weeklySummaries")
  final WeeklySummaries weeklySummaries;

  IOATargetMtdModel({
    required this.monthSummary,
    required this.weeklySummaries,
  });

  factory IOATargetMtdModel.fromJson(Map<String, dynamic> json) => _$IOATargetMtdModelFromJson(json);

  Map<String, dynamic> toJson() => _$IOATargetMtdModelToJson(this);
}

@JsonSerializable(converters: [StringConverter(), IntConverter()])
class MonthSummary {
  @JsonKey(name: "srno")
  final String srno;
  @JsonKey(name: "section")
  final String section;
  @JsonKey(name: "achieved")
  final int achieved;
  @JsonKey(name: "target")
  final int target;

  MonthSummary({
    required this.srno,
    required this.section,
    required this.achieved,
    required this.target,
  });
  int get achievedPercent {
    if (target == 0) return 0;
    return (achieved / target * 100).toInt();
  }

  factory MonthSummary.fromJson(Map<String, dynamic> json) => _$MonthSummaryFromJson(json);

  Map<String, dynamic> toJson() => _$MonthSummaryToJson(this);
}

@JsonSerializable()
class WeeklySummaries {
  @JsonKey(name: "week 1")
  final List<Week> week1;
  @JsonKey(name: "week 2")
  final List<Week> week2;
  @JsonKey(name: "week 3")
  final List<Week> week3;
  @JsonKey(name: "week 4")
  final List<Week> week4;
  @JsonKey(name: "week 5")
  final List<Week> week5;

  WeeklySummaries({
    this.week1 = const [],
    this.week2 = const [],
    this.week3 = const [],
    this.week4 = const [],
    this.week5 = const [],
  });

  int getWeeklyTransaction(List<Week> weekList) => weekList.fold(0, (previousValue, element) => previousValue + element.achieved);

  factory WeeklySummaries.fromJson(Map<String, dynamic> json) => _$WeeklySummariesFromJson(json);

  Map<String, dynamic> toJson() => _$WeeklySummariesToJson(this);
}

@JsonSerializable(converters: [IntConverter(), StringConverter()])
class Week {
  @JsonKey(name: "srno")
  final int srno;
  @JsonKey(name: "section")
  final String section;
  @JsonKey(name: "weekNum")
  final int weekNum;
  @JsonKey(name: "weekdayName")
  final String weekdayName;
  @JsonKey(name: "achieved")
  final int achieved;
  @JsonKey(name: "target")
  final int target;

  Week({
    required this.srno,
    required this.section,
    required this.weekNum,
    required this.weekdayName,
    required this.achieved,
    required this.target,
  });

  factory Week.fromJson(Map<String, dynamic> json) => _$WeekFromJson(json);

  Map<String, dynamic> toJson() => _$WeekToJson(this);
}
