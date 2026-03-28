import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/index_of_ce/domain/entities/ce.dart';

class IndexOfCEIndexResponse extends Equatable {
  final int? id;
  final int totalCount;
  final List<CE> record;

  const IndexOfCEIndexResponse({
    required this.id,
    required this.totalCount,
    required this.record,
  });

  @override
  List<Object?> get props => [id, totalCount, record];
}
