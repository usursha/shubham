import 'dart:convert';

class ControllerRequestModel {
  final String controllerName;
  final String userName;
  final String fromDate;
  final String toDate;

  ControllerRequestModel({
    this.controllerName = '',
    this.userName = '',
    this.fromDate = '',
    this.toDate = '',
  });

  ControllerRequestModel copyWith({
    String? controllerName,
    String? userName,
    String? fromDate,
    String? toDate,
  }) =>
      ControllerRequestModel(
        controllerName: controllerName ?? this.controllerName,
        userName: userName ?? this.userName,
        fromDate: fromDate ?? this.fromDate,
        toDate: toDate ?? this.toDate,
      );

  factory ControllerRequestModel.fromRawJson(String str) =>
      ControllerRequestModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ControllerRequestModel.fromJson(Map<String, dynamic> json) =>
      ControllerRequestModel(
        controllerName: json["controllerName"],
        userName: json["userName"],
        fromDate: json["fromDate"],
        toDate: json["toDate"],
      );

  Map<String, String> toJson() => {
        if (controllerName.isNotEmpty) "controllerName": controllerName,
        if (userName.isNotEmpty) "userName": userName,
        "fromDate": fromDate,
        "toDate": toDate,
      };
}
