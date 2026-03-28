// To parse this JSON data, do
//
//     final filterDataRequest = filterDataRequestFromJson(jsonString);

import 'dart:convert';

FilterDataRequest filterDataRequestFromJson(String str) => FilterDataRequest.fromJson(json.decode(str));

String filterDataRequestToJson(FilterDataRequest data) => json.encode(data.toJson());

class FilterDataRequest {
  String? zoneList;
  String? stateList;
  String? cityList;
  String? designation;

  FilterDataRequest({
    this.zoneList,
    this.stateList,
    this.cityList,
    this.designation
  });

  factory FilterDataRequest.fromJson(Map<String, dynamic> json) => FilterDataRequest(
    zoneList: json["zoneList"],
    stateList: json["stateList"],
    cityList: json["cityList"],
    designation: json['designation']
  );

  Map<String, dynamic> toJson() => {
    "zoneList": zoneList,
    "stateList": stateList,
    "cityList": cityList,
    'designation': designation
  };
}
