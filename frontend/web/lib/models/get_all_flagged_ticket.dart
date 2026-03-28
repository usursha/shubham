import 'dart:convert';

AllFlaggedTickeModel allFlaggedTickeModelFromJson(String str) =>
    AllFlaggedTickeModel.fromJson(json.decode(str));

String allFlaggedTickeModelToJson(AllFlaggedTickeModel data) =>
    json.encode(data.toJson());

class AllFlaggedTickeModel {
  int responseCode;
  String message;
  dynamic error;
  dynamic timeStamp;
  List<FlaggedData>? data;

  AllFlaggedTickeModel(
      {required this.responseCode,
      required this.message,
      required this.data,
      required this.error,
      required this.timeStamp});

  factory AllFlaggedTickeModel.fromJson(Map<String, dynamic> json) =>
      AllFlaggedTickeModel(
        responseCode: json["responseCode"],
        message: json["message"],
        error: json['error'],
        timeStamp: json['timeStamp'],
        data: List<FlaggedData>.from(
            json["data"].map((x) => FlaggedData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "responseCode": responseCode,
        "message": message,
        "error": error,
        "timeStamp": timeStamp,
        "data": List<dynamic>.from(data!.map((x) => x.toJson())),
      };

  AllFlaggedTickeModel copy() {
    return AllFlaggedTickeModel(
        responseCode: responseCode,
        message: message,
        data: List.from(data!.map((e) => e.copy()).toList()),
        error: error,
        timeStamp: timeStamp);
  }
}

class FlaggedData {
  String ceUserName;
  int totalCounts;
  List<FlagStatusGroup> flagStatusGroups;

  FlaggedData({
    required this.ceUserName,
    required this.totalCounts,
    required this.flagStatusGroups,
  });

  factory FlaggedData.fromJson(Map<String, dynamic> json) => FlaggedData(
        ceUserName: json["ceUserName"],
        totalCounts: json['totalCounts'],
        flagStatusGroups: List<FlagStatusGroup>.from(
            json["flagStatusGroups"].map((x) => FlagStatusGroup.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "ceUserName": ceUserName,
        "totalCounts": totalCounts,
        "flagStatusGroups":
            List<dynamic>.from(flagStatusGroups.map((x) => x.toJson())),
      };

  FlaggedData copy() {
    return FlaggedData(
      ceUserName: ceUserName,
      flagStatusGroups:
          List.from(flagStatusGroups.map((e) => e.copy()).toList()),
      totalCounts: totalCounts,
    );
  }
}

class FlagStatusGroup {
  String flagStatusInsertTime;
  List<TicketDetail> ticketDetails;

  FlagStatusGroup({
    required this.flagStatusInsertTime,
    required this.ticketDetails,
  });

  factory FlagStatusGroup.fromJson(Map<String, dynamic> json) =>
      FlagStatusGroup(
        flagStatusInsertTime: json["flagStatusInsertTime"],
        ticketDetails: List<TicketDetail>.from(
            json["ticketDetails"].map((x) => TicketDetail.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "flagStatusInsertTime": flagStatusInsertTime,
        "ticketDetails":
            List<dynamic>.from(ticketDetails.map((x) => x.toJson())),
      };

  FlagStatusGroup copy() {
    return FlagStatusGroup(
        flagStatusInsertTime: flagStatusInsertTime,
        ticketDetails: List.from(ticketDetails));
  }
}

class TicketDetail {
  int srNo;
  String ticketNumber;
  String ceUserName;
  String atmId;
  String owner;
  String subcallType;
  String etaDateTime;
  String vendor;
  String eventcode;
  String travelEtaDatetime;
  String? createdTime;
  String downTime;
  String? travelHours;
  String flagStatus;
  String borderColor;
  String fillColor;
  String flagStatusInserttime;

  TicketDetail(
      {required this.srNo,
      required this.ticketNumber,
      required this.ceUserName,
      required this.atmId,
      required this.owner,
      required this.subcallType,
      required this.etaDateTime,
      required this.vendor,
      required this.eventcode,
      required this.travelEtaDatetime,
      required this.createdTime,
      required this.downTime,
      required this.travelHours,
      required this.flagStatus,
      required this.flagStatusInserttime,
      required this.borderColor,
      required this.fillColor});

  factory TicketDetail.fromJson(Map<String, dynamic> json) => TicketDetail(
        srNo: json["srNo"] ?? 0,
        ticketNumber: json["ticketNumber"] ?? "",
        ceUserName: json["ceUserName"] ?? "",
        atmId: json["atmId"] ?? "",
        owner: json["owner"] ?? "",
        subcallType: json["subcallType"] ?? "",
        etaDateTime: json["etaDateTime"] ?? "",
        vendor: json["vendor"] ?? "",
        eventcode: json["eventcode"] ?? "",
        travelEtaDatetime: json["travelEtaDatetime"] ?? "",
        createdTime: json["createdTime"] ?? "",
        downTime: json["downTime"] ?? "",
        travelHours: json["travelHours"] ?? "",
        flagStatus: json["flagStatus"] ?? "",
        borderColor: json["border"] ?? "",
        fillColor: json["fill"] ?? "",
        flagStatusInserttime: json["flag_status_inserttime"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "srNo": srNo,
        "ticketNumber": ticketNumber,
        "ceUserName": ceUserName,
        "atmId": atmId,
        "owner": owner,
        "subcallType": subcallType,
        "etaDateTime": etaDateTime,
        "vendor": vendor,
        "eventcode": eventcode,
        "travelEtaDatetime": travelEtaDatetime,
        "createdTime": createdTime,
        "downTime": downTime,
        "travelHours": travelHours,
        "flagStatus": flagStatus,
        "fill": fillColor,
        "border": borderColor,
        "flag_status_inserttime": flagStatusInserttime,
      };
}
