// To parse this JSON data, do
//
//     final monthModel = monthModelFromJson(jsonString);

import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

import 'package:ops360/app/feature/leader_board/domain/entities/month_list_entity.dart';
import 'package:ops360/commons/json_converters/int_converter.dart';
import 'package:ops360/commons/json_converters/string_converter.dart';

part 'month_model.g.dart';

List<MonthModel> monthModelFromJson(String str) => List<MonthModel>.from(json.decode(str).map((x) => MonthModel.fromJson(x)));

String monthModelToJson(List<MonthModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

@JsonSerializable(converters: [StringConverter(),IntConverter()])
class MonthModel {
  @JsonKey(name: "srno")
  int srno;
  @JsonKey(name: "displayMonth")
  String displayMonth;

  MonthModel({
    required this.srno,
    required this.displayMonth,
  });

  MonthModel copyWith({
    int? srno,
    String? displayMonth,
  }) =>
      MonthModel(
        srno: srno ?? this.srno,
        displayMonth: displayMonth ?? this.displayMonth,
      );

  factory MonthModel.fromJson(Map<String, dynamic> json) => _$MonthModelFromJson(json);

  Map<String, dynamic> toJson() => _$MonthModelToJson(this);

  toEntity() => MonthListEntity(monthModelList: []);
}
