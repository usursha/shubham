class ReportsRequestModel {
  ReportsRequestModel({
    String? username,
    String? reportUser,
    String? startDate,
    String? endDate,
  }) {
    _username = username;
    _reportUser = reportUser;
    _startDate = startDate;
    _endDate = endDate;
  }

  ReportsRequestModel.fromJson(dynamic json) {
    _username = json['username'];
    _reportUser = json['reportUser'];
    _startDate = json['startDate'];
    _endDate = json['endDate'];
  }
  String? _username;
  String? _reportUser;
  String? _startDate;
  String? _endDate;
  ReportsRequestModel copyWith({
    String? username,
    String? reportUser,
    String? startDate,
    String? endDate,
  }) =>
      ReportsRequestModel(
        username: username ?? _username,
        reportUser: reportUser ?? _reportUser,
        startDate: startDate ?? _startDate,
        endDate: endDate ?? _endDate,
      );
  String? get username => _username;
  String? get reportUser => _reportUser;
  String? get startDate => _startDate;
  String? get endDate => _endDate;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['username'] = _username;
    map['reportUser'] = _reportUser;
    map['startDate'] = _startDate;
    map['endDate'] = _endDate;
    return map;
  }
}
