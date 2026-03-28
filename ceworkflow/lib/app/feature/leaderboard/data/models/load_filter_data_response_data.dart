// To parse this JSON data, do
//
//     final loadFilterDataResponseModel = loadFilterDataResponseModelFromJson(jsonString);

import 'dart:convert';

LoadFilterDataResponseModel loadFilterDataResponseModelFromJson(String str) => LoadFilterDataResponseModel.fromJson(json.decode(str));

String loadFilterDataResponseModelToJson(LoadFilterDataResponseModel data) => json.encode(data.toJson());

class LoadFilterDataResponseModel {
  List<SortDataList> sortDataList;
  List<ZoneDataList> zoneDataList;
  List<StateDtoList> stateDtoList;
  List<CityDataDtoList> cityDataDtoList;

  LoadFilterDataResponseModel({
    required this.sortDataList,
    required this.zoneDataList,
    required this.stateDtoList,
    required this.cityDataDtoList,
  });

  factory LoadFilterDataResponseModel.fromJson(Map<String, dynamic> json) => LoadFilterDataResponseModel(
    sortDataList: List<SortDataList>.from(json["sortingData"].map((x) => SortDataList.fromJson(x))),
    zoneDataList: List<ZoneDataList>.from(json["zoneDataList"].map((x) => ZoneDataList.fromJson(x))),
    stateDtoList: List<StateDtoList>.from(json["stateDtoList"].map((x) => StateDtoList.fromJson(x))),
    cityDataDtoList: List<CityDataDtoList>.from(json["cityDataDtoList"].map((x) => CityDataDtoList.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "sortDataList": List<dynamic>.from(sortDataList.map((x) => x.toJson())),
    "zoneDataList": List<dynamic>.from(zoneDataList.map((x) => x.toJson())),
    "stateDtoList": List<dynamic>.from(stateDtoList.map((x) => x.toJson())),
    "cityDataDtoList": List<dynamic>.from(cityDataDtoList.map((x) => x.toJson())),
  };
}

class CityDataDtoList {
  int? id;
  String? cityData;
  int? userCount;

  CityDataDtoList({
    required this.id,
    required this.cityData,
    required this.userCount,
  });

  factory CityDataDtoList.fromJson(Map<String, dynamic> json) => CityDataDtoList(
    id: json["id"] ?? 0,
    cityData: json["cityData"] ?? "",
    userCount: json["userCount"] ?? 0,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "cityData": cityData,
    "userCount": userCount,
  };
}

class SortDataList {
  int? id;
  String? sortData;

  SortDataList({
    required this.id,
    required this.sortData,
  });

  factory SortDataList.fromJson(Map<String, dynamic> json) => SortDataList(
    id: json["sortId"] ?? 0,
    sortData: json["filterData"] ?? "",
  );

  Map<String, dynamic> toJson() => {
    "sortId": id,
    "filterData": sortData,
  };
}

class StateDtoList {
  int? id;
  String? stateData;
  int? userCount;

  StateDtoList({
    required this.id,
    required this.stateData,
    required this.userCount,
  });

  factory StateDtoList.fromJson(Map<String, dynamic> json) => StateDtoList(
    id: json["id"] ?? 0,
    stateData: json["stateData"] ?? "",
    userCount: json["userCount"] ?? 0,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "stateData": stateData,
    "userCount": userCount,
  };
}

class ZoneDataList {
  int? id;
  String? zoneData;
  int? userCount;

  ZoneDataList({
    required this.id,
    required this.zoneData,
    required this.userCount,
  });

  factory ZoneDataList.fromJson(Map<String, dynamic> json) => ZoneDataList(
    id: json["id"] ?? 0,
    zoneData: json["zoneData"] ?? "",
    userCount: json["userCount"] ?? 0,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "zoneData": zoneData,
    "userCount": userCount,
  };
}
