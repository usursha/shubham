import 'package:ceworkflow/app/feature/leaderboard/data/models/month_year_response_model.dart';
import 'package:equatable/equatable.dart';

class MonthYearEntity extends Equatable {
  final List<MonthYearResponseModel> monthYearList;

  const MonthYearEntity({required this.monthYearList});

  @override
  List<Object?> get props => [monthYearList];
}
