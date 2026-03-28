// To parse this JSON data, do
//
//     final collectEvents = collectEventsFromJson(jsonString);

import 'dart:convert';

CollectEvents collectEventsFromJson(String str) => CollectEvents.fromJson(json.decode(str));

String collectEventsToJson(CollectEvents data) => json.encode(data.toJson());

class CollectEvents {
  String? journeyId;
  String? userName;
  final String screen;
  final String action;
  String? insertDateTime;
  String? deviceModel;
  String? osVersion;
  // "deviceModel" : "",
  // "osVersion" : ""

  CollectEvents({
    this.journeyId,
    this.userName,
    this.deviceModel,
    this.osVersion,
    required this.screen,
    required this.action,
    this.insertDateTime,
  });

  factory CollectEvents.fromJson(Map<String, dynamic> json) => CollectEvents(
    journeyId: json["journeyId"],
    userName: json["userName"],
    screen: json["screen"],
    action: json["action"],
    deviceModel: json["deviceModel"],
    osVersion: json['osVersion'],
    insertDateTime: json["insertDateTime"],
  );

  Map<String, dynamic> toJson() => {
    "journeyId": journeyId,
    "userName": userName,
    "screen": screen,
    "action": action,
    "insertDateTime": insertDateTime,
    "osVersion": osVersion,
    "deviceModel": deviceModel
  };
}
