// To parse this JSON data, do
//
//     final submitCeMappingRequestModel = submitCeMappingRequestModelFromJson(jsonString);

import 'dart:convert';

SubmitCeMappingRequestModel submitCeMappingRequestModelFromJson(String str) =>
    SubmitCeMappingRequestModel.fromJson(json.decode(str));

String submitCeMappingRequestModelToJson(SubmitCeMappingRequestModel data) =>
    json.encode(data.toJson());

class SubmitCeMappingRequestModel {
  String activeCeUserId;
  String inActiveCeUserId;
  String mapAtmId;

  SubmitCeMappingRequestModel({
    required this.activeCeUserId,
    required this.inActiveCeUserId,
    required this.mapAtmId,
  });

  factory SubmitCeMappingRequestModel.fromJson(Map<String, dynamic> json) =>
      SubmitCeMappingRequestModel(
        activeCeUserId: json["activeCeUserId"],
        inActiveCeUserId: json["inActiveCeUserId"],
        mapAtmId: json["mapAtmId"],
      );

  Map<String, dynamic> toJson() => {
        "activeCeUserId": activeCeUserId,
        "inActiveCeUserId": inActiveCeUserId,
        "mapAtmId": mapAtmId,
      };
}
