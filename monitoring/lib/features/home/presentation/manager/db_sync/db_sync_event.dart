part of 'db_sync_bloc.dart';

sealed class DbSyncEvent extends Equatable {
  const DbSyncEvent();

  @override
  List<Object?> get props => [];
}

class GetOpenTicketProcessEvent extends DbSyncEvent {
  const GetOpenTicketProcessEvent();
}
