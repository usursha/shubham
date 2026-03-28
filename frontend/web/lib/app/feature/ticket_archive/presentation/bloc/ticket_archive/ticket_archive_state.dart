part of 'ticket_archive_bloc.dart';

class TicketArchiveState extends StateWrapper {
  final TicketArchiveEntity? ticketArchiveEntity;
  final BlocStatus downloadStatus;
  final TicketArchiveDownloadEntity? ticketArchiveDownloadEntity;

  const TicketArchiveState({
    super.status = BlocStatus.initial,
    this.downloadStatus = BlocStatus.initial,
    super.errorMsg = '',
    this.ticketArchiveEntity,
    this.ticketArchiveDownloadEntity,
  });

  @override
  List<Object?> get props => [
        status,
        errorMsg,
        ticketArchiveEntity,
        ticketArchiveDownloadEntity,
        downloadStatus
      ];

  TicketArchiveState copyWith({
    BlocStatus? status,
    BlocStatus? downloadStatus,
    String? errorMsg,
    int? selectedTab,
    DropdownModel? selectedBank,
    TicketArchiveEntity? ticketArchiveEntity,
    TicketArchiveDownloadEntity? ticketArchiveDownloadEntity,
  }) {
    return TicketArchiveState(
      status: status ?? super.status,
      downloadStatus: downloadStatus ?? this.downloadStatus,
      errorMsg: errorMsg ?? '',
      ticketArchiveEntity: ticketArchiveEntity ?? this.ticketArchiveEntity,
      ticketArchiveDownloadEntity:
          ticketArchiveDownloadEntity ?? this.ticketArchiveDownloadEntity,
    );
  }
}
