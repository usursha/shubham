import 'package:ceworkflow/app/feature/absent_request/data/models/submit_leave_request_model.dart';
import 'package:ceworkflow/app/feature/absent_request/domain/use_cases/absent_request_absent_slot_usecase.dart';
import 'package:ceworkflow/app/feature/absent_request/domain/use_cases/absent_request_leave_type_usecase.dart';
import 'package:ceworkflow/app/feature/absent_request/domain/use_cases/absent_request_reason_usecase.dart';
import 'package:ceworkflow/app/feature/absent_request/domain/use_cases/absent_request_submit_leave_usecase.dart';
import 'package:ceworkflow/app/feature/auth_screen/presentation/pages/auth_screen.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/enums/message_type_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/feature/announcement_card_wrapper/announcement_card_wrapper.dart';

import 'absent_request_event.dart';
import 'absent_request_state.dart';

class AbsentRequestBloc extends Bloc<AbsentRequestEvent, AbsentRequestState> {
  final AbsentRequestReasonUseCase absentRequestReasonUseCase;
  final AbsentRequestLeaveTypeUseCase absentRequestLeaveTypeUseCase;
  final AbsentRequestAbsentSlotUseCase absentRequestAbsentSlotUseCase;
  final AbsentRequestSubmitLeaveUseCase absentRequestSubmitLeaveUseCase;

  AbsentRequestBloc(
      {required this.absentRequestReasonUseCase,
      required this.absentRequestLeaveTypeUseCase,
      required this.absentRequestAbsentSlotUseCase,
      required this.absentRequestSubmitLeaveUseCase})
      : super(
          const AbsentRequestState(),
        ) {
    on<AbsentRequestReasonEvent>(absentRequestReasonEvent);
    on<AbsentRequestLeaveTypeEvent>(absentRequestLeaveTypeEvent);
    on<AbsentRequestAbsentSlotEvent>(absentRequestAbsentSlotEvent);
    on<UserNotAvailableToggleEvent>(userNotAvailableToggleEvent);
    on<AbsentRequestLeaveTypeDropdownEvent>(absentRequestLeaveTypeDropdownEvent);
    on<AbsentRequestReasonDropdownEvent>(absentRequestReasonDropdownEvent);
    on<AbsentRequestAbsentSlotDropdownEvent>(absentRequestAbsentSlotDropdownEvent);
    on<AbsentRequestSubmitLeaveEvent>(absentRequestSubmitLeaveEvent);
    on<SubmitEnableCheckEvent>(submitEnableCheckEvent);
    on<AbsentRequestTimeRangeEvent>(absentRequestTimeRangeEvent);
  }
  void absentRequestLeaveTypeDropdownEvent(
    AbsentRequestLeaveTypeDropdownEvent event,
    Emitter<AbsentRequestState> emit,
  ) async {
    emit(
      state.copyWith(selectedLeaveType: event.leaveType),
    );
  }

  void absentRequestTimeRangeEvent(
    AbsentRequestTimeRangeEvent event,
    Emitter<AbsentRequestState> emit,
  ) async {
    String start = DateFormat('hh:mm a').format(event.startTime);
    String end = DateFormat('hh:mm a').format(event.endTime);
    emit(
      state.copyWith(selectedStartTime: event.startTime, selectedEndTime: event.endTime, displayTime: "$start-$end"),
    );
  }

  void submitEnableCheckEvent(
    SubmitEnableCheckEvent event,
    Emitter<AbsentRequestState> emit,
  ) async {
    if (state.selectedReason != null && state.selectedLeaveType != null && state.selectedAbsentSlot != null) {
      emit(
        state.copyWith(submitButtonEnable: true),
      );
    } else {
      emit(
        state.copyWith(submitButtonEnable: false),
      );
    }
  }

  void absentRequestReasonDropdownEvent(
    AbsentRequestReasonDropdownEvent event,
    Emitter<AbsentRequestState> emit,
  ) async {
    emit(
      state.copyWith(selectedReason: event.reason),
    );
    add(SubmitEnableCheckEvent());
  }

  void absentRequestAbsentSlotDropdownEvent(
    AbsentRequestAbsentSlotDropdownEvent event,
    Emitter<AbsentRequestState> emit,
  ) async {
    emit(
      state.copyWith(selectedAbsentSlot: event.absentSlot),
    );
    add(SubmitEnableCheckEvent());
  }

  void userNotAvailableToggleEvent(
    UserNotAvailableToggleEvent event,
    Emitter<AbsentRequestState> emit,
  ) async {
    emit(
      state.copyWith(notAvailable: !state.notAvailable),
    );
    add(SubmitEnableCheckEvent());
  }

  void absentRequestReasonEvent(
    AbsentRequestReasonEvent event,
    Emitter<AbsentRequestState> emit,
  ) async {
    try {
      emit(
        state.copyWith(reasonStatus: BlocStatus.loading),
      );
      var response = await absentRequestReasonUseCase.call(params: UseCaseRequestModel());
      response.fold(
          (fail) => emit(
                state.copyWith(
                  reasonStatus: BlocStatus.error,
                  errorMsg: fail.message,
                ),
              ), (res) {
        emit(
          state.copyWith(
            reasonStatus: BlocStatus.success,
            absentRequestReasonEntity: res,
          ),
        );
      });
    } catch (e) {
      state.copyWith(reasonStatus: BlocStatus.error, errorMsg: 'Error: $e');
    }
  }

  void absentRequestLeaveTypeEvent(
    AbsentRequestLeaveTypeEvent event,
    Emitter<AbsentRequestState> emit,
  ) async {
    try {
      emit(
        state.copyWith(leaveTypeStatus: BlocStatus.loading),
      );
      var response = await absentRequestLeaveTypeUseCase.call(params: UseCaseRequestModel());
      response.fold(
          (fail) => emit(
                state.copyWith(
                  leaveTypeStatus: BlocStatus.error,
                  errorMsg: fail.message,
                ),
              ), (res) {
        emit(
          state.copyWith(
            leaveTypeStatus: BlocStatus.success,
            absentRequestLeaveTypeEntity: res,
          ),
        );
      });
    } catch (e) {
      state.copyWith(leaveTypeStatus: BlocStatus.error, errorMsg: 'Error: $e');
    }
  }

  void absentRequestAbsentSlotEvent(
    AbsentRequestAbsentSlotEvent event,
    Emitter<AbsentRequestState> emit,
  ) async {
    try {
      emit(
        state.copyWith(absentSlotStatus: BlocStatus.loading),
      );
      var response = await absentRequestAbsentSlotUseCase.call(params: UseCaseRequestModel());
      response.fold(
          (fail) => emit(
                state.copyWith(
                  absentSlotStatus: BlocStatus.error,
                  errorMsg: fail.message,
                ),
              ), (res) {
        emit(
          state.copyWith(
            absentSlotStatus: BlocStatus.success,
            absentRequestAbsentSlotEntity: res,
          ),
        );
      });
    } catch (e) {
      state.copyWith(absentSlotStatus: BlocStatus.error, errorMsg: 'Error: $e');
    }
  }

  void absentRequestSubmitLeaveEvent(
    AbsentRequestSubmitLeaveEvent event,
    Emitter<AbsentRequestState> emit,
  ) async {
    try {
      emit(
        state.copyWith(submitLeaveStatus: BlocStatus.loading),
      );
      String start = state.selectedStartTime == null ? "" : DateFormat('hh:mm a').format(state.selectedStartTime!);
      String end = state.selectedEndTime == null ? "" : DateFormat('hh:mm a').format(state.selectedEndTime!);
      var response = await absentRequestSubmitLeaveUseCase.call(
          params: UseCaseRequestModel(
              body: submitLeaveRequestModelToJson(SubmitLeaveRequestModel(
                  userId: 19,
                  leaveTypeId: int.parse(state.selectedLeaveType!.value),
                  reasonId: int.parse(state.selectedReason!.value),
                  absenceSlotId: int.parse(state.selectedAbsentSlot!.value),
                  customStartTime: start,
                  customEndTime: end,
                  remarks: event.remark))));
      print("absentRequestSubmitLeaveEvent response $response");
      response.fold(
          (fail) => emit(
                state.copyWith(
                  submitLeaveStatus: BlocStatus.error,
                  errorMsg: fail.message,
                ),
              ), (res) {
        emit(
          state.copyWith(submitLeaveStatus: BlocStatus.success, absentRequestSubmitLeaveEntity: res),
        );
        print("AbsentRequestSubmitLeaveEntity Message: ${res.message}");
        AnnouncementCardWrapper.displayCard(
            context: event.context,
            height: 350,
            messageType: MessageType.success,
            submitButtonText: "Okay",
            title: "Success",
            subTitle: res.message,
            onSubmitClick: () async {
              Navigator.push(event.context, MaterialPageRoute(builder: (context) => AuthScreen()));
            });
      });
    } catch (e) {
      state.copyWith(absentSlotStatus: BlocStatus.error, errorMsg: 'Error: $e');
    }
  }
}
