import 'package:equatable/equatable.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/bloc_helpers/state_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/index_of_atm_filter_model.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/index_of_atm_list_model.dart';
import 'package:ops360/app/feature/index_of_ce/domain/entities/ce_summary.dart';

import 'package:ops360/app/feature/index_of_ce/domain/usecases/get_ce_atm_search_data.dart';
import 'package:ops360/app/feature/index_of_ce/domain/usecases/get_ce_summary.dart';

import '../../../../../index_of_atm/domain/use_cases/ioa_filter_data_uc.dart';

import '../../../../domain/usecases/get_ce_atm_list.dart';
import '../model/ce_atm_filter_selection.dart';

part 'ce_details_state.dart';
part 'ce_details_event.dart';

class IndexOfCEDetailsBloc extends Bloc<IndexOfCEDetailsEvent, IndexOfCEDetailsState> {
  IndexOfCEDetailsBloc(this._ioaFilterDataUC, this._getCEATMs, this._searchDataUc, this._getCESummaryUc) : super(const IndexOfCEDetailsState()) {
    on<SetCE>(_onSetCE);
    on<GetCEATMFilters>(_onGetCEATMFilters);
    on<UpdateCEATMFilterSelection>(_onUpdateCEATMFilterSelection);
    on<GetCEATMs>(_onGetCEATMs);
    on<GetCEATMSearchData>(_onGetCEATMSearchData);
    on<ResetState>(_onResetState);
    on<GetCESumamry>(_onGetCESumamry);
  }
  final IOAFilterDataUC _ioaFilterDataUC;
  final GetCEATMListUc _getCEATMs;
  final GetCEATMListSearchDataUc _searchDataUc;
  final GetCESummaryUc _getCESummaryUc;

  Future<void> _onSetCE(
    SetCE event,
    Emitter<IndexOfCEDetailsState> emit,
  ) async {
    emit(state.copyWith(filterSelection: state.filterSelection.copyWith(userId: event.userId)));
  }

  Future<void> _onGetCESumamry(
    GetCESumamry event,
    Emitter<IndexOfCEDetailsState> emit,
  ) async {
    emit(state.copyWith(ceSummaryStatus: BlocStatus.loading));
    final result = await _getCESummaryUc(params: UseCaseRequestModel(query: {'name': state.filterSelection.userId ?? ''}));
    result.fold((l) {
      emit(state.copyWith(
        ceSummaryStatus: BlocStatus.error,
        errorMsg: l.message,
      ));
    }, (r) {
      emit(state.copyWith(ceSummaryStatus: BlocStatus.success, ceSummary: r));
    });
  }

  Future<void> _onGetCEATMFilters(
    GetCEATMFilters event,
    Emitter<IndexOfCEDetailsState> emit,
  ) async {
    emit(state.copyWith(filterStatus: BlocStatus.loading));
    final result = await _ioaFilterDataUC(params: UseCaseRequestModel());
    result.fold((l) {
      emit(state.copyWith(
        filterStatus: BlocStatus.error,
        errorMsg: l.message,
      ));
    }, (r) {
      emit(state.copyWith(filterStatus: BlocStatus.success, filters: r));
    });
  }

  Future<void> _onUpdateCEATMFilterSelection(
    UpdateCEATMFilterSelection event,
    Emitter<IndexOfCEDetailsState> emit,
  ) async {
    emit(state.copyWith(filterSelection: event.value));
  }

  Future<void> _onGetCEATMs(
    GetCEATMs event,
    Emitter<IndexOfCEDetailsState> emit,
  ) async {
    emit(state.copyWith(status: BlocStatus.loading, atmList: null));
    final result = await _getCEATMs(params: UseCaseRequestModel(body: state.filterSelection.toJsonWithPagination()));
    result.fold((l) {
      emit(state.copyWith(
        status: BlocStatus.error,
        errorMsg: l.message,
      ));
    }, (r) {
      emit(state.copyWith(status: BlocStatus.success, atmList: r));
    });
  }

  Future<void> _onGetCEATMSearchData(
    GetCEATMSearchData event,
    Emitter<IndexOfCEDetailsState> emit,
  ) async {
    emit(state.copyWith(searchStatus: BlocStatus.loading));
    final result = await _searchDataUc(params: UseCaseRequestModel(body: state.filterSelection.toJsonWithoutPagination()));
    result.fold((l) {
      emit(state.copyWith(
        searchStatus: BlocStatus.error,
        errorMsg: l.message,
      ));
    }, (r) {
      emit(state.copyWith(searchStatus: BlocStatus.success, atmSearchData: r));
    });
  }

  Future<void> _onResetState(
    ResetState event,
    Emitter<IndexOfCEDetailsState> emit,
  ) async {
    emit(const IndexOfCEDetailsState());
  }
}
