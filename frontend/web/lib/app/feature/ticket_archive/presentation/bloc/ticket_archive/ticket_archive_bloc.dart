import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/bloc_helpers/state_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/enums/toast_type_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/models/dropdown_model.dart';
import 'package:flutter_framework/app/feature/toast_message_wrapper/toast_message_wrapper.dart';
import 'package:ops360/app/feature/ticket_archive/data/models/ticket_archive_download_request_model.dart';
import 'package:ops360/app/feature/ticket_archive/data/models/ticket_archive_dropdown_list_request_model.dart';
import 'package:ops360/app/feature/ticket_archive/domain/entities/ticket_archive_download_entity.dart';
import 'package:ops360/app/feature/ticket_archive/domain/entities/ticket_archive_entity.dart';
import 'package:ops360/app/feature/ticket_archive/domain/use_cases/ticket_archive_download_data_uc.dart';
import 'package:ops360/app/feature/ticket_archive/domain/use_cases/ticket_archive_uc.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

part 'ticket_archive_event.dart';
part 'ticket_archive_state.dart';

class TicketArchiveBloc extends Bloc<TicketArchiveEvent, TicketArchiveState> {
  final TicketArchiveUc ticketArchiveUc;
  final TicketArchiveDownloadDataUc ticketArchiveDownloadDataUc;

  TicketArchiveBloc(
      {required this.ticketArchiveUc,
      required this.ticketArchiveDownloadDataUc})
      : super(const TicketArchiveState(status: BlocStatus.initial)) {
    on<LoadDropdownDataEvent>((loadDropdownData));
    on<TicketArchiveDownloadData>((ticketArchiveDownloadData));
    on<ResetFormEvent>((resetFormEvent));
  }
  final ValueNotifier<String?> selectedBank = ValueNotifier(null);
  final ValueNotifier<String?> selectedATM = ValueNotifier(null);
  final ValueNotifier<String?> selectedTicket = ValueNotifier(null);
  final ValueNotifier<String?> selectedCE = ValueNotifier(null);
  ValueNotifier<PickerDateRange?> dateRange = ValueNotifier(null);

  void resetFormEvent(
    ResetFormEvent event,
    Emitter<TicketArchiveState> emit,
  ) async {
    try {
      selectedBank.value = null;
      selectedATM.value = null;
      selectedTicket.value = null;
      selectedCE.value = null;
      dateRange.value = null;
      add(const LoadDropdownDataEvent());
    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void loadDropdownData(
    LoadDropdownDataEvent event,
    Emitter<TicketArchiveState> emit,
  ) async {
    try {
      emit.call(state.copyWith(status: BlocStatus.loading));

      var response = await ticketArchiveUc.call(
          params: UseCaseRequestModel(
              body: ticketArchiveDropdownListRequestModelToJson(
                  TicketArchiveDropdownListRequestModel(
                      bankname: selectedBank.value ?? "",
                      atmcode: selectedATM.value ?? "",
                      ticketNumber: selectedTicket.value ?? "",
                      ceUserId: selectedCE.value ?? ''))));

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
            ticketArchiveEntity: res,
          ));
          if (res.bankName.length == 1) {
            selectedBank.value = res.bankName.first;
          }
          if (res.atmId.length == 1) {
            selectedATM.value = res.atmId.first;
          }
          if (res.ticketNumber.length == 1) {
            selectedTicket.value = res.ticketNumber.first;
          }
          if (res.channelExecutive.length == 1) {
            selectedCE.value = res.channelExecutive.first;
          }
        },
      );
    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void ticketArchiveDownloadData(
    TicketArchiveDownloadData event,
    Emitter<TicketArchiveState> emit,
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

        var response = await ticketArchiveDownloadDataUc.call(
            params: UseCaseRequestModel(
                body: ticketArchiveDownloadRequestModelToJson(
                    TicketArchiveDownloadRequestModel(
                        startdate: dateRange.value!.startDate.toString(),
                        enddate: dateRange.value!.endDate.toString(),
                        bankname: selectedBank.value ?? "",
                        atmid: selectedATM.value ?? "",
                        ticketno: selectedTicket.value ?? "",
                        userid: selectedCE.value ?? ""))));

        response.fold(
          (fail) => emit.call(
            state.copyWith(
              downloadStatus: BlocStatus.error,
              errorMsg: fail.message,
            ),
          ),
          (res) {
            emit.call(state.copyWith(
              downloadStatus: BlocStatus.success,
              ticketArchiveDownloadEntity: res,
            ));
          },
        );
      }
    } catch (e) {
      state.copyWith(
          downloadStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }
}
