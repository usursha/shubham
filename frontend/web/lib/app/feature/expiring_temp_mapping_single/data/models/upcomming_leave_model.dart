import 'package:json_annotation/json_annotation.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/data/models/atm_mapped_model.dart';

part 'upcomming_leave_model.g.dart';

@JsonSerializable()
class UpcommingLeaveModel {
  final List<UpcomingLeave> mappings;

  UpcommingLeaveModel({required this.mappings});

  factory UpcommingLeaveModel.fromJson(Map<String, dynamic> json) => _$UpcommingLeaveModelFromJson(json);

  Map<String, dynamic> toJson() => _$UpcommingLeaveModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class UpcomingLeave {
  final String employeeId;
  final String name;
  final String location;
  final LeavePeriodModel leavePeriod;
  final AtmMappingModel atmMapping;
  final String? status;
  final String action;
  final int executives;
  final String city;
  final String area;
  final AtmMappedModel mapData;

  UpcomingLeave({
    required this.employeeId,
    required this.name,
    required this.location,
    required this.leavePeriod,
    required this.atmMapping,
    this.status,
    required this.action,
    required this.executives,
    required this.mapData,
    required this.city,
    required this.area,
  });

  /// JSON serialization
  factory UpcomingLeave.fromJson(Map<String, dynamic> json) => _$UpcomingLeaveFromJson(json);

  Map<String, dynamic> toJson() => _$UpcomingLeaveToJson(this);
}

@JsonSerializable()
class LeavePeriodModel {
  final String from;
  final String to;
  final int days;

  LeavePeriodModel({required this.from, required this.to, required this.days});

  factory LeavePeriodModel.fromJson(Map<String, dynamic> json) => _$LeavePeriodModelFromJson(json);

  Map<String, dynamic> toJson() => _$LeavePeriodModelToJson(this);
}

@JsonSerializable()
class AtmMappingModel {
  final int mapped;
  final int total;
  final int percentage;

  AtmMappingModel({
    required this.mapped,
    required this.total,
    required this.percentage,
  });

  factory AtmMappingModel.fromJson(Map<String, dynamic> json) => _$AtmMappingModelFromJson(json);

  Map<String, dynamic> toJson() => _$AtmMappingModelToJson(this);
}
