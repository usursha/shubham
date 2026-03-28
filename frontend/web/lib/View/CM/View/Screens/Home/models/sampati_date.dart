import 'dart:convert';

class SampatiDate {
  String dateTime;

  SampatiDate({
    required this.dateTime,
  });

  factory SampatiDate.fromJson(String str) =>
      SampatiDate.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory SampatiDate.fromMap(Map<String, dynamic> json) => SampatiDate(
        dateTime: json["dateTime"] ?? '',
      );

  Map<String, dynamic> toMap() => {
        "dateTime": dateTime,
      };
}
