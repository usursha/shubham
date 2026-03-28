import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_framework/app/core/bloc_helpers/state_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/atm_details/data/models/status_and_down_time_model.dart';
import 'package:ops360/app/feature/atm_details/domain/entities/ticket_raised_entity.dart';
import 'package:ops360/app/feature/atm_details/domain/use_cases/get_ad_mtd_uptime_chart_uc.dart';
import 'package:ops360/app/feature/atm_details/domain/use_cases/get_ad_ticket_raised_chart_uc.dart';
import 'package:ops360/app/feature/atm_details/domain/use_cases/status_and_down_time_uc.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/mtd_uptime_model.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/ticket_raised_model.dart';

part 'atm_details_status_chart_event.dart';
part 'atm_details_status_chart_state.dart';

class AtmDetailsStatusChartBloc extends Bloc<AtmDetailsStatusChartEvent, AtmDetailsStatusChartState> {
  final GetADMTDUptimeChartUC getMTDUptimeChartUC;
  final GetADTicketRaisedChartUC getTicketRaisedChartUC;
  final StatusAndDownTimeUC statusAndDownTimeUC;

  AtmDetailsStatusChartBloc(
      {required this.getMTDUptimeChartUC, required this.getTicketRaisedChartUC, required this.statusAndDownTimeUC})
      : super(const AtmDetailsStatusChartState()) {
    on<GetADMTDUptimeChartEvent>(getMtdUptimeData);
    on<GetADTicketRaisedChartEvent>(getTicketRaisedData);
    on<OnUptimeBankSelectEvent>(onUptimeBankChange);
    on<GetStatusAndDownTimeEvent>(getStatusAndDownTime);
  }

  void onUptimeBankChange(
    OnUptimeBankSelectEvent event,
    Emitter<AtmDetailsStatusChartState> emit,
  ) async {
    // emit.call(state.copyWith(mtdUptimeStatus: BlocStatus.loading));
    emit.call(state.copyWith(
      selectedBank: event.selected.bankName,
      selectedBankModel: event.selected,
      // mtdUptimeStatus: BlocStatus.success,
    ));
  }

  void getMtdUptimeData(
    GetADMTDUptimeChartEvent event,
    Emitter<AtmDetailsStatusChartState> emit,
  ) async {
    try {
      log("getMtdUptimeData called");
      emit.call(state.copyWith(mtdUptimeStatus: BlocStatus.loading));

      var response = await getMTDUptimeChartUC.call(params: UseCaseRequestModel<String>(body: event.atmId));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            mtdUptimeStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          /// select first option of the dropdown
          var firstObject = res;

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

  void getStatusAndDownTime(
    GetStatusAndDownTimeEvent event,
    Emitter<AtmDetailsStatusChartState> emit,
  ) async {
    try {
      log("getStatusAndDownTime called");
      emit.call(state.copyWith(statusDownTimeStatus: BlocStatus.loading));

      var response = await statusAndDownTimeUC.call(params: UseCaseRequestModel<String>(body: event.atmId));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            statusDownTimeStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          emit.call(state.copyWith(
            statusDownTimeStatus: BlocStatus.success,
            statusAndDownTimeModel: res,
          ));
        },
      );
    } catch (e, st) {
      if (kDebugMode) {
        print(st);
      }
      state.copyWith(statusDownTimeStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void getTicketRaisedData(
    GetADTicketRaisedChartEvent event,
    Emitter<AtmDetailsStatusChartState> emit,
  ) async {
    try {
      log("getMachinesData called");
      emit.call(state.copyWith(ticketRaisedStatus: BlocStatus.loading));

      var entity = TicketRaisedEntity(atmId: event.atmId);
      var response =
          await getTicketRaisedChartUC.call(params: UseCaseRequestModel<Map<String, dynamic>>(body: entity.toJson()));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            ticketRaisedStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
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
}
