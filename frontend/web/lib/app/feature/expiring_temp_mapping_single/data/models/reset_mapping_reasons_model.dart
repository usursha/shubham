import 'package:json_annotation/json_annotation.dart';

part 'reset_mapping_reasons_model.g.dart';

@JsonSerializable()
class ResetMappingReasonsModel {
  final List<String> reasons;

  ResetMappingReasonsModel({required this.reasons});

  factory ResetMappingReasonsModel.fromJson(Map<String, dynamic> json) => _$ResetMappingReasonsModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResetMappingReasonsModelToJson(this);
}
