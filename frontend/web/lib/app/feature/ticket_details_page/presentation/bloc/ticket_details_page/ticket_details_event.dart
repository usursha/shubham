part of 'ticket_details_bloc.dart';

sealed class TicketDetailsEvent extends Equatable {
  const TicketDetailsEvent();

  @override
  List<Object?> get props => [];
}

class LoadTicketDetailsEvent extends TicketDetailsEvent {
  final String ticketNo;
  final String atmId;
  final bool loadBroadCategory;
  const LoadTicketDetailsEvent(
      {required this.ticketNo,
      required this.atmId,
      this.loadBroadCategory = true});
}

class LoadMtdUptimeDataEvent extends TicketDetailsEvent {
  final String atmId;
  const LoadMtdUptimeDataEvent({required this.atmId});
}

class LoadGalleryDataEvent extends TicketDetailsEvent {
  final String ticketNo;
  const LoadGalleryDataEvent({required this.ticketNo});
}

class LoadAllocationDataEvent extends TicketDetailsEvent {
  final String atmId;
  final String ticketNo;
  const LoadAllocationDataEvent({required this.atmId, required this.ticketNo});
}

class LoadDownTimeDataEvent extends TicketDetailsEvent {
  final String atmId;
  final String ticketNo;
  const LoadDownTimeDataEvent({required this.atmId, required this.ticketNo});
}

class LoadBroadCategoryEvent extends TicketDetailsEvent {
  final String subCallType;
  const LoadBroadCategoryEvent({required this.subCallType});
}

class LoadSubCallTypeEvent extends TicketDetailsEvent {
  const LoadSubCallTypeEvent();
}

class LoadCustomerRemarkEvent extends TicketDetailsEvent {
  const LoadCustomerRemarkEvent();
}

class CommentETAByCmEvent extends TicketDetailsEvent {
  final String atmNo;
  final String ticketNo;
  const CommentETAByCmEvent({
    required this.atmNo,
    required this.ticketNo,
  });
}

class LoadATMLocationDetailsEvent extends TicketDetailsEvent {
  final String atmNo;
  final String ticketNo;
  const LoadATMLocationDetailsEvent(
      {required this.atmNo, required this.ticketNo});
}

class SelectImageEvent extends TicketDetailsEvent {
  final BuildContext context;
  const SelectImageEvent({required this.context});
}

class CaptureImageEvent extends TicketDetailsEvent {
  final BuildContext context;
  const CaptureImageEvent({required this.context});
}

class SelectDateEvent extends TicketDetailsEvent {
  final DateTime date;
  const SelectDateEvent({required this.date});
}

class SelectTimeEvent extends TicketDetailsEvent {
  final TimeOfDay time;
  final BuildContext context;
  const SelectTimeEvent({required this.time, required this.context});
}

class ResetDataEvent extends TicketDetailsEvent {
  const ResetDataEvent();
}

class LoadRemarkHistoryEvent extends TicketDetailsEvent {
  final String atmNo;
  final String ticketNo;
  const LoadRemarkHistoryEvent({required this.atmNo, required this.ticketNo});
}

class AppendRemarkHistoryEvent extends TicketDetailsEvent {
  final String atmNo;
  final String ticketNo;
  const AppendRemarkHistoryEvent({required this.atmNo, required this.ticketNo});
}
