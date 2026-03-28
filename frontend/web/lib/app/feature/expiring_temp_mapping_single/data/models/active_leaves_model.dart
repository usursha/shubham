import 'package:json_annotation/json_annotation.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/data/models/atm_mapped_model.dart';

part 'active_leaves_model.g.dart';

@JsonSerializable()
class ActiveLeavesModel {
  final List<ActiveLeave> mappings;

  ActiveLeavesModel({required this.mappings});

  factory ActiveLeavesModel.fromJson(Map<String, dynamic> json) => _$ActiveLeavesModelFromJson(json);

  Map<String, dynamic> toJson() => _$ActiveLeavesModelToJson(this);
}

@JsonSerializable()
class ActiveLeave {
  final int id;
  final String name;
  final String location;
  final String startDate;
  final String endDate;
  final int atmsMapped;
  final int temporaryExecutives;
  final String city;
  final String area;
  final AtmMappedModel mapData;

  ActiveLeave({
    required this.id,
    required this.name,
    required this.location,
    required this.startDate,
    required this.endDate,
    required this.atmsMapped,
    required this.temporaryExecutives,
    required this.mapData,
    required this.city,
    required this.area,
  });

  factory ActiveLeave.fromJson(Map<String, dynamic> json) => _$ActiveLeaveFromJson(json);

  Map<String, dynamic> toJson() => _$ActiveLeaveToJson(this);
}
