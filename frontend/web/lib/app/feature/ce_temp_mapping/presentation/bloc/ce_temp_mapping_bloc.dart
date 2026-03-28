import 'dart:developer';

import 'package:auto_route/auto_route.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/ce_temp_mapping/data/models/ce_mapping_details_request_model.dart';

import '../../../../core/routing/auto_route.gr.dart';
import '../../domain/use_cases/manual_assigned_ce_usecase.dart';
import 'ce_temp_mapping_event.dart';
import 'ce_temp_mapping_state.dart';

class CeTempMappingBloc extends Bloc<CeTempMappingEvent, CeTempMappingState> {
  CeMappingDetailsDataUseCase ceMappingDetailsDataUseCase;

  CeTempMappingBloc({required this.ceMappingDetailsDataUseCase}) : super(const CeTempMappingState()) {
    on<CeMappingDetailsEvent>(ceMappingDetailsEvent);
    on<ItemChangeEvent>(itemChangeEvent);
    on<MappingChangeEvent>(mappingChangeEvent);
    on<ResetButtonEvent>(resetButtonEvent);
  }

  void ceMappingDetailsEvent(CeMappingDetailsEvent monthListEvent, Emitter<CeTempMappingState> emit) async {
    log("monthList in cubit Called");
    try {
      emit(state.copyWith(ceMappingDetailsStatus: BlocStatus.loading));

      var response = await ceMappingDetailsDataUseCase.call(
          params: UseCaseRequestModel(body: ceTempMappingDetailsRequestModelToJson(CeTempMappingDetailsRequestModel(excludeCEUsername: null))));

      response.fold(
        (fail) => emit(
          state.copyWith(
            ceMappingDetailsStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          res.ceMappingDetailsResponseModel.map((e) {
            final name = e.fullName ?? "sachin1";
            debugPrint("ce temp list ${name}");
            return name;
          }).toList();

          emit(state.copyWith(ceMappingDetailsStatus: BlocStatus.success, ceMappingDetailsEntity: res)
              //selectedMonth: DropdownModel(value: res.monthModelList[0].displayMonth, title: res.monthModelList[0].srno.toString()))
              );
        },
      );
    } catch (e, st) {
      log("$st");
      log("Error monthList bloc: $e");
      emit(state.copyWith(ceMappingDetailsStatus: BlocStatus.error, errorMsg: 'Try Again Later'));
    }
  }

  void itemChangeEvent(ItemChangeEvent event, Emitter<CeTempMappingState> emit) async {
    log("monthList in cubit Called");
    try {
      emit(state.copyWith(ceMappingDetailsStatus: BlocStatus.loading));

      emit(state.copyWith(ceMappingDetailsStatus: BlocStatus.success, selectedItem: event.selectedItem));
    } catch (e, st) {
      log("$st");
      log("Error monthList bloc: $e");
      emit(state.copyWith(ceMappingDetailsStatus: BlocStatus.error, errorMsg: 'Try Again Later'));
    }
  }

  void submitMappingEvent(int selectedIndex, BuildContext context, String userName) {
    try {
      final routeMap = <int, PageRouteInfo>{
        0: TemporaryCEAutoMappingRoute(username: userName),
        1: ManualAssignedCeRoute(userid: userName),
        2: const CePermanentMappingPageRoute(),
        3: BulkMappingRoute(userName: userName),
      };

      final route = routeMap[selectedIndex];
      if (route != null) context.router.navigate(route);
    } catch (e, st) {
      log("$st");
      log("Error in submitMappingEvent: $e");
    }
  }

  void mappingChangeEvent(MappingChangeEvent event, Emitter<CeTempMappingState> emit) async {
    log("monthList in cubit Called");
    try {
      emit(state.copyWith(ceMappingDetailsStatus: BlocStatus.loading));

      emit(state.copyWith(ceMappingDetailsStatus: BlocStatus.success, selectedIndex: event.selectedItem));
    } catch (e, st) {
      log("$st");
      log("Error monthList bloc: $e");
      emit(state.copyWith(ceMappingDetailsStatus: BlocStatus.error, errorMsg: 'Try Again Later'));
    }
  }

  void resetButtonEvent(ResetButtonEvent event, Emitter<CeTempMappingState> emit) async {
    log("monthList in cubit Called");
    try {
      emit(state.copyWith(ceMappingDetailsStatus: BlocStatus.loading));

      emit(state.copyWith(
        selectedIndex: -1,
        selectedItem: null,
        ceMappingDetailsStatus: BlocStatus.success,
      ));
    } catch (e, st) {
      log("$st");
      log("Error monthList bloc: $e");
      emit(state.copyWith(ceMappingDetailsStatus: BlocStatus.error, errorMsg: 'Try Again Later'));
    }
  }

  final Map<int, List<String>> map = {
    0: ["Auto Assign", "Let the system assign ATM sites to CE’s"],
    1: ["Manual Assign", "Pick an executive for every ATM site."],
    2: ["Secondary Mapped CE", "Allocate all ATM sites to a secondary CE."],
    3: ["Bulk Mapping", "Allocate all ATM sites to a selected CE."]
  };
}
