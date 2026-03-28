import 'dart:convert';

PhotoVideoModel photoVideoModelFromJson(String str) =>
    PhotoVideoModel.fromJson(json.decode(str));

String photoVideoModelToJson(PhotoVideoModel data) =>
    json.encode(data.toJson());

class PhotoVideoModel {
  int id;
  String atmId;
  String ticketNumber;
  String createdDate;
  String createdTime;
  String error;
  String remark;
  String document;

  PhotoVideoModel({
    required this.id,
    required this.atmId,
    required this.ticketNumber,
    required this.createdDate,
    required this.createdTime,
    required this.error,
    required this.remark,
    required this.document,
  });

  factory PhotoVideoModel.fromJson(Map<String, dynamic> json) =>
      PhotoVideoModel(
        id: json["sr"],
        atmId: json["atm_id"],
        ticketNumber: json["ticket_number"],
        createdDate: json["created_date"],
        createdTime: json["created_time"],
        error: json["error"],
        remark: json["remark"],
        document: json["document"],
      );

  Map<String, dynamic> toJson() => {
        "sr": id,
        "atm_id": atmId,
        "ticket_number": ticketNumber,
        "created_date": createdDate,
        "created_time": createdTime,
        "error": error,
        "remark": remark,
        "document": document,
      };
}
