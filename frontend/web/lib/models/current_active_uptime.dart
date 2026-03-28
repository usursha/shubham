class CurrentUptime {
  final String? upTime;
  final int? atmCount;
  final String? timeStamp;
  CurrentUptime({this.upTime, this.atmCount, this.timeStamp});

  factory CurrentUptime.fromJson(Map<String, dynamic> json) {
    return CurrentUptime(
        upTime: json['uptime'] ?? "",
        atmCount: json['atmCount'] ?? 0,
        timeStamp: json['timestamp'] ?? "");
  }
}
