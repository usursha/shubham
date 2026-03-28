import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:monitoring/core/common_state.dart';
import 'package:monitoring/features/home/data/models/db_sync_model.dart';
import 'package:monitoring/features/home/domain/use_cases/db_sync_usecase.dart';

part 'db_sync_event.dart';
part 'db_sync_state.dart';

class DbSyncBloc extends Bloc<DbSyncEvent, DbSyncState> {
  final DbSyncUseCase dbSyncUseCase;
  DbSyncBloc({required this.dbSyncUseCase})
      : super(const DbSyncState(status: BlocStatus.initial)) {
    on<DbSyncEvent>((event, emit) {});
    on<GetOpenTicketProcessEvent>(_getOpenTicket);
  }

  Future<void> _getOpenTicket(
    DbSyncEvent event,
    Emitter<DbSyncState> emitter,
  ) async {
    try {
      emitter.call(state.copyWith(status: BlocStatus.loading));

      var response = await dbSyncUseCase.call(params: UseCaseRequestModel());

      response.fold(
        (fail) => emitter.call(
          state.copyWith(
            status: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          emitter.call(state.copyWith(
            status: BlocStatus.success,
            dbSyncModel: res,
          ));
        },
      );
    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }
}
