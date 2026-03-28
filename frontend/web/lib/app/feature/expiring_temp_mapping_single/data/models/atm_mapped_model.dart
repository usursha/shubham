import 'package:json_annotation/json_annotation.dart';

part 'atm_mapped_model.g.dart';

@JsonSerializable()
class AtmMappedModel {
  final String managerName;
  final String location;
  final DateRange dateRange;
  final int totalAtmsAssigned;
  final int totalAtms;
  final List<TemporaryExecutive> temporaryExecutives;

  AtmMappedModel({
    required this.managerName,
    required this.location,
    required this.dateRange,
    required this.totalAtmsAssigned,
    required this.temporaryExecutives,
    required this.totalAtms,
  });

  factory AtmMappedModel.fromJson(Map<String, dynamic> json) => _$AtmMappedModelFromJson(json);

  Map<String, dynamic> toJson() => _$AtmMappedModelToJson(this);
}

@JsonSerializable()
class DateRange {
  final String startDate;
  final String endDate;

  DateRange({
    required this.startDate,
    required this.endDate,
  });

  factory DateRange.fromJson(Map<String, dynamic> json) => _$DateRangeFromJson(json);

  Map<String, dynamic> toJson() => _$DateRangeToJson(this);
}

@JsonSerializable()
class TemporaryExecutive {
  final String name;
  final int mappedCount;
  final List<String> ceCodes;

  TemporaryExecutive({
    required this.name,
    required this.mappedCount,
    required this.ceCodes,
  });

  factory TemporaryExecutive.fromJson(Map<String, dynamic> json) => _$TemporaryExecutiveFromJson(json);

  Map<String, dynamic> toJson() => _$TemporaryExecutiveToJson(this);
}
