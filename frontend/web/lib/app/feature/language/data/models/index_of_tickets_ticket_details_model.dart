import '../../domain/entities/index_of_tickets_ticket_details_translation.dart';

class IndexOfTicketsTicketDetailsModel extends IndexOfTicketsTicketDetailsTranslation {
  const IndexOfTicketsTicketDetailsModel({
    required super.subCallTypeFlm,
    required super.status,
    required super.creationDate,
    required super.circle,
    required super.ownerSlm,
    required super.pincode,
    required super.siteLongitude,
    required super.ticketAging,
    required super.cashLiveDate,
    required super.siteLatitude,
    required super.state,
    required super.filterSort,
    required super.ticketType,
    required super.district,
    required super.imageContainDownloadAllZip,
    required super.locationDetailsCity,
    required super.subcalltype,
    required super.owner,
    required super.subcallType,
    required super.vendorHcms,
    required super.category,
  });

  factory IndexOfTicketsTicketDetailsModel.fromJson(Map<String, dynamic> json) {
    return IndexOfTicketsTicketDetailsModel(
      subCallTypeFlm: json["Index-of-Tickets-Ticket-Details.Sub-call-type-FLM"],
      status: json["Index-of-Tickets-Ticket-Details.Status"],
      creationDate: json["Index-of-Tickets-Ticket-Details.Creation-date"],
      circle: json["Index-of-Tickets-Ticket-Details.Circle"],
      ownerSlm: json["Index-of-Tickets-Ticket-Details.Owner-SLM"],
      pincode: json["Index-of-Tickets-Ticket-Details.Pincode"],
      siteLongitude: json["Index-of-Tickets-Ticket-Details.Site-longitude"],
      ticketAging: json["Index-of-Tickets-Ticket-Details.Ticket-aging"],
      cashLiveDate: json["Index-of-Tickets-Ticket-Details.Cash-live-date"],
      siteLatitude: json["Index-of-Tickets-Ticket-Details.Site-latitude"],
      state: json["Index-of-Tickets-Ticket-Details.State"],
      filterSort: json["Index-of-Tickets-Ticket-Details.Filter-Sort"],
      ticketType: json["Index-of-Tickets-Ticket-Details.Ticket-type"],
      district: json["Index-of-Tickets-Ticket-Details.District"],
      imageContainDownloadAllZip: json["Index-of-Tickets-Ticket-Details.Image-contain-Download-all-zip"],
      locationDetailsCity: json["Index-of-Tickets-Ticket-Details.Location-details-City"],
      subcalltype: json["Index-of-Tickets-Ticket-Details.Subcalltype"],
      owner: json["Index-of-Tickets-Ticket-Details.Owner"],
      subcallType: json["Index-of-Tickets-Ticket-Details.subcall-type"],
      vendorHcms: json["Index-of-Tickets-Ticket-Details.Vendor-HCMS"],
      category: json["Index-of-Tickets-Ticket-Details.Category"],
    );
  }
}
