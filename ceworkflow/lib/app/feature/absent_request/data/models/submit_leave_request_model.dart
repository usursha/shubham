// To parse this JSON data, do
//
//     final submitLeaveRequestModel = submitLeaveRequestModelFromJson(jsonString);

import 'dart:convert';

SubmitLeaveRequestModel submitLeaveRequestModelFromJson(String str) => SubmitLeaveRequestModel.fromJson(json.decode(str));

String submitLeaveRequestModelToJson(SubmitLeaveRequestModel data) => json.encode(data.toJson());

class SubmitLeaveRequestModel {
  int userId;
  int leaveTypeId;
  int reasonId;
  int absenceSlotId;
  String customStartTime;
  String customEndTime;
  String remarks;

  SubmitLeaveRequestModel({
    required this.userId,
    required this.leaveTypeId,
    required this.reasonId,
    required this.absenceSlotId,
    required this.customStartTime,
    required this.customEndTime,
    required this.remarks,
  });

  factory SubmitLeaveRequestModel.fromJson(Map<String, dynamic> json) => SubmitLeaveRequestModel(
        userId: json["userId"],
        leaveTypeId: json["leaveTypeId"],
        reasonId: json["reasonId"],
        absenceSlotId: json["absenceSlotId"],
        customStartTime: json["customStartTime"],
        customEndTime: json["customEndTime"],
        remarks: json["remarks"],
      );

  Map<String, dynamic> toJson() => {
        "userId": userId,
        "leaveTypeId": leaveTypeId,
        "reasonId": reasonId,
        "absenceSlotId": absenceSlotId,
        "customStartTime": customStartTime,
        "customEndTime": customEndTime,
        "remarks": remarks,
      };
}
