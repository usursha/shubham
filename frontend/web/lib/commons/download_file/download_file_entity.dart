import 'package:equatable/equatable.dart';

class DownloadFileEntity extends Equatable{

  final String downloadData;

  const DownloadFileEntity({required this.downloadData});

  @override
  List<Object?> get props => [downloadData];

}