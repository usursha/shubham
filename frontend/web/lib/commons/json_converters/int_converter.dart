import 'package:json_annotation/json_annotation.dart';

class IntConverter implements JsonConverter<int, dynamic> {
  const IntConverter();

  @override
  int fromJson(json) {
    if (json == null) return -1;
    if (json is String) return int.tryParse(json) ?? -1;
    if (json is double) return json.toInt();
    if (json is num) return json.toInt();
    if (json is! int) return -1;
    return json;
  }

  @override
  toJson(int object) {
    return object;
  }
}
