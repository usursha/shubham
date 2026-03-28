import 'package:equatable/equatable.dart';
import 'package:ops360/Common_Widgets/filter_widgets/models/filter_models.dart';

class CEIndexFilterSelection extends Equatable {
  final int? pageNumber;
  final int? pageSize;
  final String? sortOption;
  final int? sortId;
  final String? availability;
  final String? mtdTxnTargetStart;
  final String? mtdTxnTargetEnd;
  final List<CheckboxData> cities;
  final String? area;
  final String? search;

  const CEIndexFilterSelection({
    this.pageNumber = 1,
    this.pageSize = 10,
    this.sortOption,
    this.sortId,
    this.availability,
    this.mtdTxnTargetStart,
    this.mtdTxnTargetEnd,
    this.cities = const [],
    this.area,
    this.search,
  });

  @override
  List<Object?> get props => [
        pageNumber,
        pageSize,
        sortOption,
        availability,
        mtdTxnTargetStart,
        mtdTxnTargetEnd,
        cities,
        area,
        search,
        sortId,
        cities,
      ];

  CEIndexFilterSelection copyWith({
    int? pageNumber,
    int? pageSize,
    String? sortOption,
    String? availability,
    String? mtdTxnTargetStart,
    String? mtdTxnTargetEnd,

    String? area,
    String? search,
    int? sortId,
    List<CheckboxData>? city,
  }) {
    return CEIndexFilterSelection(
      pageNumber: pageNumber ?? this.pageNumber,
      pageSize: pageSize ?? this.pageSize,
      sortOption: sortOption ?? this.sortOption,
      availability: availability ?? this.availability,
      mtdTxnTargetStart: mtdTxnTargetStart ?? this.mtdTxnTargetStart,
      mtdTxnTargetEnd: mtdTxnTargetEnd ?? this.mtdTxnTargetEnd,
      cities: city ?? this.cities,
      area: area ?? this.area,
      search: search ?? this.search,
      sortId: sortId ?? this.sortId,
    );
  }

  Map<String, dynamic> toJsonWithPagination() => {
        'pageNumber': pageNumber?.toString() ?? '',
        'pageSize': pageSize?.toString() ?? '',
        'sortOption': sortOption,
        'availability': availability,
        'mtdTxnTargetStart': mtdTxnTargetStart,
        'mtdTxnTargetEnd': mtdTxnTargetEnd,
        'city': listToComma(cities),
        'area': area,
        'search': search,
      };

  Map<String, dynamic> toJsonWithoutPagination() => {
        'sortOption': sortOption,
        'availability': availability,
        'mtdTxnTargetStart': mtdTxnTargetStart,
        'mtdTxnTargetEnd': mtdTxnTargetEnd,
        'city': listToComma(cities),
        'area': area,
      };

  int get filterCount {
    int count = 0;
    if (sortOption != null) count++;
    if (cities.isNotEmpty) count++;
    if (mtdTxnTargetStart != null && mtdTxnTargetEnd != null) count++;
    return count;
  }

  String? listToComma(List<CheckboxData>? list) =>
      (list == null || list.isEmpty)
          ? null
          : list.map((e) => e.label).join(',');
}
