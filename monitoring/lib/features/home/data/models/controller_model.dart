import 'dart:convert';

class ControllerModel {
  final String controllerName;
  final String userName;
  final String callCount;
  final String avgTimeTaken;
  final String maxTimeTaken;

  ControllerModel({
    required this.controllerName,
    required this.userName,
    required this.callCount,
    required this.avgTimeTaken,
    required this.maxTimeTaken,
  });

  ControllerModel copyWith({
    String? controllerName,
    String? userName,
    String? callCount,
    String? avgTimeTaken,
    String? maxTimeTaken,
  }) =>
      ControllerModel(
        controllerName: controllerName ?? this.controllerName,
        userName: userName ?? this.userName,
        callCount: callCount ?? this.callCount,
        avgTimeTaken: avgTimeTaken ?? this.avgTimeTaken,
        maxTimeTaken: maxTimeTaken ?? this.maxTimeTaken,
      );

  factory ControllerModel.fromRawJson(String str) =>
      ControllerModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  static List<ControllerModel> fromList(List<dynamic> jsonList) {
    final list = <ControllerModel>[];
    for (final elementJson in jsonList) {
      try {
        final obj =
            ControllerModel.fromJson(elementJson as Map<String, dynamic>);
        list.add(obj);
      } catch (e) {
        print('error $e parsing $elementJson');
      }
    }
    return list;
  }

  factory ControllerModel.fromJson(Map<String, dynamic> json) =>
      ControllerModel(
        controllerName: json["controllerName"] ?? '',
        userName: json["userName"] ?? '',
        callCount: json["callCount"] ?? '',
        avgTimeTaken: json["avgTimeTaken"] ?? '',
        maxTimeTaken: json["maxTimeTaken"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "controllerName": controllerName,
        "userName": userName,
        "callCount": callCount,
        "avgTimeTaken": avgTimeTaken,
        "maxTimeTaken": maxTimeTaken,
      };
}
