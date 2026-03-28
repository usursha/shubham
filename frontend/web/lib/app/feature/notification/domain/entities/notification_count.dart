import 'package:equatable/equatable.dart';

class NotificationCount extends Equatable {
  final int all;
  final int attendance;
  final int tickets;
  final int leaves;

  const NotificationCount({required this.all, required this.attendance, required this.tickets, required this.leaves});
  @override
  List<Object?> get props => [
        all,
        attendance,
        tickets,
        leaves,
      ];
}
