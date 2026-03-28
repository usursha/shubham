import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_framework/app/core/bloc_helpers/state_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:intl/intl.dart';
import 'package:ops360/Data/Local/shared_preference.dart';
import 'package:ops360/Utils/Constants/constants.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/ce_count_model.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/ioa_target_mtd_model.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/machines_model.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/mtd_uptime_model.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/ticket_raised_model.dart';
import 'package:ops360/app/feature/index_of_atm/domain/entities/ioa_target_mtd_entity.dart';
import 'package:ops360/app/feature/index_of_atm/domain/use_cases/get_ce_count_uc.dart';
import 'package:ops360/app/feature/index_of_atm/domain/use_cases/get_machines_chart_uc.dart';
import 'package:ops360/app/feature/index_of_atm/domain/use_cases/get_mtd_uptime_chart_uc.dart';
import 'package:ops360/app/feature/index_of_atm/domain/use_cases/get_target_mtd_chart_uc.dart';
import 'package:ops360/app/feature/index_of_atm/domain/use_cases/get_ticket_raised_chart_uc.dart';
import 'package:ops360/app/feature/index_of_atm/domain/use_cases/ioa_download_csv_uc.dart';
import 'package:ops360/app/feature/index_of_atm/domain/use_cases/ioa_download_excel_uc.dart';
import 'package:ops360/app/feature/leader_board/data/models/download_file_request.dart';
import 'package:ops360/commons/download_file/download_file.dart';
import 'package:ops360/commons/extensions/date_extensions.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'index_of_atm_charts_event.dart';
part 'index_of_atm_charts_state.dart';

class IndexOfAtmChartsBloc extends Bloc<IndexOfAtmChartsEvent, IndexOfAtmChartsState> {
  final GetMachinesChartUC getMachinesChartUC;
  final GetMTDUptimeChartUC getMTDUptimeChartUC;
  final GetTicketRaisedChartUC getTicketRaisedChartUC;
  final GetTargetMTDChartUC getTargetMTDChartUC;
  final GetCeCountUC getCeCountUC;
  final IOADownloadCsvUC ioaDownloadCsvUC;
  final IOADownloadExcelUC ioaDownloadExcelUC;

  IndexOfAtmChartsBloc({
    required this.getMachinesChartUC,
    required this.getMTDUptimeChartUC,
    required this.getTicketRaisedChartUC,
    required this.getTargetMTDChartUC,
    required this.getCeCountUC,
    required this.ioaDownloadCsvUC,
    required this.ioaDownloadExcelUC,
  }) : super(const IndexOfAtmChartsState()) {
    on<GetIOAMTDUptimeChartEvent>(getMtdUptimeData);
    on<GetIOAMachinesChartEvent>(getMachinesData);
    on<GetIOATicketRaisedChartEvent>(getTicketRaisedData);
    on<GetIOATargetMTDChartEvent>(getTargetMTDData);
    on<OnUptimeBankSelectEvent>(onUptimeBankChange);
    on<GetIOACeCountEvent>(getCeCount);
    on<IOADownloadExcelFileEvent>(downloadExcelFile);
    on<IOADownloadCsvFileEvent>(downloadCsvFile);
    on<IOAFlatIconButtonStatusEvent>(flatIconButtonStatusEvent);
  }

  flatIconButtonStatusEvent(IOAFlatIconButtonStatusEvent event, Emitter<IndexOfAtmChartsState> emit) async {
    try {
      emit(state.copyWith(isFloatIcon: event.isFlatIcon));
    } catch (e, st) {
      log("$st");
      emit(state.copyWith(errorMsg: 'Try Again Later'));
    }
  }

  void downloadExcelFile(IOADownloadExcelFileEvent event, Emitter<IndexOfAtmChartsState> emit) async {
    log("downloadExcelFile data called");
    try {
      emit(state.copyWith(downloadExcelFileStatus: BlocStatus.loading));
      final SharedPreferences prefs = await SharedPreferences.getInstance();

      String userName = prefs.getString(UserDetails.userName) ?? '';

      print("username == $userName");
      var response = await ioaDownloadExcelUC.call(params: UseCaseRequestModel(body: userName));

      response.fold(
        (fail) => emit(
          state.copyWith(
            downloadExcelFileStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          print("downloadExcelFile called $res");
          bool result = DownloadFileFromResponse()
              .downLoadFile1(base64Data: res.downloadData, extension: "Index_of_atm_data.xlsx");
          emit(state.copyWith(downloadExcelFileStatus: BlocStatus.success));
        },
      );
    } catch (e, st) {
      log("$st");
      log("Error monthList bloc: $e");
      emit(state.copyWith(downloadExcelFileStatus: BlocStatus.error, errorMsg: 'Try Again Later'));
    }
  }

  // void downloadCSVFileNEW(IOADownloadCsvFileEvent event, Emitter<IndexOfAtmChartsState> emit) async {
  //   log("downloadCSVFileNEW data called");
  //   try {
  //     emit(state.copyWith(downloadCsvFileStatus: BlocStatus.loading));
  //     final SharedPreferences prefs = await SharedPreferences.getInstance();
  //
  //     String userName = prefs.getString(UserDetails.userName) ?? '';
  //
  //     print("username == $userName");
  //     var response = await ioaDownloadExcelUC.call(params: UseCaseRequestModel(body: userName));
  //
  //     response.fold(
  //       (fail) => emit(
  //         state.copyWith(
  //           downloadCsvFileStatus: BlocStatus.error,
  //           errorMsg: fail.message,
  //         ),
  //       ),
  //       (res) {
  //         print("downloadCSVFileNEW called $res");
  //         bool result =
  //             DownloadFileFromResponse().downLoadFile(base64Data: res.downloadData, extension: "Index_of_atm_data.csv");
  //         emit(state.copyWith(downloadCsvFileStatus: BlocStatus.success));
  //       },
  //     );
  //   } catch (e, st) {
  //     log("$st");
  //     log("Error downloadCSVFileNEW bloc: $e");
  //     emit(state.copyWith(downloadCsvFileStatus: BlocStatus.error, errorMsg: 'Try Again Later'));
  //   }
  // }

  void downloadCsvFile(IOADownloadCsvFileEvent event, Emitter<IndexOfAtmChartsState> emit) async {
    log("downloadCsvFile data called");
    try {
      emit(state.copyWith(downloadCsvFileStatus: BlocStatus.loading));

      final SharedPreferences prefs = await SharedPreferences.getInstance();
      String userName = prefs.getString(UserDetails.userName) ?? '';

      var response = await ioaDownloadCsvUC.call(params: UseCaseRequestModel(body: userName));

      response.fold(
        (fail) => emit(
          state.copyWith(
            downloadCsvFileStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          bool result = DownloadFileFromResponse()
              .downLoadFile1(base64Data: res.downloadData, extension: "Index_of_atm_data.csv");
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

  void onUptimeBankChange(
    OnUptimeBankSelectEvent event,
    Emitter<IndexOfAtmChartsState> emit,
  ) async {
    // emit.call(state.copyWith(mtdUptimeStatus: BlocStatus.loading));
    emit.call(state.copyWith(
      selectedBank: event.selected.bankName,
      selectedBankModel: event.selected,
      // mtdUptimeStatus: BlocStatus.success,
    ));
  }

  void getMtdUptimeData(
    GetIOAMTDUptimeChartEvent event,
    Emitter<IndexOfAtmChartsState> emit,
  ) async {
    try {
      log("getMtdUptimeData called");
      emit.call(state.copyWith(mtdUptimeStatus: BlocStatus.loading));

      var response = await getMTDUptimeChartUC.call(params: UseCaseRequestModel());

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            mtdUptimeStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          /// select first option of the dropdown
          var firstObject = res.cmWiseBankList.first;

          emit.call(state.copyWith(
              mtdUptimeStatus: BlocStatus.success,
              mtdUptime: res,
              selectedBank: firstObject.bankName,
              selectedBankModel: firstObject));
        },
      );
    } catch (e, st) {
      if (kDebugMode) {
        print(st);
      }
      state.copyWith(mtdUptimeStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void getMachinesData(
    GetIOAMachinesChartEvent event,
    Emitter<IndexOfAtmChartsState> emit,
  ) async {
    try {
      log("getMachinesData called");
      emit.call(state.copyWith(machineStatus: BlocStatus.loading));

      var response = await getMachinesChartUC.call(params: UseCaseRequestModel());

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            machineStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          emit.call(state.copyWith(machineStatus: BlocStatus.success, machines: res));
        },
      );
    } catch (e, st) {
      if (kDebugMode) {
        print(st);
      }
      state.copyWith(machineStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void getTicketRaisedData(
    GetIOATicketRaisedChartEvent event,
    Emitter<IndexOfAtmChartsState> emit,
  ) async {
    try {
      log("getMachinesData called");
      emit.call(state.copyWith(ticketRaisedStatus: BlocStatus.loading));

      var response = await getTicketRaisedChartUC.call(params: UseCaseRequestModel());

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            ticketRaisedStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          print("got response success $res");
          emit.call(state.copyWith(ticketRaisedStatus: BlocStatus.success, ticketRaisedList: res));
        },
      );
    } catch (e, st) {
      if (kDebugMode) {
        print("error $e");
        print(st);
      }
      state.copyWith(ticketRaisedStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void getTargetMTDData(
    GetIOATargetMTDChartEvent event,
    Emitter<IndexOfAtmChartsState> emit,
  ) async {
    try {
      log("getTargetMTDData called");
      emit.call(state.copyWith(targetMtdStatus: BlocStatus.loading));

      var userName = await SharedPrefUtils.getString(UserDetails.userName);

      var date = DateTime.now().yyyyMMdd;
      var entity = IOATargetMtdEntity(userType: 'CM', userId: userName ?? '', date: date);

      var response = await getTargetMTDChartUC.call(params: UseCaseRequestModel(body: entity.toRawJson()));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            targetMtdStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          print("got response success $res");
          emit.call(state.copyWith(targetMtdStatus: BlocStatus.success, targetMtdModel: res));
        },
      );
    } catch (e, st) {
      if (kDebugMode) {
        print("error $e");
        print(st);
      }
      state.copyWith(targetMtdStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void getCeCount(
    GetIOACeCountEvent event,
    Emitter<IndexOfAtmChartsState> emit,
  ) async {
    try {
      log("getCeCount called");
      emit.call(state.copyWith(ceCountStatus: BlocStatus.loading));

      var response = await getCeCountUC.call(params: UseCaseRequestModel());

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            ceCountStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          print("success getCeCount $res");
          emit.call(state.copyWith(ceCountStatus: BlocStatus.success, cmCountModel: res));
        },
      );
    } catch (e, st) {
      if (kDebugMode) {
        print(st);
      }
      state.copyWith(ceCountStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }
}
