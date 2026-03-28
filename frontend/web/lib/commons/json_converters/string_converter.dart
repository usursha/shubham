import 'package:json_annotation/json_annotation.dart';

class StringConverter implements JsonConverter<String, dynamic> {
  const StringConverter();

  @override
  String fromJson(json) {
    if (json == null) return '';
    if (json is! String) return json.toString();
    if (json.trim().isEmpty) return '';
    return json;
  }

  @override
  toJson(String object) {
    return object;
  }
}
