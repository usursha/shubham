part of 'db_sync_bloc.dart';

class DbSyncState extends CommonState {
  final DbSyncModel? dbSyncModel;

  const DbSyncState({
    super.status = BlocStatus.initial,
    super.errorMsg = '',
    this.dbSyncModel,
  });

  @override
  List<Object?> get props => [status, errorMsg, dbSyncModel];

  DbSyncState copyWith(
      {BlocStatus? status, String? errorMsg, final DbSyncModel? dbSyncModel}) {
    return DbSyncState(
      status: status ?? this.status,
      errorMsg: errorMsg ?? '',
      dbSyncModel: dbSyncModel ?? this.dbSyncModel,
    );
  }
}
