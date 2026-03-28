import 'package:json_annotation/json_annotation.dart';
import 'package:ops360/commons/json_converters/num_converter.dart';
import 'package:ops360/commons/json_converters/string_converter.dart';
part 'seach_filter_model.g.dart';

@JsonSerializable()
class SearchFilter {
  @JsonKey(name: "monthYearList")
  final List<MonthYearList> monthYearList;
  @JsonKey(name: "ceList")
  final List<CeList> ceList;

  SearchFilter({
    required this.monthYearList,
    required this.ceList,
  });

  SearchFilter copyWith({
    List<MonthYearList>? monthYearList,
    List<CeList>? ceList,
  }) =>
      SearchFilter(
        monthYearList: monthYearList ?? this.monthYearList,
        ceList: ceList ?? this.ceList,
      );

  factory SearchFilter.fromJson(Map<String, dynamic> json) =>
      _$SearchFilterFromJson(json);

  Map<String, dynamic> toJson() => _$SearchFilterToJson(this);
}

@JsonSerializable(converters: [StringConverter(), NumConverter()])
class CeList {
  @JsonKey(name: "srNo")
  final num srNo;
  @JsonKey(name: "ceUserId")
  final String ceUserId;
  @JsonKey(name: "fullName")
  final String fullName;

  CeList({
    required this.srNo,
    required this.ceUserId,
    required this.fullName,
  });

  CeList copyWith({
    num? srNo,
    String? ceUserId,
    String? fullName,
  }) =>
      CeList(
        srNo: srNo ?? this.srNo,
        ceUserId: ceUserId ?? this.ceUserId,
        fullName: fullName ?? this.fullName,
      );

  factory CeList.fromJson(Map<String, dynamic> json) => _$CeListFromJson(json);

  Map<String, dynamic> toJson() => _$CeListToJson(this);
}

@JsonSerializable(converters: [StringConverter(), NumConverter()])
class MonthYearList {
  @JsonKey(name: "atmceoMonthlyIncentiveId")
  final num atmceoMonthlyIncentiveId;
  @JsonKey(name: "monthYear")
  final String monthYear;

  MonthYearList({
    required this.atmceoMonthlyIncentiveId,
    required this.monthYear,
  });

  MonthYearList copyWith({
    num? atmceoMonthlyIncentiveId,
    String? monthYear,
  }) =>
      MonthYearList(
        atmceoMonthlyIncentiveId:
            atmceoMonthlyIncentiveId ?? this.atmceoMonthlyIncentiveId,
        monthYear: monthYear ?? this.monthYear,
      );

  factory MonthYearList.fromJson(Map<String, dynamic> json) =>
      _$MonthYearListFromJson(json);

  Map<String, dynamic> toJson() => _$MonthYearListToJson(this);
}
