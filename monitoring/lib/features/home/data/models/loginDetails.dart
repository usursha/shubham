import 'dart:convert';

import 'package:monitoring/common_libs.dart';
import 'package:monitoring/features/home/presentation/widgets/build_legend_item.dart';
import 'package:monitoring/features/home/presentation/widgets/total_ce_login_chart.dart';
import 'package:monitoring/utils/extensions/dynmaic_extensions.dart';

class LoginDetails {
  final int totalUsers;
  final List<UserData> userData;

  LoginDetails({
    required this.totalUsers,
    required this.userData,
  });

  LoginDetails copyWith({
    int? totalUsers,
    List<UserData>? userData,
  }) =>
      LoginDetails(
        totalUsers: totalUsers ?? this.totalUsers,
        userData: userData ?? this.userData,
      );

  List<AppPieChartSectionData> get sectionList {
    List<AppPieChartSectionData> list = [];
    for (int i = 0; i < userData.length; i++) {
      var isActive = AppPieChartSectionData(
        value: userData[i].loggedIn.toDouble(),
        color: Colors.green,
      );
      var isInactive = AppPieChartSectionData(
        value: userData[i].inActiveUsers.toDouble(),
        color: Colors.red,
      );
      list.add(isActive);
      list.add(isInactive);
    }
    return list;
  }

  List<BuildLegendItem> get legends {
    List<BuildLegendItem> list = [];
    for (int i = 0; i < userData.length; i++) {
      var isActive = BuildLegendItem(Colors.green, userData[i].loggedIn,
          "${userData[i].designation} Active Users");

      var isInactive = BuildLegendItem(Colors.red, userData[i].inActiveUsers,
          "${userData[i].designation} Inactive Users");

      list.add(isActive);
      list.add(isInactive);
    }
    return list;
  }

  factory LoginDetails.fromRawJson(String str) =>
      LoginDetails.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory LoginDetails.fromJson(Map<String, dynamic> json) => LoginDetails(
        totalUsers: json["totalUsers"] ?? '',
        userData: json["userData"] == null
            ? []
            : List<UserData>.from(
                json["userData"].map((x) => UserData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "totalUsers": totalUsers,
        "userData": List<dynamic>.from(userData.map((x) => x.toJson())),
      };
}

class UserData {
  final String designation;
  final int loggedIn;
  final int total;

  UserData({
    required this.designation,
    required this.loggedIn,
    required this.total,
  });

  int get inActiveUsers => total - loggedIn;

  UserData copyWith({
    String? designation,
    int? loggedIn,
    int? total,
  }) =>
      UserData(
        designation: designation ?? this.designation,
        loggedIn: loggedIn ?? this.loggedIn,
        total: total ?? this.total,
      );

  factory UserData.fromRawJson(String str) =>
      UserData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory UserData.fromJson(Map<String, dynamic> json) => UserData(
        designation: json["designation"] ?? '',
        loggedIn: json["loggedIn"] ?? -1,
        total: json["total"] ?? -1,
      );

  Map<String, dynamic> toJson() => {
        "designation": designation,
        "loggedIn": loggedIn,
        "total": total,
      };
}
