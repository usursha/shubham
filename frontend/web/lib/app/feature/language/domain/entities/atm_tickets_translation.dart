import 'package:equatable/equatable.dart';

class ATMTicketsTranslation extends Equatable {
  final String uptimeStatus;
  final String mtdUptime;

  const ATMTicketsTranslation({
    required this.uptimeStatus,
    required this.mtdUptime,
  });

  @override
  List<Object?> get props => [uptimeStatus, mtdUptime];
}