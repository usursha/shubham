class GetMtdDataSingleUser {
  String? lastUpdated;
  String? uptime;
  int? atmCount;
  String? remarks;

  GetMtdDataSingleUser(
      {this.lastUpdated, this.uptime, this.atmCount, this.remarks});

  factory GetMtdDataSingleUser.fromJson(Map<String, dynamic> json) {
    return GetMtdDataSingleUser(
      lastUpdated: json['lastUpdated'] ?? '',
      //uptime: double.parse(json['uptime'].toString()).truncateToDouble() ?? 0,
      uptime: json['uptime'] ?? '0',
      atmCount: json['atmCount'] ?? '',
      remarks: json['remarks'] ?? '',
    );
  }
}
