import 'package:equatable/equatable.dart';

import '../../data/models/filter_data_response.dart';

class FilterDataEntity extends Equatable{

  final List<SortFilterList>? sortFilterList;
  final TargetRange? targetRange;
  final List<CityListElement>? zoneList;
  final List<CityListElement>? stateList;
  final List<CityListElement>? cityList;

  const FilterDataEntity({required this.zoneList,required this.stateList,required this.cityList, required this.sortFilterList,required this.targetRange});

  @override
  List<Object?> get props => [sortFilterList,targetRange,zoneList,stateList,cityList];

}