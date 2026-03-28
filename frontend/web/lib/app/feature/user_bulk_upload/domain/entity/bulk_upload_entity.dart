import 'package:equatable/equatable.dart';

class BulkUserUploadEntity extends Equatable {
  final String data;

  const BulkUserUploadEntity({required this.data});

  @override
  List<Object?> get props => [data];
}
