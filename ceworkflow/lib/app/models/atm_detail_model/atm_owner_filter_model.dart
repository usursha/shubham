import 'dart:convert';

List<AtmOwnerFilterModel> assignedAtmOwnerFilterFromJson(dynamic str) =>
    List<AtmOwnerFilterModel>.from(
        str.map((x) => AtmOwnerFilterModel.fromJson(x)));

String assignedAtmResponseToJson(List<AtmOwnerFilterModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class AtmOwnerFilterModel {
  String? broadCategory;

  AtmOwnerFilterModel({this.broadCategory});

  factory AtmOwnerFilterModel.fromJson(Map<String,dynamic> json) =>
  AtmOwnerFilterModel(
      broadCategory:json['broadCategory'],
  );

  // AtmOwnerFilterModel.fromJson(Map<String, dynamic> json) {
  //   broadCategory = json['broadCategory'];
  // }

  // Map<String, dynamic> toJson() {
  //   final Map<String, dynamic> data = new Map<String, dynamic>();
  //   data['broadCategory'] = this.broadCategory;
  //   return data;
  // }
  Map<String, dynamic> toJson() {
    return {
      'broadCategory': this.broadCategory,
    };
  }
}
