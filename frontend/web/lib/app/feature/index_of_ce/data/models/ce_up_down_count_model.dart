// data/ce_up_down_count_model.dart
import 'dart:convert';
import 'package:json_annotation/json_annotation.dart';

part 'ce_up_down_count_model.g.dart';

CEUpDownCountModel ceUpDownCountModelFromJson(String str) =>
    CEUpDownCountModel.fromJson(json.decode(str) as Map<String, dynamic>);

String ceUpDownCountModelToJson(CEUpDownCountModel data) =>
    json.encode(data.toJson());

@JsonSerializable()
class CEUpDownCountModel {
  @JsonKey(name: 'downAtm', defaultValue: 0)
  final int downAtm;

  @JsonKey(name: 'upAtm', defaultValue: 0)
  final int upAtm;

  @JsonKey(name: 'totalAtm', defaultValue: 0)
  final int totalAtm;

  const CEUpDownCountModel({
    this.downAtm = 0,
    this.upAtm = 0,
    this.totalAtm = 0,
  });

  factory CEUpDownCountModel.fromJson(Map<String, dynamic> json) =>
      _$CEUpDownCountModelFromJson(json);

  Map<String, dynamic> toJson() => _$CEUpDownCountModelToJson(this);
}
  