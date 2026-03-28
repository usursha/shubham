import 'package:equatable/equatable.dart';

abstract class ConnectivityEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class ConnectivityChanged extends ConnectivityEvent {
  final bool isOnline;

  ConnectivityChanged(this.isOnline);

  @override
  List<Object?> get props => [isOnline];
}
