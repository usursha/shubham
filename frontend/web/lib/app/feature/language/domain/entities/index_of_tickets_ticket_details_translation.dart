import 'package:equatable/equatable.dart';

class IndexOfTicketsTicketDetailsTranslation extends Equatable {
  final String subCallTypeFlm;
  final String status;
  final String creationDate;
  final String circle;
  final String ownerSlm;
  final String pincode;
  final String siteLongitude;
  final String ticketAging;
  final String cashLiveDate;
  final String siteLatitude;
  final String state;
  final String filterSort;
  final String ticketType;
  final String district;
  final String imageContainDownloadAllZip;
  final String locationDetailsCity;
  final String subcalltype;
  final String owner;
  final String subcallType;
  final String vendorHcms;
  final String category;

  const IndexOfTicketsTicketDetailsTranslation({
    required this.subCallTypeFlm,
    required this.status,
    required this.creationDate,
    required this.circle,
    required this.ownerSlm,
    required this.pincode,
    required this.siteLongitude,
    required this.ticketAging,
    required this.cashLiveDate,
    required this.siteLatitude,
    required this.state,
    required this.filterSort,
    required this.ticketType,
    required this.district,
    required this.imageContainDownloadAllZip,
    required this.locationDetailsCity,
    required this.subcalltype,
    required this.owner,
    required this.subcallType,
    required this.vendorHcms,
    required this.category,
  });

  @override
  List<Object?> get props => [
        subCallTypeFlm,
        status,
        creationDate,
        circle,
        ownerSlm,
        pincode,
        siteLongitude,
        ticketAging,
        cashLiveDate,
        siteLatitude,
        state,
        filterSort,
        ticketType,
        district,
        imageContainDownloadAllZip,
        locationDetailsCity,
        subcalltype,
        owner,
        subcallType,
        vendorHcms,
        category,
      ];
}
