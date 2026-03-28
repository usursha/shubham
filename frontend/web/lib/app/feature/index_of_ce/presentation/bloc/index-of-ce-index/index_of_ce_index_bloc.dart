import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/bloc_helpers/state_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/index_of_ce/domain/entities/index_of_ce_filters.dart';
import 'package:ops360/app/feature/index_of_ce/domain/usecases/get_ce_filters_uc.dart';
import 'package:ops360/app/feature/index_of_ce/domain/usecases/get_index_of_ces_search_data_uc.dart';
import 'package:ops360/app/feature/index_of_ce/domain/usecases/get_index_of_ces_uc.dart';
import 'package:ops360/app/feature/index_of_ce/domain/usecases/get_transaction_last_updated_datetime_uc.dart';
import 'package:ops360/app/feature/index_of_ce/presentation/bloc/model/ce_index_filter_selections.dart';

import '../../../domain/entities/index_of_ce_response.dart';

part 'index_of_ce_index_state.dart';
part 'index_of_ce_index_events.dart';

class IndexOfCEIndexBloc
    extends Bloc<IndexOfCeIndexEvents, IndexOfCEIndexState> {
  final GetIndexOfCEsUc _getIndexOfCe;
  final GetIndexOfCEsSearchDataUc _cEsSearchDataUc;
  final GetTransactionLastUpdatedDateTimeUc _dateTimeUc;
  final GetIndexOfCEFiltersUc _ceFiltersUc;
  IndexOfCEIndexBloc({
    required GetIndexOfCEsUc getIndexOfCe,
    required GetIndexOfCEsSearchDataUc cEsSearchDataUc,
    required GetTransactionLastUpdatedDateTimeUc dateTimeUc,
    required GetIndexOfCEFiltersUc ceFiltersUc,
  })  : _cEsSearchDataUc = cEsSearchDataUc,
        _getIndexOfCe = getIndexOfCe,
        _dateTimeUc = dateTimeUc,
        _ceFiltersUc = ceFiltersUc,
        super(const IndexOfCEIndexState()) {
    on<GetCES>(_onGetCEs);
    on<GetIndexOfCEsSearchData>(_onGetIndexOfCEsSearchData);
    on<GetTransactionLastUpdatedDateTime>(_onGetTransactionLastUpdatedDateTime);
    on<UpdateFilterSelection>(_onUpdateFilterSelection);
    on<GetFilters>(_onGetFilters);
  }

  FutureOr<void> _onGetCEs(
      GetCES event, Emitter<IndexOfCEIndexState> emit) async {
    emit(state.copyWith(status: BlocStatus.loading));
    final result = await _getIndexOfCe(
        params: UseCaseRequestModel(
            body: state.filterSelection.toJsonWithPagination()));
    result.fold((l) {
      emit(state.copyWith(status: BlocStatus.error, errorMsg: l.message));
    }, (r) {
      emit(state.copyWith(status: BlocStatus.success, data: r));
    });
  }

  FutureOr<void> _onGetIndexOfCEsSearchData(
      GetIndexOfCEsSearchData event, Emitter<IndexOfCEIndexState> emit) async {
    emit(state.copyWith(searchStatus: BlocStatus.loading));
    final result = await _cEsSearchDataUc(
        params: UseCaseRequestModel(
            body: state.filterSelection.toJsonWithoutPagination()));
    result.fold((l) {
      emit(state.copyWith(searchStatus: BlocStatus.error, errorMsg: l.message));
    }, (r) {
      emit(state.copyWith(searchStatus: BlocStatus.success, searchList: r));
    });
  }

  FutureOr<void> _onGetTransactionLastUpdatedDateTime(
      GetTransactionLastUpdatedDateTime event,
      Emitter<IndexOfCEIndexState> emit) async {
    emit(state.copyWith(txnDateTimeStatus: BlocStatus.loading));
    final result = await _dateTimeUc(params: UseCaseRequestModel());
    result.fold((l) {
      emit(state.copyWith(
          txnDateTimeStatus: BlocStatus.error, errorMsg: l.message));
    }, (r) {
      emit(state.copyWith(
        txnDateTimeStatus: BlocStatus.success,
        txnLastUpdateTime: r,
      ));
    });
  }

  FutureOr<void> _onUpdateFilterSelection(
      UpdateFilterSelection event, Emitter<IndexOfCEIndexState> emit) async {
    emit(state.copyWith(filterSelection: event.selection));
  }

  FutureOr<void> _onGetFilters(
      GetFilters event, Emitter<IndexOfCEIndexState> emit) async {
    emit(state.copyWith(filterStatus: BlocStatus.loading));
    final result = await _ceFiltersUc(params: UseCaseRequestModel());
    result.fold((l) {
      emit(state.copyWith(filterStatus: BlocStatus.error, errorMsg: l.message));
    }, (r) {
      emit(state.copyWith(
        filterStatus: BlocStatus.success,
        filters: r,
      ));
    });
  }
}
