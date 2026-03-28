import 'dart:convert';

import 'package:monitoring/utils/extensions/string_extensions.dart';

class DbSyncModel {
  final String ops360InsertTime;
  final String ops360DateProcessTime;
  final String synergyOpenTime;
  final String synergyCloseTime;
  final String crmLatestTime;
  final String dfsLatestTime;

  DbSyncModel({
    required this.ops360InsertTime,
    required this.ops360DateProcessTime,
    required this.synergyOpenTime,
    required this.synergyCloseTime,
    required this.crmLatestTime,
    required this.dfsLatestTime,
  });

  factory DbSyncModel.fromRawJson(String str) =>
      DbSyncModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DbSyncModel.fromJson(Map<String, dynamic> json) => DbSyncModel(
        ops360InsertTime: json["ops360_insert_time"].toString().formatTime,
        ops360DateProcessTime:
            json["ops360_data_process_time"].toString().formatTime,
        synergyOpenTime: json["synergy_open_time"].toString().formatTime,
        synergyCloseTime: json["synergy_close_time"].toString().formatTime,
        crmLatestTime: json["crm_latest_time"].toString().formatTime,
        dfsLatestTime: json["dfs_latest_time"].toString().formatTime,
      );

  Map<String, dynamic> toJson() => {
        "ops360_insert_time": ops360InsertTime,
        "ops360_data_process_time": ops360DateProcessTime,
        "synergy_open_time": synergyOpenTime,
        "synergy_close_time": synergyCloseTime,
        "crm_latest_time": crmLatestTime,
        "dfs_latest_time": dfsLatestTime,
      };
}
