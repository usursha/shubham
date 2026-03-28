import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:monitoring/utils/extensions/string_extensions.dart';

class LoginHistory {
  final String designation;
  final Color color;
  final Color maxCountColor;
  final List<History> history;

  LoginHistory({
    required this.designation,
    required this.history,
    required this.color,
    required this.maxCountColor,
  });

  int get highestUserLoginCount =>
      history.reduce((a, b) => a.count > b.count ? a : b).count;

  static List<LoginHistory> fromList(List<dynamic> jsonList) {
    final list = <LoginHistory>[];
    for (final elementJson in jsonList) {
      try {
        final obj = LoginHistory.fromJson(elementJson as Map<String, dynamic>);
        list.add(obj);
      } catch (e, st) {
        print(st);
        print('LoginHistory error $e parsing $elementJson');
      }
    }
    return list;
  }

  LoginHistory copyWith({
    String? designation,
    List<History>? history,
    Color? color,
    Color? maxCountColor,
  }) =>
      LoginHistory(
        designation: designation ?? this.designation,
        history: history ?? this.history,
        color: color ?? this.color,
        maxCountColor: maxCountColor ?? this.maxCountColor,
      );

  factory LoginHistory.fromRawJson(String str) =>
      LoginHistory.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory LoginHistory.fromJson(Map<String, dynamic> json) => LoginHistory(
        designation: json["designation"] ?? '',
        color: (json["color"] as String?).fromHex,
        maxCountColor: (json["max_count_color"] as String?).fromHex,
        history: json["history"] == null
            ? []
            : List<History>.from(json["history"]
                .map((x) => History.fromJson(x as Map<String, dynamic>))),
      );

  Map<String, dynamic> toJson() => {
        "designation": designation,
        "history": List<dynamic>.from(history.map((x) => x.toJson())),
      };
}

class History {
  final String date;
  final int count;
  final List<User> users;

  History({
    required this.date,
    required this.count,
    required this.users,
  });

  History copyWith({
    String? date,
    int? count,
    List<User>? users,
  }) =>
      History(
        date: date ?? this.date,
        count: count ?? this.count,
        users: users ?? this.users,
      );

  factory History.fromRawJson(String str) => History.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory History.fromJson(Map<String, dynamic> json) => History(
        date: json["date"] ?? '',
        count: json["count"] ?? -1,
        users: json["users"] == null
            ? []
            : List<User>.from(json["users"]
                .map((x) => User.fromJson(x as Map<String, dynamic>))),
      );

  Map<String, dynamic> toJson() => {
        "date": date,
        "count": count,
        "users": List<dynamic>.from(users.map((x) => x.toJson())),
      };
}

class User {
  final String id;
  final String name;

  User({
    required this.id,
    required this.name,
  });

  User copyWith({
    String? id,
    String? name,
  }) =>
      User(
        id: id ?? this.id,
        name: name ?? this.name,
      );

  factory User.fromRawJson(String str) => User.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"] ?? '',
        name: json["name"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
      };
}
