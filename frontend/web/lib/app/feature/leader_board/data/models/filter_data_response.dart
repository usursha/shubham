// To parse this JSON data, do
//
//     final filterDataResponse = filterDataResponseFromJson(jsonString);

import 'dart:convert';

FilterDataResponse filterDataResponseFromJson(String str) => FilterDataResponse.fromJson(json.decode(str));

String filterDataResponseToJson(FilterDataResponse data) => json.encode(data.toJson());

class FilterDataResponse {
  List<SortFilterList>? sortFilterList;
  TargetRange? targetRange;
  List<CityListElement>? zoneList;
  List<CityListElement>? stateList;
  List<CityListElement>? cityList;

  FilterDataResponse({
    this.sortFilterList,
    this.targetRange,
    this.zoneList,
    this.stateList,
    this.cityList,
  });

  factory FilterDataResponse.fromJson(Map<String, dynamic> json) => FilterDataResponse(
    sortFilterList: json["sortingData"] == null ? [] : List<SortFilterList>.from(json["sortingData"]!.map((x) => SortFilterList.fromJson(x))),
    targetRange: json["minMaxValues"] == null ? null : TargetRange.fromJson(json["minMaxValues"]),
    zoneList: json["zoneList"] == null ? [] : List<CityListElement>.from(json["zoneList"]!.map((x) => CityListElement.fromJson(x))),
    stateList: json["stateList"] == null ? [] : List<CityListElement>.from(json["stateList"]!.map((x) => CityListElement.fromJson(x))),
    cityList: json["cityList"] == null ? [] : List<CityListElement>.from(json["cityList"]!.map((x) => CityListElement.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "sortingData": sortFilterList == null ? [] : List<dynamic>.from(sortFilterList!.map((x) => x.toJson())),
    "minMaxValues": targetRange?.toJson(),
    "zoneList": zoneList == null ? [] : List<dynamic>.from(zoneList!.map((x) => x.toJson())),
    "stateList": stateList == null ? [] : List<dynamic>.from(stateList!.map((x) => x.toJson())),
    "cityList": cityList == null ? [] : List<dynamic>.from(cityList!.map((x) => x.toJson())),
  };
}

class CityListElement {
  String? id;
  String? name;
  String? count;

  CityListElement({
    this.id,
    this.name,
    this.count
  });

  factory CityListElement.fromJson(Map<String, dynamic> json) => CityListElement(
    id: json["id"],
    name: json["name"],
    count: json['count']
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    'count':count
  };
}

class TargetRange {
  int? minAchieved;
  int? maxAchieved;

  TargetRange({
    this.minAchieved,
    this.maxAchieved,
  });

  factory TargetRange.fromJson(Map<String, dynamic> json) => TargetRange(
    minAchieved: json["minAchieved"],
    maxAchieved: json["maxAchieved"],
  );

  Map<String, dynamic> toJson() => {
    "minAchieved": minAchieved,
    "maxAchieved": maxAchieved,
  };
}

class SortFilterList {
  int? sortId;
  String? filterData;

  SortFilterList({
    this.sortId,
    this.filterData,
  });

  factory SortFilterList.fromJson(Map<String, dynamic> json) => SortFilterList(
    sortId: json["sortId"],
    filterData: json["filterData"],
  );

  Map<String, dynamic> toJson() => {
    "sortId": sortId,
    "filterData": filterData,
  };
}
