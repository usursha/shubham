import 'package:ceworkflow/app/feature/leaderboard/data/models/apply_filter_response_model.dart';
import 'package:ceworkflow/app/feature/leaderboard/data/models/load_filter_data_response_data.dart';
import 'package:ceworkflow/app/feature/leaderboard/data/models/month_year_response_model.dart';
import 'package:equatable/equatable.dart';

class ApplyFilterDataEntity extends Equatable {
  final int count;
  final List<LeaderBoardRecord> records;

  const ApplyFilterDataEntity({required this.count,required this.records});

  @override
  List<Object?> get props => [count, records];
}
