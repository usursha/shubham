import 'package:json_annotation/json_annotation.dart';

class NumConverter implements JsonConverter<num, dynamic> {
  const NumConverter();

  @override
  num fromJson(json) {
    if (json == null) return -1;
    if (json is String) return num.tryParse(json) ?? -1;
    if (json is int || json is double) return json;
    if (json is! num) return -1;
    return json;
  }

  @override
  toJson(num object) {
    return object;
  }
}
