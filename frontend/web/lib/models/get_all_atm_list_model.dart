class AllAtm {
  List<AllAtmListModel> atmmodel;
  AllAtm({required this.atmmodel});
}

class AllAtmListModel {
  String? atmid;
  String? machineStatus;
  String? bankName;
  String? atmAddress;
  String? grade;
  String? openTickets;
  String? errorCategory;
  String? transactionTrend;
  String? uptimeStatus;
  String? uptimeTrend;
  String? mtdtxnPerformance;
  String? mtduptime;
  String? nameOfChannelExecutive;
  String? nameOfSecondaryChannelExcecutive;
  String? lastVisitedOn;

  AllAtmListModel(
      {this.atmid,
      this.machineStatus,
      this.bankName,
      this.atmAddress,
      this.grade,
      this.openTickets,
      this.errorCategory,
      this.transactionTrend,
      this.uptimeStatus,
      this.uptimeTrend,
      this.mtdtxnPerformance,
      this.mtduptime,
      this.nameOfChannelExecutive,
      this.nameOfSecondaryChannelExcecutive,
      this.lastVisitedOn});

  AllAtmListModel.fromJson(Map<String, dynamic> json) {
    atmid = json['atmid'];
    machineStatus = json['machine_status'];
    bankName = json['bank_name'];
    atmAddress = json['atm_address'];
    grade = json['grade'];
    openTickets = json['openTickets'];
    errorCategory = json['errorCategory'];
    transactionTrend = json['transactionTrend'];
    uptimeStatus = json['uptimeStatus'];
    uptimeTrend = json['uptimeTrend'];
    mtdtxnPerformance = json['mtdtxnPerformance'];
    mtduptime = json['mtduptime'];
    nameOfChannelExecutive = json['nameOfChannelExecutive'];
    nameOfSecondaryChannelExcecutive = json['nameOfSecondaryChannelExcecutive'];
    lastVisitedOn = json['lastVisitedOn'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['atmid'] = this.atmid;
    data['machine_status'] = this.machineStatus;
    data['bank_name'] = this.bankName;
    data['atm_address'] = this.atmAddress;
    data['grade'] = this.grade;
    data['openTickets'] = this.openTickets;
    data['errorCategory'] = this.errorCategory;
    data['transactionTrend'] = this.transactionTrend;
    data['uptimeStatus'] = this.uptimeStatus;
    data['uptimeTrend'] = this.uptimeTrend;
    data['mtdtxnPerformance'] = this.mtdtxnPerformance;
    data['mtduptime'] = this.mtduptime;
    data['nameOfChannelExecutive'] = this.nameOfChannelExecutive;
    data['nameOfSecondaryChannelExcecutive'] =
        this.nameOfSecondaryChannelExcecutive;
    data['lastVisitedOn'] = this.lastVisitedOn;
    return data;
  }
}
