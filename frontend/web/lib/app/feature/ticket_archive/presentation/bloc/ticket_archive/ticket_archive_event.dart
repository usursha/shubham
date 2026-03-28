part of 'ticket_archive_bloc.dart';

sealed class TicketArchiveEvent extends Equatable {
  const TicketArchiveEvent();

  @override
  List<Object?> get props => [];
}

class LoadDropdownDataEvent extends TicketArchiveEvent {
  const LoadDropdownDataEvent();
}

class TicketArchiveDownloadData extends TicketArchiveEvent {
  final BuildContext context;
  const TicketArchiveDownloadData({required this.context});
}

class ResetFormEvent extends TicketArchiveEvent {
  const ResetFormEvent();
}
