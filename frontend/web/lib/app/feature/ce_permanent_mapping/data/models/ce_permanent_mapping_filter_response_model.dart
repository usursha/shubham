// To parse this JSON data, do
//
//     final cePermanentMappingFilterResponseModel = cePermanentMappingFilterResponseModelFromJson(jsonString);

import 'dart:convert';

CePermanentMappingFilterResponseModel cePermanentMappingFilterResponseModelFromJson(String str) =>
    CePermanentMappingFilterResponseModel.fromJson(json.decode(str));

String cePermanentMappingFilterResponseModelToJson(CePermanentMappingFilterResponseModel data) => json.encode(data.toJson());

class CePermanentMappingFilterResponseModel {
  List<CePermanentMappingFilterBank> bankList;
  List<CePermanentMappingFilterCity> cityList;

  CePermanentMappingFilterResponseModel({
    required this.bankList,
    required this.cityList,
  });

  factory CePermanentMappingFilterResponseModel.fromJson(Map<String, dynamic> json) => CePermanentMappingFilterResponseModel(
        bankList: List<CePermanentMappingFilterBank>.from(json["bankList"].map((x) => CePermanentMappingFilterBank.fromJson(x))),
        cityList: List<CePermanentMappingFilterCity>.from(json["cityList"].map((x) => CePermanentMappingFilterCity.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "bankList": List<dynamic>.from(bankList.map((x) => x.toJson())),
        "cityList": List<dynamic>.from(cityList.map((x) => x.toJson())),
      };
}

class CePermanentMappingFilterBank {
  String bankName;
  String count;
  bool isSelected;

  CePermanentMappingFilterBank({
    required this.bankName,
    required this.count,
    required this.isSelected,
  });

  factory CePermanentMappingFilterBank.fromJson(Map<String, dynamic> json) => CePermanentMappingFilterBank(
        bankName: json["bank_name"] ?? "",
        count: json["count"] ?? "",
        isSelected: json["isSelected"] ?? false,
      );

  Map<String, dynamic> toJson() => {
        "bank_name": bankName,
        "count": count,
        "isSelected": isSelected,
      };
}

class CePermanentMappingFilterCity {
  String cityName;
  String count;
  bool isSelected;

  CePermanentMappingFilterCity({
    required this.cityName,
    required this.count,
    required this.isSelected,
  });

  factory CePermanentMappingFilterCity.fromJson(Map<String, dynamic> json) => CePermanentMappingFilterCity(
        cityName: json["city_name"] ?? "",
        count: json["count"] ?? "",
        isSelected: json["isSelected"] ?? false,
      );

  Map<String, dynamic> toJson() => {
        "city_name": cityName,
        "count": count,
        "isSelected": isSelected,
      };
}
