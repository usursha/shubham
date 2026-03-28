import 'dart:convert';

class ApiModel {
  final int srno;
  final String userName;
  final String controllerName;
  final String className;
  final String methodName;
  final String dateOfInsertion;
  final String request;
  final String response;
  final int statusCode;
  final String timeTaken;

  ApiModel({
    required this.srno,
    required this.userName,
    required this.controllerName,
    required this.className,
    required this.methodName,
    required this.dateOfInsertion,
    required this.request,
    required this.response,
    required this.statusCode,
    required this.timeTaken,
  });

  static List<ApiModel> fromList(List<dynamic> jsonList) {
    final list = <ApiModel>[];
    for (final elementJson in jsonList) {
      try {
        final obj = ApiModel.fromJson(elementJson as Map<String, dynamic>);
        list.add(obj);
      } catch (e) {
        print('error $e parsing $elementJson');
      }
    }
    return list;
  }

  ApiModel copyWith({
    int? srno,
    String? userName,
    String? controllerName,
    String? className,
    String? methodName,
    String? dateOfInsertion,
    String? request,
    String? response,
    int? statusCode,
    String? timeTaken,
  }) =>
      ApiModel(
        srno: srno ?? this.srno,
        userName: userName ?? this.userName,
        controllerName: controllerName ?? this.controllerName,
        className: className ?? this.className,
        methodName: methodName ?? this.methodName,
        dateOfInsertion: dateOfInsertion ?? this.dateOfInsertion,
        request: request ?? this.request,
        response: response ?? this.response,
        statusCode: statusCode ?? this.statusCode,
        timeTaken: timeTaken ?? this.timeTaken,
      );

  factory ApiModel.fromRawJson(String str) =>
      ApiModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ApiModel.fromJson(Map<String, dynamic> json) => ApiModel(
        srno: json["srno"] ?? -1,
        userName: json["userName"] ?? '',
        controllerName: json["controllerName"] ?? '',
        className: json["className"] ?? '',
        methodName: json["methodName"] ?? '',
        dateOfInsertion: json["dateOfInsertion"] ?? '',
        request: json["request"] ?? '',
        response: json["response"] ?? '',
        statusCode: json["statusCode"] ?? -1,
        timeTaken: json["timeTaken"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "srno": srno,
        "userName": userName,
        "controllerName": controllerName,
        "className": className,
        "methodName": methodName,
        "dateOfInsertion": dateOfInsertion,
        "request": request,
        "response": response,
        "statusCode": statusCode,
        "timeTaken": timeTaken,
      };
}
