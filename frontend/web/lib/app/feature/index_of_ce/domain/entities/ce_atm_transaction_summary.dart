import 'package:equatable/equatable.dart';

import '../../data/models/ce_atm_transaction_summary_model.dart';

class CEATMTransactionSummary extends Equatable {
  final MonthSummary? monthSummary;
  final Map<String, List<WeekdaySummary>> weeklySummaries;

  const CEATMTransactionSummary({
    required this.monthSummary,
    required this.weeklySummaries,
  });

  @override
  List<Object?> get props => [monthSummary, weeklySummaries];
}

class MonthSummary extends Equatable {
  final String? srno;
  final String? section;
  final double? achieved;
  final double? target;

  const MonthSummary({
    this.srno,
    this.section,
    this.achieved,
    this.target,
  });

  @override
  List<Object?> get props => [srno, section, achieved, target];
}

class WeekdaySummary extends Equatable {
  final int? srno;
  final String? section;
  final int? weekNum;
  final String? weekdayName;
  final double? achieved;
  final double? target;

  const WeekdaySummary({
    this.srno,
    this.section,
    this.weekNum,
    this.weekdayName,
    this.achieved,
    this.target,
  });

  @override
  List<Object?> get props => [srno, section, weekNum, weekdayName, achieved, target];
}



extension CEATMTransactionSummaryModelX on CEATMTransactionSummaryModel {
  CEATMTransactionSummary toEntity() => CEATMTransactionSummary(
        monthSummary: monthSummary?.toEntity(),
        weeklySummaries: weeklySummaries.map(
          (k, v) => MapEntry(k, v.map((e) => e.toEntity()).toList(growable: false)),
        ),
      );
}

extension MonthSummaryModelX on MonthSummaryModel {
  MonthSummary toEntity() => MonthSummary(
        srno: srno,
        section: section,
        achieved: achieved,
        target: target,
      );
}

extension WeekdaySummaryModelX on WeekdaySummaryModel {
  WeekdaySummary toEntity() => WeekdaySummary(
        srno: srno,
        section: section,
        weekNum: weekNum,
        weekdayName: weekdayName,
        achieved: achieved,
        target: target,
      );
}