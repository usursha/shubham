// To parse this JSON data, do
//
//     final assignAtmFilterResponseModel = assignAtmFilterResponseModelFromJson(jsonString);

import 'dart:convert';

AssignAtmFilterResponseModel assignAtmFilterResponseModelFromJson(dynamic str) => AssignAtmFilterResponseModel.fromJson(str);

String assignAtmFilterResponseModelToJson(AssignAtmFilterResponseModel data) => json.encode(data.toJson());

class AssignAtmFilterResponseModel {
  List<AssignedAtmFilterATMData> atmFilters;
  List<AssignedATMFilterBankData> bankFilters;
  List<AssignedATMFilterLocationData> locationName;

  AssignAtmFilterResponseModel({
    required this.atmFilters,
    required this.bankFilters,
    required this.locationName,
  });

  factory AssignAtmFilterResponseModel.fromJson(Map<String, dynamic> json) => AssignAtmFilterResponseModel(
    atmFilters: List<AssignedAtmFilterATMData>.from(json["atmFilters"].map((x) => AssignedAtmFilterATMData.fromJson(x))),
    bankFilters: List<AssignedATMFilterBankData>.from(json["bankFilters"].map((x) => AssignedATMFilterBankData.fromJson(x))),
    locationName: List<AssignedATMFilterLocationData>.from(json["locationName"].map((x) => AssignedATMFilterLocationData.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "atmFilters": List<dynamic>.from(atmFilters.map((x) => x.toJson())),
    "bankFilters": List<dynamic>.from(bankFilters.map((x) => x.toJson())),
    "locationName": List<dynamic>.from(locationName.map((x) => x.toJson())),
  };
}

class AssignedAtmFilterATMData {
  String atmid;

  AssignedAtmFilterATMData({
    required this.atmid,
  });

  factory AssignedAtmFilterATMData.fromJson(Map<String, dynamic> json) => AssignedAtmFilterATMData(
    atmid: json["atmid"],
  );

  Map<String, dynamic> toJson() => {
    "atmid": atmid,
  };
}

class AssignedATMFilterBankData {
  String bank;

  AssignedATMFilterBankData({
    required this.bank,
  });

  factory AssignedATMFilterBankData.fromJson(Map<String, dynamic> json) => AssignedATMFilterBankData(
    bank: json["bank"],
  );

  Map<String, dynamic> toJson() => {
    "bank": bank,
  };
}

class AssignedATMFilterLocationData {
  String locationName;

  AssignedATMFilterLocationData({
    required this.locationName,
  });

  factory AssignedATMFilterLocationData.fromJson(Map<String, dynamic> json) => AssignedATMFilterLocationData(
    locationName: json["locationName"],
  );

  Map<String, dynamic> toJson() => {
    "locationName": locationName,
  };
}
