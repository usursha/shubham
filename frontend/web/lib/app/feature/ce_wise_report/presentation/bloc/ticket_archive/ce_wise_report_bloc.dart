import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/bloc_helpers/state_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/enums/toast_type_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/models/dropdown_model.dart';
import 'package:flutter_framework/app/feature/toast_message_wrapper/toast_message_wrapper.dart';
import 'package:ops360/app/feature/ce_wise_report/data/models/ce_wise_report_data_request_model.dart';
import 'package:ops360/app/feature/ce_wise_report/data/models/ce_wise_report_export_request_model.dart';
import 'package:ops360/app/feature/ce_wise_report/domain/entities/ce_wise_report_data_entity.dart';
import 'package:ops360/app/feature/ce_wise_report/domain/entities/ce_wise_report_date_entity.dart';
import 'package:ops360/app/feature/ce_wise_report/domain/entities/ce_wise_report_download_entity.dart';
import 'package:ops360/app/feature/ce_wise_report/domain/entities/ce_wise_report_filter_entity.dart';
import 'package:ops360/app/feature/ce_wise_report/domain/entities/ce_wise_report_search_entity.dart';
import 'package:ops360/app/feature/ce_wise_report/domain/use_cases/ce_wise_report_data_uc.dart';
import 'package:ops360/app/feature/ce_wise_report/domain/use_cases/ce_wise_report_date_uc.dart';
import 'package:ops360/app/feature/ce_wise_report/domain/use_cases/ce_wise_report_download_data_uc.dart';
import 'package:ops360/app/feature/ce_wise_report/domain/use_cases/ce_wise_report_export_uc.dart';
import 'package:ops360/app/feature/ce_wise_report/domain/use_cases/ce_wise_report_filter_uc.dart';
import 'package:ops360/app/feature/ce_wise_report/domain/use_cases/ce_wise_report_search_data_uc.dart';
import 'package:ops360/commons/download_file/download_file.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

part 'ce_wise_report_event.dart';
part 'ce_wise_report_state.dart';

class CeWiseReportBloc extends Bloc<CeWiseReportEvent, CeWiseReportState> {
  final CeWiseReportDataUc ceWiseReportDataUC;
  final CeWiseReportDateUc ceWiseReportDateUC;
  final CeWiseReportFilterUc ceWiseReportFilterUC;
  final CeWiseReportExportUc ceWiseReportExportUc;
  final CeWiseReportSearchDataUc ceWiseReportSearchDataUc;
  final CeWiseReportDownloadDataUc ceWiseReportDownloadDataUc;

  CeWiseReportBloc(
      {required this.ceWiseReportDataUC,
      required this.ceWiseReportFilterUC,
      required this.ceWiseReportDateUC,
      required this.ceWiseReportSearchDataUc,
      required this.ceWiseReportDownloadDataUc,
      required this.ceWiseReportExportUc})
      : super(const CeWiseReportState(status: BlocStatus.initial)) {
    on<LoadFilterDataEvent>((loadFilterDataEvent));
    on<GenerateCeWiseReport>((generateCeWiseReport));
    on<LoadSearchDataReport>((loadSearchDataReport));
    on<LoadCeWiseReportSearchDateEvent>((loadCeWiseReportDateEvent));
    on<ResetCeWiseReportFormEvent>((resetCeWiseReportFormEvent));
    on<AdvanceSearchClickEvent>((advanceSearchClickEvent));
    on<PerPageChangeEvent>((perPageChangeEvent));
    on<ExportCeWiseReport>((exportCeWiseReport));
    on<DownloadCeWiseReportEvent>((downloadCeWiseReport));
  }
  ValueNotifier<PickerDateRange?> dateRange = ValueNotifier(null);
  final ValueNotifier<String?> selectedMTDUptimeRange = ValueNotifier(null);
  final ValueNotifier<String?> selectedCE = ValueNotifier(null);
  final ValueNotifier<String?> selectedUptimeTarget = ValueNotifier(null);
  final ValueNotifier<String?> selectedMTDTnxTarget = ValueNotifier(null);
  final ValueNotifier<String?> selectedMTDTnxTargetArchive = ValueNotifier(null);

  void advanceSearchClickEvent(
    AdvanceSearchClickEvent event,
    Emitter<CeWiseReportState> emit,
  ) async {
    try {
      emit.call(state.copyWith(isAdvanceSearch: !state.isAdvanceSearch));
    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void perPageChangeEvent(
    PerPageChangeEvent event,
    Emitter<CeWiseReportState> emit,
  ) async {
    try {
      emit.call(state.copyWith(perPageRecords: event.perPage, pageNumber: event.pageNumber));
      add(GenerateCeWiseReport(context: event.context, pageNumber: event.pageNumber, searchTerms: event.searchTerms));
    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void resetCeWiseReportFormEvent(
    ResetCeWiseReportFormEvent event,
    Emitter<CeWiseReportState> emit,
  ) async {
    try {
      selectedMTDUptimeRange.value = null;
      selectedCE.value = null;
      selectedUptimeTarget.value = null;
      selectedMTDTnxTargetArchive.value = null;
      selectedCE.value = null;
      dateRange.value = null;
      emit.call(state.copyWith(
          bulkGenerateStatus: BlocStatus.initial,
          isAdvanceSearch: false,
          dateStatus: BlocStatus.initial,
          reportGenerateStatus: BlocStatus.initial,
          searchStatus: BlocStatus.initial));
      add(const LoadFilterDataEvent());
    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void generateCeWiseReport(
    GenerateCeWiseReport event,
    Emitter<CeWiseReportState> emit,
  ) async {
    try {
      if (dateRange.value == null) {
        ToastMessage.toastMessage(
            context: event.context,
            toastWrapperType: ToastWrapperType.danger,
            toastPosition: ToastPosition.top,
            title: "Alert",
            subTitle: "Please Select Date Range",
            action: () {
              Navigator.pop(event.context);
            });
      } else {
        emit.call(state.copyWith(reportGenerateStatus: BlocStatus.loading));
        var response = await ceWiseReportDataUC.call(
            params: UseCaseRequestModel(
                body: ceWiseReportDataRequestModelToJson(CeWiseReportDataRequestModel(
                    startdate: dateRange.value!.startDate.toString(),
                    enddate: dateRange.value!.endDate.toString(),
                    uptimeAchievedRange: selectedMTDUptimeRange.value ?? "",
                    uptimeTargetRange: selectedUptimeTarget.value ?? "",
                    txnAchievedRange: selectedMTDTnxTargetArchive.value ?? "",
                    txnTargetRange: selectedMTDTnxTarget.value ?? "",
                    pageNumber: event.pageNumber.toString(),
                    searchkey: event.searchTerms,
                    pageSize: state.perPageRecords.toString()))));

        response.fold(
          (fail) => emit.call(
            state.copyWith(
              reportGenerateStatus: BlocStatus.error,
              errorMsg: fail.message,
            ),
          ),
          (res) {
            emit.call(state.copyWith(
              isAdvanceSearch: false,
              bulkGenerateStatus: BlocStatus.initial,
              pageNumber: event.pageNumber,
              reportGenerateStatus: BlocStatus.success,
              ceWiseReportDataEntity: res,
            ));
          },
        );
      }
    } catch (e) {
      state.copyWith(reportGenerateStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void loadSearchDataReport(
    LoadSearchDataReport event,
    Emitter<CeWiseReportState> emit,
  ) async {
    try {
      emit.call(state.copyWith(searchStatus: BlocStatus.loading));
      var response = await ceWiseReportSearchDataUc.call(
          params: UseCaseRequestModel(
              body: ceWiseReportDataRequestModelToJson(CeWiseReportDataRequestModel(
                  startdate: dateRange.value!.startDate.toString(),
                  enddate: dateRange.value!.endDate.toString(),
                  uptimeAchievedRange: selectedMTDUptimeRange.value ?? "",
                  uptimeTargetRange: selectedUptimeTarget.value ?? "",
                  txnAchievedRange: selectedMTDTnxTargetArchive.value ?? "",
                  txnTargetRange: selectedMTDTnxTarget.value ?? "",
                  pageNumber: event.pageNumber.toString(),
                  searchkey: event.searchTerms,
                  pageSize: state.perPageRecords.toString()))));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            searchStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          emit.call(state.copyWith(
            isAdvanceSearch: false,
            searchStatus: BlocStatus.success,
            searchList: res.searchList,
            ceWiseReportSearchEntity: res,
          ));
          // add(const LoadCeWiseReportSearchDateEvent());
        },
      );
    } catch (e) {
      state.copyWith(searchStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void exportCeWiseReport(
    ExportCeWiseReport event,
    Emitter<CeWiseReportState> emit,
  ) async {
    try {
      if (dateRange.value == null) {
        ToastMessage.toastMessage(
            context: event.context,
            toastWrapperType: ToastWrapperType.danger,
            toastPosition: ToastPosition.top,
            title: "Alert",
            subTitle: "Please Select Date Range",
            action: () {
              Navigator.pop(event.context);
            });
      } else {
        emit.call(state.copyWith(bulkGenerateStatus: BlocStatus.loading));
        var response = await ceWiseReportExportUc.call(
            params: UseCaseRequestModel(
                query: {"format": event.format},
                body: ceWiseExportRequestModelToJson(CeWiseExportRequestModel(
                  startDate: dateRange.value!.startDate.toString(),
                  endDate: dateRange.value!.endDate.toString(),
                ))));

        response.fold(
          (fail) => emit.call(
            state.copyWith(
              bulkGenerateStatus: BlocStatus.error,
              errorMsg: fail.message,
            ),
          ),
          (res) {
            emit.call(state.copyWith(
              isAdvanceSearch: false,
              reportGenerateStatus: BlocStatus.initial,
              bulkGenerateStatus: BlocStatus.success,
              downloadLink: res,
            ));
          },
        );
      }
    } catch (e) {
      state.copyWith(bulkGenerateStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void downloadCeWiseReport(
    DownloadCeWiseReportEvent event,
    Emitter<CeWiseReportState> emit,
  ) async {
    try {
      if (dateRange.value == null) {
        ToastMessage.toastMessage(
            context: event.context,
            toastWrapperType: ToastWrapperType.danger,
            toastPosition: ToastPosition.top,
            title: "Alert",
            subTitle: "Please Select Date Range",
            action: () {
              Navigator.pop(event.context);
            });
      } else {
        emit.call(state.copyWith(downloadStatus: BlocStatus.loading));
        var response = await ceWiseReportDownloadDataUc.call(
            params: UseCaseRequestModel(
                body: ceWiseReportDataRequestModelToJson(CeWiseReportDataRequestModel(
                    startdate: dateRange.value!.startDate.toString(),
                    enddate: dateRange.value!.endDate.toString(),
                    uptimeAchievedRange: selectedMTDUptimeRange.value ?? "",
                    uptimeTargetRange: selectedUptimeTarget.value ?? "",
                    txnAchievedRange: selectedMTDTnxTargetArchive.value ?? "",
                    txnTargetRange: selectedMTDTnxTarget.value ?? "",
                    pageNumber: event.pageNumber.toString(),
                    searchkey: event.searchTerms,
                    pageSize: state.perPageRecords.toString()))));

        response.fold(
          (fail) => emit.call(
            state.copyWith(
              downloadStatus: BlocStatus.error,
              errorMsg: fail.message,
            ),
          ),
          (res) {
            emit.call(state.copyWith(
              downloadStatus: BlocStatus.initial,
              ceWiseReportDownloadEntity: res,
            ));
            DownloadFileFromResponse().downLoadFile1(base64Data: res.downloadLink, extension: "Ce_Report${DateTime.now()}.xlsx");
          },
        );
      }
    } catch (e) {
      state.copyWith(downloadStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void loadFilterDataEvent(
    LoadFilterDataEvent event,
    Emitter<CeWiseReportState> emit,
  ) async {
    try {
      emit.call(state.copyWith(status: BlocStatus.loading));

      var response = await ceWiseReportFilterUC.call(params: UseCaseRequestModel());

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            status: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          emit.call(state.copyWith(
            status: BlocStatus.success,
            ceWiseReportFilterEntity: res,
          ));
        },
      );
    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void loadCeWiseReportDateEvent(
    LoadCeWiseReportSearchDateEvent event,
    Emitter<CeWiseReportState> emit,
  ) async {
    try {
      emit.call(state.copyWith(dateStatus: BlocStatus.loading));

      var response = await ceWiseReportDateUC.call(params: UseCaseRequestModel());

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            dateStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          emit.call(state.copyWith(
            dateStatus: BlocStatus.success,
            ceWiseReportDateEntity: res,
          ));
        },
      );
    } catch (e) {
      state.copyWith(dateStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }
}
