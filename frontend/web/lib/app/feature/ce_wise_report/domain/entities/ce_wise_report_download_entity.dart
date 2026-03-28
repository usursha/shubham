import 'package:equatable/equatable.dart';

class CeWiseReportDownloadEntity extends Equatable {
  final String downloadLink;

  const CeWiseReportDownloadEntity({required this.downloadLink});

  @override
  List<Object?> get props => [downloadLink];
}
