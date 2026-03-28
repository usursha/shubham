import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/atm_details/domain/entities/ticket_filter.dart';

class NotificationFilters extends Equatable {
  final List<SortOption> sortOptions;
  final List<CreationDateOption> creationDateOptions;

  const NotificationFilters({required this.sortOptions, required this.creationDateOptions});

  @override
  List<Object?> get props => [sortOptions, creationDateOptions];
}
