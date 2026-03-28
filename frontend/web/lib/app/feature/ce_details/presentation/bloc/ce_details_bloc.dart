import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/ce_details/domain/usecases/ce_details_use_case.dart';

import '../../../../../Data/Local/shared_preference.dart';
import '../../../../../Utils/Constants/constants.dart';
import '../../../dashbboard/data/models/ticket_raised_request.dart';
import 'ce_details_event.dart';
import 'ce_details_state.dart';



class CeDetailsBloc extends Bloc<CeDetailsEvent, CeDetailsState> {
  MachinesDataUseCase machinesDataUc;
  MtdUptimeUseCase mtdUptimeUseCase;


  CeDetailsBloc({required this.machinesDataUc, required this.mtdUptimeUseCase})
      : super(const CeDetailsState()) {
    on<MachinesDataEvent>(getMachinesDataEvent);
    on<MtdUptimeEvent>(getMtdUptimeDataEvent);
    on<MtdItemChangeEvent>(mtdItemChangeEvent);
    on<CeNameEvent>(ceNameEvent);
  }

  void getMachinesDataEvent(MachinesDataEvent monthListEvent, Emitter<CeDetailsState> emit) async {
    log("monthList in cubit Called");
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

  void getMtdUptimeDataEvent(MtdUptimeEvent monthListEvent, Emitter<CeDetailsState> emit) async {
    log("monthList in cubit Called");
    try {
      emit(state.copyWith(machinesStatus: BlocStatus.loading));

      var response = await mtdUptimeUseCase.call(
          params:
          UseCaseRequestModel(body: ticketRaisedRequestToJson(TicketRaisedRequest(cmUserId: "nitin.waghmare"))));

      response.fold(
            (fail) => emit(
          state.copyWith(
            mtdUptimeStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
            (res) {
          debugPrint("mtdUptime entity success called.");
          String value = res.mtdUptimeResponse[0].bankName ?? "";
          double sliderValue = res.mtdUptimeResponse[0].mtdUptime ?? 0;
          String lastUpdatedAt = res.mtdUptimeResponse[0].dateTime ?? "";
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




  void mtdItemChangeEvent(MtdItemChangeEvent event, Emitter<CeDetailsState> emit) async {
    emit(state.copyWith(mtdUptimeStatus: BlocStatus.loading));
    final matched = state.mtdUptimeEntity?.mtdUptimeResponse
        .firstWhere((e) => e.bankName == event.selectedItem);

    final sliderValue = matched?.mtdUptime ?? 0;
    final lastUpdatedAt = matched?.dateTime ?? "";
    emit(state.copyWith(
        mtdUptimeStatus: BlocStatus.success, selectedMtdUptimeValue: event.selectedItem, sliderValue: sliderValue, lastUpdatedAt: lastUpdatedAt));
  }

  void scrollChangeEvent(ScrollChangeEvent event, Emitter<CeDetailsState> emit) async{
    emit(state.copyWith(isTop: event.offset == 0));
  }

  void ceNameEvent(CeNameEvent event, Emitter<CeDetailsState> emit) async{
    emit(state.copyWith(ceNameStatus: BlocStatus.loading));
    String name = await SharedPrefUtils.getString(UserDetails.userFirstName) ?? "";
    String cesFirstName = name.substring(0, 1).toUpperCase() + name.substring(1);
    emit(state.copyWith(ceName: cesFirstName,ceNameStatus: BlocStatus.success));
  }
}
