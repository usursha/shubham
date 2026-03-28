import 'package:equatable/equatable.dart';

class SortingItem extends Equatable {
  final int sortId;
  final String filterData;

  const SortingItem({
    required this.sortId,
    required this.filterData,
  });

  @override
  List<Object?> get props => [sortId, filterData];
}

class MinMaxValues extends Equatable {
  final num targetStart;
  final num targetEnd;

  const MinMaxValues({
    required this.targetStart,
    required this.targetEnd,
  });

  @override
  List<Object?> get props => [targetStart, targetEnd];
}

class CityItem extends Equatable {
  final String id;
  final String name;
  final String count;

  const CityItem({
    required this.id,
    required this.name,
    required this.count,
  });

  @override
  List<Object?> get props => [id, name, count];
}

class IndexOfCEFilters extends Equatable {
  final List<SortingItem> sortingData;
  final MinMaxValues minMaxValues;
  final List<CityItem> cityList;

  const IndexOfCEFilters({
    this.sortingData = const [],
    this.minMaxValues = const MinMaxValues(targetStart: 0, targetEnd: 200),
    this.cityList = const [],
  });

  @override
  List<Object?> get props => [sortingData, minMaxValues, cityList];
}
