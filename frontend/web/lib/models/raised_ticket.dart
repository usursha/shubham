class RaisedTicketData {
  final int srNo;
  final int breakdown;
  final int service;
  final int updated;
  final int total;

  RaisedTicketData(
      {required this.srNo,
      required this.breakdown,
      required this.service,
      required this.updated,
      required this.total});

  factory RaisedTicketData.fromJson(Map<String, dynamic> json) {
    return RaisedTicketData(
        srNo: json['sr_no'] ?? 0,
        breakdown: json['breakdown'] ?? 0,
        service: json['service'] ?? 0,
        updated: json['updated'] ?? 0,
        total: json['total'] ?? 0);
  }
}
