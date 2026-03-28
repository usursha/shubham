import '../../domain/entities/report_down_tickets_translation.dart';

class ReportDownTicketsModel extends ReportDownTicketsTranslation {
  const ReportDownTicketsModel({
    required super.callType,
    required super.callStatus,
    required super.warranty,
    required super.locationSiteId,
    required super.callFrom,
    required super.otherAtms,
    required super.categories,
    required super.vendor,
    required super.callTo,
    required super.subcallType,
    required super.address,
    required super.personName,
    required super.callingMode,
    required super.dateAndTime,
  });

  factory ReportDownTicketsModel.fromJson(Map<String, dynamic> json) {
    return ReportDownTicketsModel(
      callType: json["Report-Down-Tickets.Call-type"],
      callStatus: json["Report-Down-Tickets.Call-Status"],
      warranty: json["Report-Down-Tickets.Warranty"],
      locationSiteId: json["Report-Down-Tickets.Location-Site-ID"],
      callFrom: json["Report-Down-Tickets.Call-from"],
      otherAtms: json["Report-Down-Tickets.Other-ATM's"],
      categories: json["Report-Down-Tickets.Categories"],
      vendor: json["Report-Down-Tickets.Vendor"],
      callTo: json["Report-Down-Tickets.Call-to"],
      subcallType: json["Report-Down-Tickets.Subcall-type"],
      address: json["Report-Down-Tickets.Address"],
      personName: json["Report-Down-Tickets.Person-Name"],
      callingMode: json["Report-Down-Tickets.Calling-Mode"],
      dateAndTime: json["Report-Down-Tickets.Date-and-Time"],
    );
  }
}
