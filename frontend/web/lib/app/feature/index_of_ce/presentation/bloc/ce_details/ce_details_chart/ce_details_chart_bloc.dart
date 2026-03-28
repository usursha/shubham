import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/bloc_helpers/state_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:intl/intl.dart';
import 'package:ops360/app/feature/index_of_ce/domain/entities/ce_atm_transaction_summary.dart';
import 'package:ops360/app/feature/index_of_ce/domain/entities/ce_mtd_uptime.dart';
import 'package:ops360/app/feature/index_of_ce/domain/entities/ce_up_down_count.dart';
import 'package:ops360/app/feature/index_of_ce/domain/usecases/get_atm_txn_summary.dart';
import 'package:ops360/app/feature/index_of_ce/domain/usecases/get_ce_wise_mtd_uptime.dart';

import '../../../../domain/usecases/get_ce_machine_up_down_count.dart';

part 'ce_details_chart_state.dart';
part 'ce_details_chart_event.dart';

class CEDetailsChartBloc extends Bloc<CEDetailsChartEvent, CEDetailsChartState> {
  CEDetailsChartBloc(this._transactionSummaryUc, this._bankListMtdUptimeUc, this._ceMachineUpDownCountUc) : super(const CEDetailsChartState()) {
    on<GetCEATMTransactionSummary>(_onGetCEATMTransactionSummary);
    on<GetCeMtdUptime>(_onGetCeMtdUptime);
    on<GetCEUpDownCount>(_onGetCEUpDownCount);
    on<SelectBank>(_onSelectBank);
    on<SetUserId>(_onSetUserId);
  }

  final GetCEATMTransactionSummaryUc _transactionSummaryUc;
  final GetCEWiseBankListMtdUptimeUc _bankListMtdUptimeUc;
  final GetCEMachineUpDownCountUc _ceMachineUpDownCountUc;

  Future<void> _onSetUserId(
    SetUserId event,
    Emitter<CEDetailsChartState> emit,
  ) async {
    emit(state.copyWith(userId: event.userId));
  }

  Future<void> _onSelectBank(
    SelectBank event,
    Emitter<CEDetailsChartState> emit,
  ) async {
    emit(state.copyWith(selectedBank: event.bank));
  }

  Future<void> _onGetCEATMTransactionSummary(
    GetCEATMTransactionSummary event,
    Emitter<CEDetailsChartState> emit,
  ) async {
    emit(state.copyWith(txnSummaryStatus: BlocStatus.loading));
    final result = await _transactionSummaryUc(
        params: UseCaseRequestModel(
      body: {
        "userType": "CE",
        "userId": state.userId,
        "date": DateFormat('yyyy-MM-dd').format(DateTime.now()),
      },
    ));
    result.fold((l) {
      emit(state.copyWith(
        txnSummaryStatus: BlocStatus.error,
        errorMsg: l.message,
      ));
    }, (r) {
      emit(state.copyWith(txnSummaryStatus: BlocStatus.success, ceatmTransactionSummary: r));
    });
  }

  Future<void> _onGetCeMtdUptime(
    GetCeMtdUptime event,
    Emitter<CEDetailsChartState> emit,
  ) async {
    emit(state.copyWith(bankWiseMTDUptimeStatus: BlocStatus.loading));
    final result = await _bankListMtdUptimeUc(params: UseCaseRequestModel(body: {"ceUserId": state.userId}));
    result.fold((l) {
      emit(state.copyWith(
        bankWiseMTDUptimeStatus: BlocStatus.error,
        errorMsg: l.message,
      ));
    }, (r) {
      emit(state.copyWith(bankWiseMTDUptimeStatus: BlocStatus.success, ceMtdUptime: r));
    });
  }

  Future<void> _onGetCEUpDownCount(
    GetCEUpDownCount event,
    Emitter<CEDetailsChartState> emit,
  ) async {
    emit(state.copyWith(machineDownUpCountStatus: BlocStatus.loading));
    final result = await _ceMachineUpDownCountUc(params: UseCaseRequestModel(body: {"username": state.userId}));
    result.fold((l) {
      emit(state.copyWith(
        machineDownUpCountStatus: BlocStatus.error,
        errorMsg: l.message,
      ));
    }, (r) {
      emit(state.copyWith(machineDownUpCountStatus: BlocStatus.success, ceUpDownCount: r));
    });
  }
}
