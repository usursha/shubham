import 'package:ceworkflow/app/feature/leaderboard/data/models/load_filter_data_response_data.dart';
import 'package:ceworkflow/app/feature/leaderboard/data/models/month_year_response_model.dart';
import 'package:equatable/equatable.dart';

class LoadFilterDataEntity extends Equatable {
  final List<SortDataList> sortDataList;
  final List<ZoneDataList> zoneDataList;
  final List<StateDtoList> stateDtoList;
  final List<CityDataDtoList> cityDataDtoList;

  const LoadFilterDataEntity({required this.sortDataList,required this.zoneDataList, required this.stateDtoList, required this.cityDataDtoList});

  @override
  List<Object?> get props => [sortDataList, zoneDataList, stateDtoList, cityDataDtoList];
}
