import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ops360/app/feature/bulk_mapping/data/models/un_mapped_atm_model.dart';
import 'package:ops360/commons/json_converters/int_converter.dart';
import 'package:ops360/commons/json_converters/string_converter.dart';

part 'bulk_ce_user_details_model.g.dart';

@JsonSerializable(converters: [IntConverter(), StringConverter()])
class BulkCeUserDetailsModel {
  @JsonKey(name: "userId")
  final int userId;
  @JsonKey(name: "userName")
  final String userName;
  @JsonKey(name: "fullName")
  final String fullName;
  @JsonKey(name: "address")
  final String address;
  @JsonKey(name: "mappedAtm")
  final int mappedAtm;
  @JsonKey(name: "assignedAtms")
  final int assignedAtms;
  @JsonKey(name: "remainingAtms")
  final int remainingAtms;
  @JsonKey(name: "city")
  final String city;
  @JsonKey(name: "profilepic")
  final String profilePic;
  @JsonKey(includeFromJson: false, includeToJson: false)
  ValueNotifier<List<UnMappedAtmModel>>? atmList;

  BulkCeUserDetailsModel({
    required this.userId,
    required this.userName,
    required this.fullName,
    required this.address,
    required this.mappedAtm,
    required this.assignedAtms,
    required this.remainingAtms,
    required this.city,
    required this.profilePic,
    this.atmList,
  }) {
    atmList = ValueNotifier([]);
  }

  int get remaining => remainingAtms - atmList!.value.length;
  int get mapped => mappedAtm + atmList!.value.length;
  bool get noRemainingAtmLeft => remaining <= 0;

  static List<BulkCeUserDetailsModel> fromList(List<dynamic> jsonList) {
    final list = <BulkCeUserDetailsModel>[];
    for (final elementJson in jsonList) {
      try {
        final obj = BulkCeUserDetailsModel.fromJson(elementJson as Map<String, dynamic>);
        list.add(obj);
      } catch (e) {
        print('error $e parsing $elementJson');
      }
    }
    return list;
  }

  BulkCeUserDetailsModel copyWith({
    int? userId,
    String? userName,
    String? fullName,
    String? address,
    int? mappedAtm,
    int? assignedAtms,
    int? remainingAtms,
    String? city,
    String? profilePic,
    List<UnMappedAtmModel>? atmList,
  }) {
    return BulkCeUserDetailsModel(
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      fullName: fullName ?? this.fullName,
      address: address ?? this.address,
      mappedAtm: mappedAtm ?? this.mappedAtm,
      assignedAtms: assignedAtms ?? this.assignedAtms,
      remainingAtms: remainingAtms ?? this.remainingAtms,
      city: city ?? this.city,
      profilePic: profilePic ?? this.profilePic,
      atmList: ValueNotifier(atmList ?? this.atmList?.value ?? []),
    );
  }

  factory BulkCeUserDetailsModel.fromJson(Map<String, dynamic> json) => _$BulkCeUserDetailsModelFromJson(json);

  Map<String, dynamic> toJson() => _$BulkCeUserDetailsModelToJson(this);
}
