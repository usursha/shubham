import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

import 'package:ops360/commons/json_converters/int_converter.dart';
import 'package:ops360/commons/json_converters/string_converter.dart';

part 'ce_count_model.g.dart';

@JsonSerializable(converters: [IntConverter(), StringConverter()])
class CeCountModel {
  @JsonKey(name: "id")
  final int id;
  @JsonKey(name: "totalNoCe")
  final String totalNoCe;
  @JsonKey(name: "activeCe")
  final String activeCe;
  @JsonKey(name: "inactiveCe")
  final String inactiveCe;

  CeCountModel({
    required this.id,
    required this.totalNoCe,
    required this.activeCe,
    required this.inactiveCe,
  });

  factory CeCountModel.fromJson(Map<String, dynamic> json) => _$CeCountModelFromJson(json);

  Map<String, dynamic> toJson() => _$CeCountModelToJson(this);
}
