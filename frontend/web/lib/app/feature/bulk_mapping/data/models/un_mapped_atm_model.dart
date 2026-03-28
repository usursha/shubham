import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';

import 'package:ops360/commons/json_converters/int_converter.dart';
import 'package:ops360/commons/json_converters/string_converter.dart';

part 'un_mapped_atm_model.g.dart';

@JsonSerializable(converters: [IntConverter(), StringConverter()])
class UnMappedAtmModel {
  @JsonKey(name: "srNo")
  final int srNo;
  @JsonKey(name: "atmCode")
  final String atmCode;
  @JsonKey(name: "address")
  final String address;
  @JsonKey(name: "bankName")
  final String bankName;
  @JsonKey(name: "city")
  final String city;
  @JsonKey(name: "distanceFromBase")
  final String distanceFromBase;
  @JsonKey(includeFromJson: false, includeToJson: false)
  String assignedCe;
  @JsonKey(includeFromJson: false, includeToJson: false)
  ValueNotifier<bool>? isSelected;

  UnMappedAtmModel({
    required this.srNo,
    required this.atmCode,
    required this.address,
    required this.bankName,
    required this.city,
    required this.distanceFromBase,
    this.assignedCe = '',
    this.isSelected,
  }) {
    isSelected = ValueNotifier(assignedCe.isNotEmpty);
  }

  static List<UnMappedAtmModel> fromList(List<dynamic> jsonList) {
    final list = <UnMappedAtmModel>[];
    for (final elementJson in jsonList) {
      try {
        final obj = UnMappedAtmModel.fromJson(elementJson as Map<String, dynamic>);
        list.add(obj);
      } catch (e) {
        print('error $e parsing $elementJson');
      }
    }
    return list;
  }

  UnMappedAtmModel copyWith({
    int? srNo,
    String? atmCode,
    String? address,
    String? bankName,
    String? city,
    String? distanceFromBase,
    String? assignedCe,
    bool? isSelected,
  }) {
    return UnMappedAtmModel(
      srNo: srNo ?? this.srNo,
      atmCode: atmCode ?? this.atmCode,
      address: address ?? this.address,
      bankName: bankName ?? this.bankName,
      city: city ?? this.city,
      distanceFromBase: distanceFromBase ?? this.distanceFromBase,
      assignedCe: assignedCe ?? this.assignedCe,
      isSelected: ValueNotifier(isSelected ?? this.isSelected!.value),
    );
  }

  factory UnMappedAtmModel.fromJson(Map<String, dynamic> json) => _$UnMappedAtmModelFromJson(json);

  Map<String, dynamic> toJson() => _$UnMappedAtmModelToJson(this);
}
