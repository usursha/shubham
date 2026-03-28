
import 'dart:convert';

List<ATMSubCategoryModel> assignedAtmSubCategoryFromJson(dynamic str) =>
    List<ATMSubCategoryModel>.from(
        str.map((x) => ATMSubCategoryModel.fromJson(x)));

String assignedAtmSubCategoryResponseToJson(List<ATMSubCategoryModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class ATMSubCategoryModel {
  String? subcallype;

  ATMSubCategoryModel({this.subcallype});

  factory ATMSubCategoryModel.fromJson(Map<String,dynamic> json) =>
      ATMSubCategoryModel(
        subcallype:json['subcallype'],
      );
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['subcallype'] = this.subcallype;
    return data;
  }
}