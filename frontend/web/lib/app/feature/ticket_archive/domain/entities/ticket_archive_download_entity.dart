import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/ticket_archive/data/models/ticket_archive_download_response_model.dart';

class TicketArchiveDownloadEntity extends Equatable {
  final String message;
  final DownloadData data;

  const TicketArchiveDownloadEntity({
    required this.message,
    required this.data,
  });

  @override
  List<Object?> get props => [message, data];
}
