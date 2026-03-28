// To parse this JSON data, do
//
//     final lastUpdatedBankDataResponse = lastUpdatedBankDataResponseFromJson(jsonString);

import 'dart:convert';

LastUpdatedBankDataResponse lastUpdatedBankDataResponseFromJson(dynamic str) =>
    LastUpdatedBankDataResponse.fromJson(str);

String lastUpdatedBankDataResponseToJson(LastUpdatedBankDataResponse data) =>
    json.encode(data.toJson());

class LastUpdatedBankDataResponse {
  String? userId;
  String? requestType;
  String? timeStamp;
  String? responseCode;
  String? status;
  String? responseDescription;
  List<Dataum>? data;

  LastUpdatedBankDataResponse({
    this.userId,
    this.requestType,
    this.timeStamp,
    this.responseCode,
    this.status,
    this.responseDescription,
    this.data,
  });

  factory LastUpdatedBankDataResponse.fromJson(Map<String, dynamic> json) =>
      LastUpdatedBankDataResponse(
        userId: json["userId"],
        requestType: json["requestType"],
        timeStamp: json["timeStamp"],
        responseCode: json["responseCode"],
        status: json["status"],
        responseDescription: json["responseDescription"],
        data: json["data"] == null
            ? []
            : List<Dataum>.from(json["data"]!.map((x) => Dataum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "userId": userId,
        "requestType": requestType,
        "timeStamp": timeStamp,
        "responseCode": responseCode,
        "status": status,
        "responseDescription": responseDescription,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class Dataum {
  int? id;
  String? bankName;
  String? date;
  String? time;

  Dataum({
    this.id,
    this.bankName,
    this.date,
    this.time,
  });

  factory Dataum.fromJson(Map<String, dynamic> json) => Dataum(
        id: json["id"],
        bankName: json["bankName"],
        date: json["date"],
        time: json["time"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "bankName": bankName,
        "date": date,
        "time": time,
      };
}
