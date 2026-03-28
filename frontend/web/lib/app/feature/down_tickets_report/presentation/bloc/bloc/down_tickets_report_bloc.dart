import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ops360/app/feature/down_tickets_report/domain/entities/down_ticket_report.dart';
import 'package:ops360/app/feature/down_tickets_report/domain/entities/down_tickets_report_filter.dart';
import 'package:ops360/app/feature/down_tickets_report/domain/usecases/export_down_tickets_report_uc.dart';
import 'package:ops360/app/feature/down_tickets_report/domain/usecases/get_down_ticket_reports.dart';
import 'package:ops360/app/feature/down_tickets_report/domain/usecases/get_down_tickets_report_filter.dart';
import 'package:ops360/app/feature/down_tickets_report/domain/usecases/get_down_tickets_report_search_data_uc.dart';
import 'package:ops360/app/feature/down_tickets_report/presentation/bloc/model/down_ticket_filter.dart';

part 'down_tickets_report_event.dart';
part 'down_tickets_report_state.dart';
part 'down_tickets_report_bloc.freezed.dart';

class DownTicketsReportBloc
    extends Bloc<DownTicketsReportEvent, DownTicketsReportState> {
  DownTicketsReportBloc({
    required GetDownTicketsReportFilter downTicketsReportFilter,
    required GetDownTicketsReports downTicketsReports,
    required ExportDownTicketsReportUc downTicketsReportUc,
    required GetDownTicketsReportSearchDataUc reportSearchDataUc,
  })  : _downTicketsReportFilter = downTicketsReportFilter,
        _downTicketsReports = downTicketsReports,
        _downTicketsReportUc = downTicketsReportUc,
        _reportSearchDataUc = reportSearchDataUc,
        super(const DownTicketsReportState()) {
    on<_GetFilters>(_onGetFilters);
    on<_GetReports>(_onGetReports);
    on<_UpdateFilterSelection>(_onUpdateFilterSelection);
    on<_ResetFilters>(_onResetFilters);
    on<_ToggleAdvanceSearch>(_onToggleAdvanceSearch);
    on<_ResetPagination>(_onResetPagination);
    on<_ExportReport>(_onExportReport);
    on<_SearchData>(_onSerachData);
  }
  final GetDownTicketsReportFilter _downTicketsReportFilter;
  final GetDownTicketsReports _downTicketsReports;
  final ExportDownTicketsReportUc _downTicketsReportUc;
  final GetDownTicketsReportSearchDataUc _reportSearchDataUc;

  FutureOr<void> _onGetFilters(
      _GetFilters event, Emitter<DownTicketsReportState> emit) async {
    try {
      emit(state.copyWith(filterStatus: BlocStatus.loading));
      final result = await _downTicketsReportFilter(
          params: UseCaseRequestModel(
              body: state.downTicketFiltersSelection.toJsonFilter()));
      result.fold((l) {
        emit(state.copyWith(filterStatus: BlocStatus.error));
      }, (r) {
        emit(state.copyWith(
          filterStatus: BlocStatus.success,
          filters: r,
        ));
      });
      add(const DownTicketsReportEvent.searchData());
    } catch (e) {
      emit(state.copyWith(filterStatus: BlocStatus.error));
    }
  }

  FutureOr<void> _onGetReports(
      _GetReports event, Emitter<DownTicketsReportState> emit) async {
    try {
      emit(state.copyWith(reportStatus: BlocStatus.loading));
      final result = await _downTicketsReports(
          params: UseCaseRequestModel(
              body: state.downTicketFiltersSelection.toJsonData()));
      result.fold((l) {
        emit(state.copyWith(reportStatus: BlocStatus.error));
      }, (r) {
        print("response.body! ${r.data}");
        emit(
          state.copyWith(
            reportStatus: BlocStatus.success,
            reports: r.data,
            totalReportCount: r.totalCounts,
          ),
        );
      });
    } catch (e) {
      print('ERROR ::: FETCHIN BLOC $e');
      emit(state.copyWith(reportStatus: BlocStatus.error));
    }
  }

  FutureOr<void> _onResetFilters(
      _ResetFilters event, Emitter<DownTicketsReportState> emit) {
    emit(const DownTicketsReportState());
  }

  FutureOr<void> _onUpdateFilterSelection(
      _UpdateFilterSelection event, Emitter<DownTicketsReportState> emit) {
    emit(state.copyWith(
      downTicketFiltersSelection: event.selections,
    ));
    print('State update collection :: ${state.downTicketFiltersSelection}');
    print(
        'COUNT ::: ${state.downTicketFiltersSelection.getAdvanceSearchCount}');
    if (event.callEvent) {
      add(const DownTicketsReportEvent.getFilters());
    }
  }

  FutureOr<void> _onToggleAdvanceSearch(
      _ToggleAdvanceSearch event, Emitter<DownTicketsReportState> emit) {
    emit(state.copyWith(
      isAdvanceSearchEnabled: event.value,
      reports: [],
      exportFile: null,
      exportStatus: BlocStatus.initial,
      reportStatus: BlocStatus.initial,
      filterStatus: BlocStatus.initial,
      totalReportCount: null,
    ));
  }

  FutureOr<void> _onResetPagination(
      _ResetPagination event, Emitter<DownTicketsReportState> emit) {
    emit(state.copyWith(
      downTicketFiltersSelection:
          state.downTicketFiltersSelection.copyWith(pageIndex: 1, pageSize: 10),
    ));
  }

  FutureOr<void> _onExportReport(
      _ExportReport event, Emitter<DownTicketsReportState> emit) async {
    try {
      emit(state.copyWith(
          exportStatus: BlocStatus.loading, reportType: event.reportFormat));
      final result = await _downTicketsReportUc(
          params: UseCaseRequestModel(query: {
        "format": event.reportFormat.name,
      }, body: state.downTicketFiltersSelection.toExportReportData()));
      result.fold((l) {
        emit(state.copyWith(exportStatus: BlocStatus.error));
      }, (r) {
        emit(
          state.copyWith(
            exportStatus: BlocStatus.success,
            exportFile: r,
          ),
        );
      });
    } catch (e) {
      print('ERROR ::: FETCHIN BLOC $e');
      emit(state.copyWith(exportStatus: BlocStatus.error));
    }
  }

  FutureOr<void> _onSerachData(
      _SearchData event, Emitter<DownTicketsReportState> emit) async {
    try {
      emit(state.copyWith(searchStatus: BlocStatus.loading));
      final result = await _reportSearchDataUc(
          params: UseCaseRequestModel(
              body: state.downTicketFiltersSelection.toSearchData()));
      result.fold((l) {
        emit(state.copyWith(searchStatus: BlocStatus.error));
      }, (r) {
        emit(
          state.copyWith(
            searchStatus: BlocStatus.success,
            searchList: r,
          ),
        );
      });
    } catch (e) {
      print('ERROR ::: FETCHIN BLOC $e');
      emit(state.copyWith(searchStatus: BlocStatus.error));
    }
  }
}
