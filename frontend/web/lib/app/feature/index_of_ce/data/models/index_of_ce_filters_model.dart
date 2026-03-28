import 'package:ops360/app/feature/index_of_ce/domain/entities/index_of_ce_filters.dart';

class SortingItemModel extends SortingItem {
  const SortingItemModel({
    required super.sortId,
    required super.filterData,
  });

  factory SortingItemModel.fromJson(Map<String, dynamic> json) {
    return SortingItemModel(
      sortId: json['sortId'] is String
          ? int.tryParse(json['sortId']) ?? 0
          : (json['sortId'] ?? 0) as int,
      filterData: (json['filterData'] ?? '') as String,
    );
  }

  Map<String, dynamic> toJson() => {
        'sortId': sortId,
        'filterData': filterData,
      };
}

class MinMaxValuesModel extends MinMaxValues {
  const MinMaxValuesModel({
    required super.targetStart,
    required super.targetEnd,
  });

  factory MinMaxValuesModel.fromJson(Map<String, dynamic> json) {
    final startRaw = json['targetStart'];
    final endRaw = json['targetEnd'];

    num parseNum(dynamic v) {
      if (v is num) return v;
      if (v is String) return num.tryParse(v) ?? 0;
      return 0;
    }

    return MinMaxValuesModel(
      targetStart: parseNum(startRaw),
      targetEnd: parseNum(endRaw),
    );
  }

  Map<String, dynamic> toJson() => {
        'targetStart': targetStart,
        'targetEnd': targetEnd,
      };
}

class CityItemModel extends CityItem {
  const CityItemModel({
    required super.id,
    required super.name,
    required super.count,
  });

  factory CityItemModel.fromJson(Map<String, dynamic> json) {
    return CityItemModel(
      id: (json['id'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      count: (json['count'] ?? '').toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'count': count,
      };
}

class IndexOfCEFiltersModel extends IndexOfCEFilters {
  const IndexOfCEFiltersModel({
    required super.sortingData,
    required super.minMaxValues,
    required super.cityList,
  });

  factory IndexOfCEFiltersModel.fromJson(Map<String, dynamic> json) {
    final sortingList = (json['sortingData'] as List<dynamic>? ?? [])
        .map((e) => SortingItemModel.fromJson(
            (e as Map).map((k, v) => MapEntry(k.toString(), v))))
        .toList();

    final minMax = MinMaxValuesModel.fromJson(
        (json['minMaxValues'] as Map? ?? const {})
            .map((k, v) => MapEntry(k.toString(), v)));

    final cities = (json['cityList'] as List<dynamic>? ?? [])
        .map((e) => CityItemModel.fromJson(
            (e as Map).map((k, v) => MapEntry(k.toString(), v))))
        .toList();

    return IndexOfCEFiltersModel(
      sortingData: sortingList,
      minMaxValues: minMax,
      cityList: cities,
    );
  }

  Map<String, dynamic> toJson() => {
        'sortingData': sortingData
            .map((e) => (e is SortingItemModel)
                ? e.toJson()
                : SortingItemModel(sortId: e.sortId, filterData: e.filterData)
                    .toJson())
            .toList(),
        'minMaxValues': (minMaxValues is MinMaxValuesModel)
            ? (minMaxValues as MinMaxValuesModel).toJson()
            : MinMaxValuesModel(
                    targetStart: minMaxValues.targetStart,
                    targetEnd: minMaxValues.targetEnd)
                .toJson(),
        'cityList': cityList
            .map((e) => (e is CityItemModel)
                ? e.toJson()
                : CityItemModel(id: e.id, name: e.name, count: e.count)
                    .toJson())
            .toList(),
      };
}
