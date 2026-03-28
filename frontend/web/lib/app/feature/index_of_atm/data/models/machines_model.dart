// To parse this JSON data, do
//
//     final activeMachinestModel = activeMachinestModelFromJson(jsonString);

import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

import 'package:ops360/commons/json_converters/int_converter.dart';

part 'machines_model.g.dart';

MachinesModel activeMachinesModelFromJson(String str) => MachinesModel.fromJson(json.decode(str));

String activeMachinesModelToJson(MachinesModel data) => json.encode(data.toJson());

@JsonSerializable(converters: [IntConverter()])
class MachinesModel {
  @JsonKey(name: "downAtm")
  int downAtm;
  @JsonKey(name: "upAtm")
  int upAtm;
  @JsonKey(name: "totalAtm")
  int totalAtm;

  MachinesModel({
    required this.downAtm,
    required this.upAtm,
    required this.totalAtm,
  });

  factory MachinesModel.fromJson(Map<String, dynamic> json) => _$MachinesModelFromJson(json);

  Map<String, dynamic> toJson() => _$MachinesModelToJson(this);
}
