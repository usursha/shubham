import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/dashbboard/domain/entitys/dashboard_entity.dart';
import 'package:ops360/app/feature/dashbboard/domain/use_cases/dashboard_usecase.dart';
import 'package:ops360/app/feature/dashbboard/presentation/bloc/dashboard_event.dart';
import 'package:ops360/app/feature/dashbboard/presentation/bloc/dashboard_state.dart';
import 'package:ops360/app/feature/index_of_atm/domain/entities/ioa_target_mtd_entity.dart';
import 'package:ops360/commons/extensions/date_extensions.dart';

import '../../../../../Data/Local/shared_preference.dart';
import '../../../../../Utils/Constants/constants.dart';
import '../../data/models/mtd_uptime_response.dart';
import '../../data/models/ticket_raised_request.dart';

class DashBoardBloc extends Bloc<DashboardEvent, DashboardState> {
  MachinesDataUseCase machinesDataUc;
  MtdUptimeUseCase mtdUptimeUseCase;
  TicketRaisedUseCase ticketRaisedDataUseCase;
  CmSynopsisUseCase cmSynopsisUseCase;
  GetDashboardTargetMTDChartUC getDashboardTargetMTDChartUC;

  DashBoardBloc(
      {required this.machinesDataUc,
      required this.mtdUptimeUseCase,
      required this.ticketRaisedDataUseCase,
      required this.cmSynopsisUseCase,
      required this.getDashboardTargetMTDChartUC})
      : super(const DashboardState()) {
    on<GetDashboardTargetMTDChartEvent>(getTargetMTDData);
    on<MachinesDataEvent>(getMachinesDataEvent);
    on<TicketRaisedEvent>(getTicketRaisedEvent);
    on<MtdUptimeEvent>(getMtdUptimeDataEvent);
    on<MtdItemChangeEvent>(mtdItemChangeEvent);
    on<CmSynopsisDataEvent>(getCmSynopsisEvent);
    on<CeNameEvent>(ceNameEvent);
  }

  void getTargetMTDData(
    GetDashboardTargetMTDChartEvent event,
    Emitter<DashboardState> emit,
  ) async {
    try {
      log("getTargetMTDData called");
      emit.call(state.copyWith(targetMtdStatus: BlocStatus.loading));

      var userName = await SharedPrefUtils.getString(UserDetails.userName);

      var date = DateTime.now().yyyyMMdd;
      var entity = IOATargetMtdEntity(userType: 'CM', userId: userName ?? '', date: date);

      var response = await getDashboardTargetMTDChartUC.call(params: UseCaseRequestModel(body: entity.toRawJson()));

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

  void getMachinesDataEvent(MachinesDataEvent monthListEvent, Emitter<DashboardState> emit) async {
    log("getMachinesDataEvent in cubit Called");
    try {
      emit(state.copyWith(machinesStatus: BlocStatus.loading));

      var response = await machinesDataUc.call(params: UseCaseRequestModel());

      response.fold(
        (fail) => emit(
          state.copyWith(
            machinesStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          debugPrint("month entity success called.");
          emit(state.copyWith(machinesStatus: BlocStatus.success, machinesEntity: res)
              //selectedMonth: DropdownModel(value: res.monthModelList[0].displayMonth, title: res.monthModelList[0].srno.toString()))
              );
        },
      );
    } catch (e, st) {
      log("$st");
      log("Error monthList bloc: $e");
      emit(state.copyWith(machinesStatus: BlocStatus.error, errorMsg: 'Try Again Later'));
    }
  }

  void getMtdUptimeDataEvent(MtdUptimeEvent monthListEvent, Emitter<DashboardState> emit) async {
    log("getMtdUptimeDataEvent in cubit Called");
    try {
      emit(state.copyWith(machinesStatus: BlocStatus.loading));

      var response =
          await mtdUptimeUseCase.call(params: UseCaseRequestModel(body: ticketRaisedRequestToJson(TicketRaisedRequest(cmUserId: "nitin.waghmare"))));

      response.fold(
        (fail) => emit(
          state.copyWith(
            mtdUptimeStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          debugPrint("mtdUptime entity success called.");
          String value = res.mtdUptimeResponse.firstOrNull?.bankName ?? "";
          double sliderValue = res.mtdUptimeResponse.firstOrNull?.mtdUptime ?? 0;
          String lastUpdatedAt = res.mtdUptimeResponse.firstOrNull?.dateTime ?? "";
          //final mtdR = MtdUptimeResponse(bank: 'HSBC', mtdUptime: 100);
          // DashboardEntity dataRes = res;
          // dataRes.mtdUptimeResponse.add(mtdR);
          emit(state.copyWith(
                  mtdUptimeStatus: BlocStatus.success,
                  mtdUptimeEntity: res,
                  selectedMtdUptimeValue: value,
                  lastUpdatedAt: lastUpdatedAt,
                  sliderValue: sliderValue)
              //selectedMonth: DropdownModel(value: res.monthModelList[0].displayMonth, title: res.monthModelList[0].srno.toString()))
              );
        },
      );
    } catch (e, st) {
      log("$st");
      log("Error monthList bloc: $e");
      emit(state.copyWith(mtdUptimeStatus: BlocStatus.error, errorMsg: 'Try Again Later'));
    }
  }

  void getTicketRaisedEvent(TicketRaisedEvent monthListEvent, Emitter<DashboardState> emit) async {
    log("getTicketRaisedEvent in cubit Called");
    try {
      emit(state.copyWith(ticketRaisedStatus: BlocStatus.loading));

      var response = await ticketRaisedDataUseCase.call(params: UseCaseRequestModel());

      response.fold(
        (fail) => emit(
          state.copyWith(
            ticketRaisedStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          final ticketData = res.ticketDataResponse.data;
          debugPrint("ticket data entity success called. ${ticketData.first.title}");

          emit(state.copyWith(ticketRaisedStatus: BlocStatus.success, ticketRaisedEntity: res)

              //selectedMonth: DropdownModel(value: res.monthModelList[0].displayMonth, title: res.monthModelList[0].srno.toString()))
              );
          debugPrint("ticket success");
        },
      );
    } catch (e, st) {
      log("$st");
      log("Error monthList bloc: $e");
      emit(state.copyWith(ticketRaisedStatus: BlocStatus.error, errorMsg: 'Try Again Later'));
    }
  }

  void getCmSynopsisEvent(CmSynopsisDataEvent monthListEvent, Emitter<DashboardState> emit) async {
    log("getCmSynopsisEvent in cubit Called");
    try {
      emit(state.copyWith(cmSynopsisStatus: BlocStatus.loading));

      var response = await cmSynopsisUseCase.call(params: UseCaseRequestModel());

      response.fold(
        (fail) => emit(
          state.copyWith(
            cmSynopsisStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          // final ticketData = res.ticketDataResponse.data;
          // debugPrint("ticket data entity success called. ${ticketData.first.title}");

          emit(state.copyWith(cmSynopsisStatus: BlocStatus.success, cmSynopsisEntity: res)

              //selectedMonth: DropdownModel(value: res.monthModelList[0].displayMonth, title: res.monthModelList[0].srno.toString()))
              );
          debugPrint("ticket success");
        },
      );
    } catch (e, st) {
      log("$st");
      log("Error monthList bloc: $e");
      emit(state.copyWith(cmSynopsisStatus: BlocStatus.error, errorMsg: 'Try Again Later'));
    }
  }

  void mtdItemChangeEvent(MtdItemChangeEvent event, Emitter<DashboardState> emit) async {
    emit(state.copyWith(mtdUptimeStatus: BlocStatus.loading));
    final matched = state.mtdUptimeEntity?.mtdUptimeResponse.firstWhere((e) => e.bankName == event.selectedItem);

    final sliderValue = matched?.mtdUptime ?? 0;
    final lastUpdatedAt = matched?.dateTime ?? "";
    emit(state.copyWith(
        mtdUptimeStatus: BlocStatus.success, selectedMtdUptimeValue: event.selectedItem, sliderValue: sliderValue, lastUpdatedAt: lastUpdatedAt));
  }

  void scrollChangeEvent(ScrollChangeEvent event, Emitter<DashboardState> emit) async {
    emit(state.copyWith(isTop: event.offset == 0));
  }

  void ceNameEvent(CeNameEvent event, Emitter<DashboardState> emit) async {
    emit(state.copyWith(ceNameStatus: BlocStatus.loading));
    String name = await SharedPrefUtils.getString(UserDetails.userFirstName) ?? "";
    String cesFirstName = name.substring(0, 1).toUpperCase() + name.substring(1);
    emit(state.copyWith(ceName: cesFirstName, ceNameStatus: BlocStatus.success));
  }
}
