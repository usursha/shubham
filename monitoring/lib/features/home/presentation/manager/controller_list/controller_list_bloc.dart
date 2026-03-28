import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:monitoring/core/common_state.dart';
import 'package:monitoring/features/home/data/models/controller_model.dart';
import 'package:monitoring/features/home/data/models/controller_request_model.dart';
import 'package:monitoring/features/home/domain/use_cases/all_api_list_uc.dart';
import 'package:monitoring/features/home/domain/use_cases/controller_list_uc.dart';
import 'package:monitoring/utils/constants/constants.dart';
import 'package:monitoring/utils/extensions/string_extensions.dart';

part 'controller_list_event.dart';
part 'controller_list_state.dart';

class ControllerListBloc
    extends Bloc<ControllerListEvent, ControllerListState> {
  final AllApiListUseCase allApiListUseCase;
  final ControllerListUseCase controllerListUseCase;
  ControllerListBloc(
      {required this.allApiListUseCase, required this.controllerListUseCase})
      : super(const ControllerListState(
            status: BlocStatus.initial, controllerModelList: [])) {
    on<GetAllApiEvent>(getAllApiList);
    on<GetControllerListEvent>(getControllerList);
  }

  void getAllApiList(
    GetAllApiEvent event,
    Emitter<ControllerListState> emit,
  ) async {
    try {
      emit.call(state.copyWith(status: BlocStatus.loading));
      var query = ControllerRequestModel(
        fromDate: TableFilter.fromDate.value.toString().yyyyMMddHHmm,
        toDate: TableFilter.toDate.value.toString().yyyyMMddHHmm,
      );

      print("Body ${query.toRawJson()}");

      var response = await allApiListUseCase.call(
          params: UseCaseRequestModel(body: query.toRawJson()));

      print("Response ====== $response");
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
            controllerModel: res,
          ));
        },
      );
    } catch (e, st) {
      print(st);
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void getControllerList(
    GetControllerListEvent event,
    Emitter<ControllerListState> emitter,
  ) async {
    try {
      emitter.call(state.copyWith(status: BlocStatus.loading));

      var body = ControllerRequestModel(
        controllerName: event.controllerName,
        fromDate: TableFilter.fromDate.value.toString().yyyyMMddHHmm,
        toDate: TableFilter.toDate.value.toString().yyyyMMddHHmm,
      );

      var response = await controllerListUseCase.call(
          params: UseCaseRequestModel(body: body.toRawJson()));

      response.fold(
        (fail) => emitter.call(
          state.copyWith(
            status: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          emitter.call(state.copyWith(
            status: BlocStatus.success,
            controllerModel: res,
          ));
        },
      );
    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }
}
