// To parse this JSON data, do
//
//     final applyFilterDataRequestModel = applyFilterDataRequestModelFromJson(jsonString);

import 'dart:convert';

ApplyFilterDataRequestModel applyFilterDataRequestModelFromJson(String str) => ApplyFilterDataRequestModel.fromJson(json.decode(str));

String applyFilterDataRequestModelToJson(ApplyFilterDataRequestModel data) => json.encode(data.toJson());

class ApplyFilterDataRequestModel {
  String monthYear;
  String userType;
  String searchKeyword;
  String sortOrder;
  String? zoneList;
  String? stateList;
  String? cityList;
  int pageIndex;
  int pageSize;

  ApplyFilterDataRequestModel({
    required this.monthYear,
    required this.userType,
    required this.searchKeyword,
    required this.sortOrder,
    required this.zoneList,
    required this.stateList,
    required this.cityList,
    required this.pageIndex,
    required this.pageSize,
  });

  factory ApplyFilterDataRequestModel.fromJson(Map<String, dynamic> json) => ApplyFilterDataRequestModel(
    monthYear: json["monthYear"],
    userType: json["userType"],
    searchKeyword: json["searchKeyword"],
    sortOrder: json["sortOrder"],
    zoneList: json["zoneList"],
    stateList: json["stateList"],
    cityList: json["cityList"],
    pageIndex: json["pageIndex"],
    pageSize: json["pageSize"],
  );

  Map<String, dynamic> toJson() => {
    "monthYear": monthYear,
    "userType": userType,
    "searchKeyword": searchKeyword,
    "sortOrder": sortOrder,
    "zoneList": zoneList,
    "stateList": stateList,
    "cityList": cityList,
    "pageIndex": pageIndex,
    "pageSize": pageSize,
  };
}
