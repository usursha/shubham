import 'package:equatable/equatable.dart';

class ReportDownTicketsTranslation extends Equatable {
  final String callType;
  final String callStatus;
  final String warranty;
  final String locationSiteId;
  final String callFrom;
  final String otherAtms;
  final String categories;
  final String vendor;
  final String callTo;
  final String subcallType;
  final String address;
  final String personName;
  final String callingMode;
  final String dateAndTime;

  const ReportDownTicketsTranslation({
    required this.callType,
    required this.callStatus,
    required this.warranty,
    required this.locationSiteId,
    required this.callFrom,
    required this.otherAtms,
    required this.categories,
    required this.vendor,
    required this.callTo,
    required this.subcallType,
    required this.address,
    required this.personName,
    required this.callingMode,
    required this.dateAndTime,
  });

  @override
  List<Object?> get props => [
        callType,
        callStatus,
        warranty,
        locationSiteId,
        callFrom,
        otherAtms,
        categories,
        vendor,
        callTo,
        subcallType,
        address,
        personName,
        callingMode,
        dateAndTime,
      ];
}
