// To parse this JSON data, do
//
//     final manualTicketResponseModel = manualTicketResponseModelFromJson(jsonString);
//
// import 'dart:convert';
//
// ManualTicketResponseModel manualTicketResponseModelFromJson(dynamic str) => ManualTicketResponseModel.fromJson(str);
//
// String manualTicketResponseModelToJson(ManualTicketResponseModel data) => json.encode(data.toJson());
//
// class ManualTicketResponseModel {
//   int responseCode;
//   String message;
//   ManualTicketData data;
//
//   ManualTicketResponseModel({
//     required this.responseCode,
//     required this.message,
//     required this.data,
//   });
//
//   factory ManualTicketResponseModel.fromJson(Map<String, dynamic> json) => ManualTicketResponseModel(
//     responseCode: json["responseCode"],
//     message: json["message"],
//     data: ManualTicketData.fromJson(json["data"]),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "responseCode": responseCode,
//     "message": message,
//     "data": data.toJson(),
//   };
// }
//
// class ManualTicketData {
//   int totalRecords;
//   List<TicketData> ticketData;
//
//   ManualTicketData({
//     required this.totalRecords,
//     required this.ticketData,
//   });
//
//   factory ManualTicketData.fromJson(Map<String, dynamic> json) => ManualTicketData(
//     totalRecords: json["total_records"],
//     ticketData: List<TicketData>.from(json["ticket_data"].map((x) => TicketData.fromJson(x))),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "total_records": totalRecords,
//     "ticket_data": List<dynamic>.from(ticketData.map((x) => x.toJson())),
//   };
// }
//
// class TicketData {
//   String date;
//   List<Ticket> data;
//
//   TicketData({
//     required this.date,
//     required this.data,
//   });
//
//   factory TicketData.fromJson(Map<String, dynamic> json) => TicketData(
//     date: json["date"],
//     data: List<Ticket>.from(json["data"].map((x) => Ticket.fromJson(x))),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "date": date,
//     "data": List<dynamic>.from(data.map((x) => x.toJson())),
//   };
// }
//
// class Ticket {
//   String ticketNumber;
//   String atmId;
//   String status;
//   String userName;
//   String checkerName;
//   String checkerComment;
//   String synergyTicketNo;
//   DateTime timestamp;
//   int offset;
//
//   Ticket({
//     required this.ticketNumber,
//     required this.atmId,
//     required this.status,
//     required this.userName,
//     required this.checkerName,
//     required this.checkerComment,
//     required this.synergyTicketNo,
//     required this.timestamp,
//     required this.offset,
//   });
//
//   factory Ticket.fromJson(Map<String, dynamic> json) => Ticket(
//     ticketNumber: json["ticketNumber"],
//     atmId: json["atmId"],
//     status: json["status"],
//     userName: json["userName"],
//     checkerName: json["checkerName"],
//     checkerComment: json["checkerComment"],
//     synergyTicketNo: json["synergyTicketNo"],
//     timestamp: DateTime.parse(json["timestamp"]),
//     offset: json["offset"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "ticketNumber": ticketNumber,
//     "atmId": atmId,
//     "status": status,
//     "userName": userName,
//     "checkerName": checkerName,
//     "checkerComment": checkerComment,
//     "synergyTicketNo": synergyTicketNo,
//     "timestamp": timestamp.toIso8601String(),
//     "offset": offset,
//   };
// }




// To parse this JSON data, do
//
//     final manualTicketResponseModel = manualTicketResponseModelFromJson(jsonString);

import 'dart:convert';

ManualTicketResponseModel manualTicketResponseModelFromJson(dynamic str) => ManualTicketResponseModel.fromJson(str);

String manualTicketResponseModelToJson(ManualTicketResponseModel data) => json.encode(data.toJson());

class ManualTicketResponseModel {
  int responseCode;
  String message;
  ManualTicketsList data;

  ManualTicketResponseModel({
    required this.responseCode,
    required this.message,
    required this.data,
  });

  factory ManualTicketResponseModel.fromJson(Map<String, dynamic> json) => ManualTicketResponseModel(
    responseCode: json["responseCode"],
    message: json["message"],
    data: ManualTicketsList.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "responseCode": responseCode,
    "message": message,
    "data": data.toJson(),
  };
}

class ManualTicketsList {
  int totalRecords;
  List<TicketParentData> ticketData;

  ManualTicketsList({
    required this.totalRecords,
    required this.ticketData,
  });

  factory ManualTicketsList.fromJson(Map<String, dynamic> json) => ManualTicketsList(
    totalRecords: json["total_records"],
    ticketData: List<TicketParentData>.from(json["ticket_data"].map((x) => TicketParentData.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "total_records": totalRecords,
    "ticket_data": List<dynamic>.from(ticketData.map((x) => x.toJson())),
  };
}

class TicketParentData {
  String date;
  List<TicketData> data;

  TicketParentData({
    required this.date,
    required this.data,
  });

  factory TicketParentData.fromJson(Map<String, dynamic> json) => TicketParentData(
    date: json["date"],
    data: List<TicketData>.from(json["data"].map((x) => TicketData.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "date": date,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class TicketData {
  String atmId;
  String comment;
  String createdBy;
  String createdDate;
  dynamic diagnosis;
  dynamic lastModifiedBy;
  dynamic lastModifiedDate;
  String reason;
  String refNo;
  String status;
  String ticketNumber;
  String username;
  String? checkerName;
  String? checkerTime;
  String? checkerRejectReason;
  String? checkerComment;
  String? crmStatus;
  String? crmTime;

  TicketData({
    required this.atmId,
    required this.comment,
    required this.createdBy,
    required this.createdDate,
    required this.diagnosis,
    required this.lastModifiedBy,
    required this.lastModifiedDate,
    required this.reason,
    required this.refNo,
    required this.status,
    required this.ticketNumber,
    required this.username,
    required this.checkerName,
    required this.checkerTime,
    required this.checkerRejectReason,
    required this.checkerComment,
    required this.crmStatus,
    required this.crmTime,
  });

  factory TicketData.fromJson(Map<String, dynamic> json) => TicketData(
    atmId: json["atmId"] ?? "",
    comment: json["comment"] ?? "",
    createdBy: json["createdBy"] ?? "",
    createdDate: json["createdDate"] ?? "",
    diagnosis: json["diagnosis"] ?? "",
    lastModifiedBy: json["lastModifiedBy"] ?? "",
    lastModifiedDate: json["lastModifiedDate"] ?? "",
    reason: json["reason"] ?? "",
    refNo: json["refNo"] ?? "",
    status: json["status"] ?? "",
    ticketNumber: json["ticketNumber"] ?? "",
    username: json["username"] ?? "",
    checkerName: json["checkerName"] ?? "",
    checkerTime: json["checkerTime"] ?? "",
    checkerRejectReason: json["checkerRejectReason"] ?? "",
    checkerComment: json["checkerComment"] ?? "",
    crmStatus: json["crmStatus"] ?? "",
    crmTime: json["crmTime"] ?? "",
  );

  Map<String, dynamic> toJson() => {
    "atmId": atmId,
    "comment": comment,
    "createdBy": createdBy,
    "createdDate": createdDate,
    "diagnosis": diagnosis,
    "lastModifiedBy": lastModifiedBy,
    "lastModifiedDate": lastModifiedDate,
    "reason": reason,
    "refNo": refNo,
    "status": status,
    "ticketNumber": ticketNumber,
    "username": username,
    "checkerName": checkerName,
    "checkerTime": checkerTime,
    "checkerRejectReason": checkerRejectReason,
    "checkerComment": checkerComment,
    "crmStatus": crmStatus,
    "crmTime": crmTime,
  };
}
