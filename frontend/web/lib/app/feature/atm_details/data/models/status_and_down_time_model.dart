import 'package:json_annotation/json_annotation.dart';

import 'package:ops360/commons/json_converters/string_converter.dart';

part 'status_and_down_time_model.g.dart';

@JsonSerializable(converters: [StringConverter()])
class StatusAndDownTimeModel {
  @JsonKey(name: "status")
  final String status;
  @JsonKey(name: "downTime")
  final String downTime;

  StatusAndDownTimeModel({
    required this.status,
    required this.downTime,
  });

  bool get isDownStatus => status.toLowerCase() == 'down';
  factory StatusAndDownTimeModel.fromJson(Map<String, dynamic> json) => _$StatusAndDownTimeModelFromJson(json);

  Map<String, dynamic> toJson() => _$StatusAndDownTimeModelToJson(this);
}
