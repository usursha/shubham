import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/bloc_helpers/state_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/enums/toast_type_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/models/dropdown_model.dart';
import 'package:flutter_framework/app/feature/toast_message_wrapper/toast_message_wrapper.dart';
import 'package:ops360/app/feature/atm_wise_report/data/models/atm_report_filter_model.dart';
import 'package:ops360/app/feature/atm_wise_report/data/models/atm_report_list_model.dart';
import 'package:ops360/app/feature/atm_wise_report/domain/entities/atm_report_bulk_download_entity.dart';
import 'package:ops360/app/feature/atm_wise_report/domain/entities/atm_report_filter_entity.dart';
import 'package:ops360/app/feature/atm_wise_report/domain/entities/atm_report_list_entity.dart';
import 'package:ops360/app/feature/atm_wise_report/domain/entities/atm_report_search_entity.dart';
import 'package:ops360/app/feature/atm_wise_report/domain/use_cases/atm_report_bulkdownload_uc.dart';
import 'package:ops360/app/feature/atm_wise_report/domain/use_cases/atm_report_download_uc.dart';
import 'package:ops360/app/feature/atm_wise_report/domain/use_cases/atm_report_filter_uc.dart';
import 'package:ops360/app/feature/atm_wise_report/domain/use_cases/atm_report_list_uc.dart';
import 'package:ops360/app/feature/atm_wise_report/domain/use_cases/atm_report_search_uc.dart';
import 'package:ops360/commons/download_file/download_file.dart';
import 'package:ops360/commons/extensions/date_extensions.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../../../Utils/Constants/constants.dart';

part 'atm_wise_report_event.dart';
part 'atm_wise_report_state.dart';

class AtmWiseReportBloc extends Bloc<AtmWiseReportEvent, AtmWiseReportState> {
  final AtmReportBulkDownloadUc atmReportBulkDownloadUc;
  final AtmReportFilterUc atmReportFilterUc;
  final AtmReportListUc atmReportListUc;
  final AtmReportSearchUc atmReportSearchUc;
  final AtmReportDownloadUc atmReportDownloadUc;
  AtmWiseReportBloc(
      {required this.atmReportDownloadUc,
      required this.atmReportBulkDownloadUc,
      required this.atmReportFilterUc,
      required this.atmReportListUc,
      required this.atmReportSearchUc})
      : super(const AtmWiseReportState()) {
    on<LoadATMWiseFilterDataEvent>((loadFilterDataEvent));
    on<GenerateATMWiseReport>((generateAtmWiseReportList));
    on<LoadATMWiseSearchDataReport>((loadSearchDataReport));
    on<ResetATMWiseReportFormEvent>((resetATMWiseReportFormEvent));
    on<AdvanceSearchATMWiseClickEvent>((advanceSearchClickEvent));
    on<PerPageChangeATMWiseEvent>((perPageChangeEvent));
    on<GetBulkDataATMWiseReport>((getBulkDataATMWiseReport));
    on<AtmWiseDownloadExcelFileEvent>(downloadExcelFile);
    on<AtmWiseDownloadCsvFileEvent>(downloadCsvFile);
    on<AtmWiseFlatIconButtonStatusEvent>(flatIconButtonStatusEvent);
  }

  /// filter variables
  ValueNotifier<PickerDateRange?> dateRange = ValueNotifier(null);
  final ValueNotifier<String?> selectedMTDUptimeRange = ValueNotifier(null);
  final ValueNotifier<String?> selectedAtmStatus = ValueNotifier(null);
  final ValueNotifier<String?> selectedAtmId = ValueNotifier(null);

  /// advance filter variables
  final ValueNotifier<String?> selectedBankName = ValueNotifier(null);
  final ValueNotifier<String?> selectedPsId = ValueNotifier(null);
  final ValueNotifier<String?> selectedSiteType = ValueNotifier(null);
  final ValueNotifier<String?> selectedCity = ValueNotifier(null);
  final ValueNotifier<DateTime?> selectedLiveDate = ValueNotifier(null);

  final DateRangePickerController dateRangePickerController = DateRangePickerController();
  final DateRangePickerController datePickerController = DateRangePickerController();

  flatIconButtonStatusEvent(AtmWiseFlatIconButtonStatusEvent event, Emitter<AtmWiseReportState> emit) async {
    try {
      emit(state.copyWith(isFloatIcon: event.isFlatIcon));
    } catch (e, st) {
      log("$st");
      emit(state.copyWith(errorMsg: 'Try Again Later'));
    }
  }

  void downloadExcelFile(AtmWiseDownloadExcelFileEvent event, Emitter<AtmWiseReportState> emit) async {
    log("downloadExcelFile data called");
    try {
      emit(state.copyWith(downloadExcelFileStatus: BlocStatus.loading));

      var downloadEntity = AtmReportFilterEntity(
        startDate: (dateRange.value?.startDate ?? DateTime(2025, 1, 11)),
        endDate: (dateRange.value?.endDate ?? DateTime.now()),
        uptimeRange: selectedMTDUptimeRange.value,
        liveDate: selectedLiveDate.value,
        atmId: selectedAtmId.value,
        bankName: selectedBankName.value,
        city: selectedCity.value,
        site: selectedSiteType.value,
        siteId: selectedPsId.value,
        status: selectedAtmStatus.value,
      );

      var response = await atmReportDownloadUc.call(params: UseCaseRequestModel(body: downloadEntity.toRawJson()));

      response.fold(
        (fail) => emit(
          state.copyWith(
            downloadExcelFileStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          print("downloadExcelFile called $res");
          bool result = DownloadFileFromResponse().downLoadFile1(base64Data: res, extension: "Uptime & Transaction Atm Report.xlsx");
          emit(state.copyWith(downloadExcelFileStatus: BlocStatus.success));
        },
      );
    } catch (e, st) {
      log("$st");
      log("Error monthList bloc: $e");
      emit(state.copyWith(downloadExcelFileStatus: BlocStatus.error, errorMsg: 'Try Again Later'));
    }
  }

  void downloadCsvFile(AtmWiseDownloadCsvFileEvent event, Emitter<AtmWiseReportState> emit) async {
    log("downloadCsvFile data called");
    try {
      emit(state.copyWith(downloadCsvFileStatus: BlocStatus.loading));

      var downloadEntity = AtmReportFilterEntity(
        startDate: (dateRange.value?.startDate ?? DateTime(2025, 9, 1)),
        endDate: (dateRange.value?.endDate ?? DateTime.now()),
        uptimeRange: selectedMTDUptimeRange.value,
        liveDate: selectedLiveDate.value,
        atmId: selectedAtmId.value,
        bankName: selectedBankName.value,
        city: selectedCity.value,
        site: selectedSiteType.value,
        siteId: selectedPsId.value,
        status: selectedAtmStatus.value,
      );

      var response = await atmReportDownloadUc.call(params: UseCaseRequestModel(body: downloadEntity.toRawJson()));

      response.fold(
        (fail) => emit(
          state.copyWith(
            downloadCsvFileStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          bool result = DownloadFileFromResponse().downLoadFile1(base64Data: res, extension: "Uptime & Transaction Atm Report.csv");
          emit(state.copyWith(
            downloadCsvFileStatus: BlocStatus.success,
          ));
        },
      );
    } catch (e, st) {
      log("$st");
      log("Error monthList bloc: $e");
      emit(state.copyWith(downloadExcelFileStatus: BlocStatus.error, errorMsg: 'Try Again Later'));
    }
  }

  void advanceSearchClickEvent(
    AdvanceSearchATMWiseClickEvent event,
    Emitter<AtmWiseReportState> emit,
  ) async {
    try {
      emit.call(state.copyWith(isAdvanceSearch: !state.isAdvanceSearch));
    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void perPageChangeEvent(
    PerPageChangeATMWiseEvent event,
    Emitter<AtmWiseReportState> emit,
  ) async {
    try {
      emit.call(state.copyWith(perPageRecords: event.perPage, pageNumber: event.pageNumber));
      add(GenerateATMWiseReport(context: event.context, pageNumber: event.pageNumber, searchTerms: event.searchTerms));
    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void resetATMWiseReportFormEvent(
    ResetATMWiseReportFormEvent event,
    Emitter<AtmWiseReportState> emit,
  ) async {
    try {
      /// clear base options
      dateRange.value = null;
      dateRangePickerController.selectedRange = null;
      selectedMTDUptimeRange.value = null;
      selectedAtmStatus.value = null;
      selectedAtmId.value = null;

      /// clear advance options
      selectedBankName.value = null;
      selectedPsId.value = null;
      selectedSiteType.value = null;
      selectedCity.value = null;
      selectedLiveDate.value = null;
      datePickerController.selectedDate = null;

      print("Date Range ${dateRange.value}");
      emit.call(state.copyWith(
          status: BlocStatus.initial,
          bulkGenerateStatus: BlocStatus.initial,
          isAdvanceSearch: false,
          dateStatus: BlocStatus.initial,
          reportGenerateStatus: BlocStatus.initial,
          searchStatus: BlocStatus.initial));
      add(const LoadATMWiseFilterDataEvent());
    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void generateAtmWiseReportList(
    GenerateATMWiseReport event,
    Emitter<AtmWiseReportState> emit,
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

        var body = AtmReportListEntity(
            startDate: dateRange.value!.startDate!,
            endDate: dateRange.value!.endDate!,
            uptimeRange: selectedMTDUptimeRange.value ?? "",
            liveDate: selectedLiveDate.value,
            atmId: selectedAtmId.value ?? '',
            bankName: selectedBankName.value ?? '',
            city: selectedCity.value ?? '',
            site: selectedSiteType.value ?? '',
            siteId: selectedPsId.value ?? '',
            status: selectedAtmStatus.value ?? '',
            searchkey: event.searchTerms,
            sortBy: '',
            pageNo: event.pageNumber,
            pageSize: state.perPageRecords);

        var response = await atmReportListUc.call(params: UseCaseRequestModel(body: body.toRawJson()));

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
              atmReportListModel: res,
            ));
          },
        );
      }
    } catch (e) {
      state.copyWith(reportGenerateStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void loadSearchDataReport(
    LoadATMWiseSearchDataReport event,
    Emitter<AtmWiseReportState> emit,
  ) async {
    try {
      emit.call(state.copyWith(searchStatus: BlocStatus.loading));

      var body = AtmReportSearchEntity(
        startDate: dateRange.value!.startDate!,
        endDate: dateRange.value!.endDate!,
        uptimeRange: selectedMTDUptimeRange.value,
        liveDate: selectedLiveDate.value,
        atmId: selectedAtmId.value,
        bankName: selectedBankName.value,
        city: selectedCity.value,
        site: selectedSiteType.value,
        siteId: selectedPsId.value,
        status: selectedAtmStatus.value,
        searchkey: event.searchTerms,
        sortBy: '',
      );

      var response = await atmReportSearchUc.call(params: UseCaseRequestModel(body: body.toRawJson()));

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
            searchList: res,
            atmReportSearchList: res,
          ));
          // add(const LoadCeWiseReportSearchDateEvent());
        },
      );
    } catch (e) {
      state.copyWith(searchStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void getBulkDataATMWiseReport(
    GetBulkDataATMWiseReport event,
    Emitter<AtmWiseReportState> emit,
  ) async {
    try {
      if (dateRange.value == null) {
        ToastMessage.toastMessage(
          context: event.context,
          toastWrapperType: ToastWrapperType.danger,
          toastPosition: ToastPosition.top,
          title: "Alert",
          subTitle: "Please Select Date Range",
          action: () {},
        );
      } else {
        emit.call(state.copyWith(bulkGenerateStatus: BlocStatus.loading));
        var response = await atmReportBulkDownloadUc.call(
            params: UseCaseRequestModel(
                query: {"format": event.format},
                body: AtmReportBulkDownloadEntity(
                  startDate: dateRange.value!.startDate.ddMMMyyyy,
                  endDate: dateRange.value!.endDate.ddMMMyyyy,
                  format: event.format,
                ).toRawJson()));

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

  void loadFilterDataEvent(
    LoadATMWiseFilterDataEvent event,
    Emitter<AtmWiseReportState> emit,
  ) async {
    try {
      print("LoadATMWiseFilterDataEvent");
      emit.call(state.copyWith(status: BlocStatus.loading));
      print("after load");

      var filterEntity = AtmReportFilterEntity(
        startDate: (dateRange.value?.startDate ?? DateTime(2025, 9, 1)),
        endDate: (dateRange.value?.endDate ?? DateTime.now()),
        uptimeRange: selectedMTDUptimeRange.value,
        liveDate: selectedLiveDate.value,
        atmId: selectedAtmId.value,
        bankName: selectedBankName.value,
        city: selectedCity.value,
        site: selectedSiteType.value,
        siteId: selectedPsId.value,
        status: selectedAtmStatus.value,
      );

      var response = await atmReportFilterUc.call(params: UseCaseRequestModel(body: filterEntity.toRawJson()));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            status: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          print("Status success $res");
          emit.call(state.copyWith(
            status: BlocStatus.success,
            atmReportFilterModel: res,
          ));
        },
      );
    } catch (e, st) {
      print(st);
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }
}
