import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:monitoring/core/common_state.dart';
import 'package:monitoring/features/home/data/models/api_response_model.dart';
import 'package:monitoring/features/home/data/models/controller_request_model.dart';
import 'package:monitoring/features/home/domain/use_cases/controller_details_uc.dart';
import 'package:monitoring/utils/constants/constants.dart';
import 'package:monitoring/utils/extensions/string_extensions.dart';

part 'controller_details_event.dart';
part 'controller_details_state.dart';

class ControllerDetailsBloc
    extends Bloc<ControllerDetailsEvent, ControllerDetailsState> {
  final ControllerDetailsUseCase controllerDetailsUseCase;

  ControllerDetailsBloc({required this.controllerDetailsUseCase})
      : super(const ControllerDetailsState(
            status: BlocStatus.initial, apiModelList: [])) {
    on<GetControllerDetailsEvent>(getControllerDetails);
  }

  void getControllerDetails(
    GetControllerDetailsEvent event,
    Emitter<ControllerDetailsState> emitter,
  ) async {
    try {
      emitter.call(state.copyWith(status: BlocStatus.loading));

      var body = ControllerRequestModel(
        controllerName: event.controllerName,
        userName: event.userName,
        fromDate: TableFilter.fromDate.value.toString().yyyyMMddHHmm,
        toDate: TableFilter.toDate.value.toString().yyyyMMddHHmm,
      );

      var response = await controllerDetailsUseCase.call(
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
            apiModel: res,
          ));
        },
      );
    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }
}
