import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/ticket_details_page/data/models/ticket_details_gallery_response_model.dart';

class TicketDetailsGalleryEntity extends Equatable {
  final TicketDetailsGalleryResponseModel ticketDetailsGalleryResponseModel;

  const TicketDetailsGalleryEntity(
      {required this.ticketDetailsGalleryResponseModel});

  @override
  List<Object?> get props => [ticketDetailsGalleryResponseModel];
}
