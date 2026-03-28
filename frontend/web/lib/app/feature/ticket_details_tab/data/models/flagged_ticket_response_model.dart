// To parse this JSON data, do
//
//     final flaggedTicketResponseModel = flaggedTicketResponseModelFromJson(jsonString);

import 'dart:convert';

FlaggedTicketResponseModel flaggedTicketResponseModelFromJson(String str) =>
    FlaggedTicketResponseModel.fromJson(json.decode(str));

String flaggedTicketResponseModelToJson(FlaggedTicketResponseModel data) =>
    json.encode(data.toJson());

class FlaggedTicketResponseModel {
  dynamic id;
  int flagStatus;

  FlaggedTicketResponseModel({
    required this.id,
    required this.flagStatus,
  });

  factory FlaggedTicketResponseModel.fromJson(Map<String, dynamic> json) =>
      FlaggedTicketResponseModel(
        id: json["id"],
        flagStatus: json["flagStatus"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "flagStatus": flagStatus,
      };
}
