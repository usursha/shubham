import 'package:json_annotation/json_annotation.dart';
import 'package:ops360/Common_Widgets/filter_widgets/models/filter_models.dart';
import 'package:ops360/app/feature/my_scorecard/data/models/user_incentive_model.dart';
import 'package:ops360/commons/json_converters/num_converter.dart';
import 'package:ops360/commons/json_converters/string_converter.dart';

part 'scorecard_filter_model.g.dart';

@JsonSerializable()
class ScoreCardFilter {
  @JsonKey(name: "financialYearSummaries")
  final List<FinancialYearSummary> financialYearSummaries;
  @JsonKey(name: "minMaxValues")
  final MinMaxValues minMaxValues;
  @JsonKey(name: "sortingData")
  final List<SortingData> sortingData;
  @JsonKey(name: "userIncentives")
  final List<UserIncentive> userIncentives;

  ScoreCardFilter({
    required this.financialYearSummaries,
    required this.minMaxValues,
    required this.sortingData,
    required this.userIncentives,
  });

  ScoreCardFilter copyWith({
    List<FinancialYearSummary>? financialYearSummaries,
    MinMaxValues? minMaxValues,
    List<SortingData>? sortingData,
    List<UserIncentive>? userIncentives,
  }) =>
      ScoreCardFilter(
        financialYearSummaries:
            financialYearSummaries ?? this.financialYearSummaries,
        minMaxValues: minMaxValues ?? this.minMaxValues,
        sortingData: sortingData ?? this.sortingData,
        userIncentives: userIncentives ?? this.userIncentives,
      );

  factory ScoreCardFilter.fromJson(Map<String, dynamic> json) =>
      _$ScoreCardFilterFromJson(json);

  Map<String, dynamic> toJson() => _$ScoreCardFilterToJson(this);
}

@JsonSerializable(converters: [StringConverter(), NumConverter()])
class FinancialYearSummary {
  @JsonKey(name: "yearId")
  final num yearId;
  @JsonKey(name: "financialYear")
  final String financialYear;
  @JsonKey(name: "totalIncentiveAmount")
  final num totalIncentiveAmount;

  FinancialYearSummary({
    required this.yearId,
    required this.financialYear,
    required this.totalIncentiveAmount,
  });

  FinancialYearSummary copyWith({
    num? yearId,
    String? financialYear,
    num? totalIncentiveAmount,
  }) =>
      FinancialYearSummary(
        yearId: yearId ?? this.yearId,
        financialYear: financialYear ?? this.financialYear,
        totalIncentiveAmount: totalIncentiveAmount ?? this.totalIncentiveAmount,
      );

  factory FinancialYearSummary.fromJson(Map<String, dynamic> json) =>
      _$FinancialYearSummaryFromJson(json);

  Map<String, dynamic> toJson() => _$FinancialYearSummaryToJson(this);
}
