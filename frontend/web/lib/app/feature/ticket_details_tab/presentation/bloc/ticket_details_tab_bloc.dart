import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:intl/intl.dart';
import 'package:ops360/Data/Local/shared_preference.dart';
import 'package:ops360/app/feature/ticket_details_tab/data/models/flagged_ticket_request_model.dart';
import 'package:ops360/app/feature/ticket_details_tab/data/models/n_ticket_history_request_model.dart';
import 'package:ops360/app/feature/ticket_details_tab/data/models/n_ticket_history_response_model.dart';
import 'package:ops360/app/feature/ticket_details_tab/data/models/recent_ticket_response_model.dart';
import 'package:ops360/app/feature/ticket_details_tab/domain/use_cases/ticket_details_tab_usecase.dart';
import 'ticket_details_tab_event.dart';
import 'ticket_details_tab_state.dart';

class TicketDetailsTabBloc
    extends Bloc<TicketDetailsTabEvent, TicketDetailsTabState> {
  TicketDetailsTabUseCase ticketDetailsTabUseCase;

  TicketDetailsTabBloc({
    required this.ticketDetailsTabUseCase,
  }) : super(
          const TicketDetailsTabState(),
        ) {
    on<LoadTicketHistory>(loadTicketHistory);
    on<LoadRecentTicketsEvent>(loadRecentTicketsEvent);
    on<ListGridToggleEvent>(listGridToggleEvent);
    on<TicketHistoryTabEvent>(ticketHistoryTabEvent);
    on<RecentTicketTabEvent>(recentTicketTabEvent);
    on<TicketHistorySearch>(ticketHistorySearch);
    on<SortEnableEvent>(sortEnableEvent);
    on<SortAscEvent>(sortAscEvent);
    on<UpdateFlagEvent>(updateFlagEvent);
    on<UpdateCEName>(updateCeName);
  }

  void sortAscEvent(
    SortAscEvent event,
    Emitter<TicketDetailsTabState> emit,
  ) async {
    if (event.isSortAsc) {
      event.data.sort((a, b) {
        return customFormatDate(b.date).compareTo(customFormatDate(a.date));
      });
    } else {
      event.data.sort((b, a) {
        return customFormatDate(b.date).compareTo(customFormatDate(a.date));
      });
    }

    emit(
        state.copyWith(isSortAsc: event.isSortAsc, sortTicketData: event.data));
  }

  void sortEnableEvent(
    SortEnableEvent event,
    Emitter<TicketDetailsTabState> emit,
  ) async {
    emit(state.copyWith(isSortEnable: event.isSortEnable));
  }

  void recentTicketTabEvent(
    RecentTicketTabEvent event,
    Emitter<TicketDetailsTabState> emit,
  ) async {
    List<RecentTicketList> flaggedTickets = [];
    List<RecentTicketList> openTickets = [];
    if (state.recentTicketEntity!.recentTicketsResponseModel.data
        .where((item) => item.name == event.tabName)
        .isNotEmpty) {
      flaggedTickets = state.recentTicketEntity!.recentTicketsResponseModel.data
          .where((item) => item.name == event.tabName)
          .first
          .flagedTickets;
      openTickets = state.recentTicketEntity!.recentTicketsResponseModel.data
          .where((item) => item.name == event.tabName)
          .first
          .openTickets;
    }
    print(
        "flaggedTickets ${flaggedTickets.length}, openTickets ${openTickets.length}");
    emit(
      state.copyWith(
          recentTicketTab: event.tabName,
          flaggedTickets: flaggedTickets,
          openTickets: openTickets),
    );
  }

  void ticketHistorySearch(
    TicketHistorySearch event,
    Emitter<TicketDetailsTabState> emit,
  ) async {
    List<TicketHistoryData> sortTicketData = [];
    for (var item in state.ticketData) {
      List<TicketItem> data = [];
      data = item.data.where((atmData) {
        String atmId = atmData.ticketNumber.toString().toLowerCase();
        String nameOfChannelExecutive = atmData.vendor.toString().toLowerCase();
        String address = atmData.atmId.toString().toLowerCase();
        String owner = atmData.owner.toString().toLowerCase();
        String subCall = atmData.subcall.toString().toLowerCase();

        return atmId.contains(event.searchTerm.toLowerCase()) ||
            nameOfChannelExecutive.contains(event.searchTerm.toLowerCase()) ||
            owner.contains(event.searchTerm.toLowerCase()) ||
            subCall.contains(event.searchTerm.toLowerCase()) ||
            address.contains(event.searchTerm.toLowerCase());
      }).toList();
      if (data.isNotEmpty) {
        if (sortTicketData.where((e) => e.date == item.date).isEmpty) {
          sortTicketData.add(TicketHistoryData(date: item.date, data: data));
        } else {
          sortTicketData.where((e) => e.date == item.date).first.data = data;
        }
      }
    }

    emit(
      state.copyWith(sortTicketData: sortTicketData),
    );
  }

  void ticketHistoryTabEvent(
    TicketHistoryTabEvent event,
    Emitter<TicketDetailsTabState> emit,
  ) async {
    List<TicketHistoryData> ticketData = [];
    if (state
        .ticketDetailsTabEntity!.nTicketHistoryResponseModel.data.data.tabData
        .where((item) => item.tabName == event.tabName)
        .isNotEmpty) {
      ticketData = state
          .ticketDetailsTabEntity!.nTicketHistoryResponseModel.data.data.tabData
          .where((item) => item.tabName == event.tabName)
          .first
          .ticketData;
    }
    emit(
      state.copyWith(
          ticketHistoryTab: event.tabName, sortTicketData: ticketData),
    );
  }

  void listGridToggleEvent(
    ListGridToggleEvent event,
    Emitter<TicketDetailsTabState> emit,
  ) async {
    emit(
      state.copyWith(isGrid: event.isGrid),
    );
  }

  void loadTicketHistory(
    LoadTicketHistory event,
    Emitter<TicketDetailsTabState> emit,
  ) async {
    try {
      emit(
        state.copyWith(
            ticketHistoryStatus: BlocStatus.loading,
            flaggedStatus: BlocStatus.initial),
      );

      String atmId = await SharedPrefUtils.getString('atmId') ?? "";
      var response = await ticketDetailsTabUseCase.call(
          params: UseCaseRequestModel(
              body: nTicketHistoryRequestModelToJson(
                  NTicketHistoryRequestModel(atmid: atmId, nticket: 10))));
      response.fold(
        (fail) => emit(
          state.copyWith(
            ticketHistoryStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) => emit(
          state.copyWith(
              ticketHistoryStatus: BlocStatus.success,
              ticketDetailsTabEntity: res,
              ticketData:
                  res.nTicketHistoryResponseModel.data.data.tabData.isNotEmpty
                      ? res.nTicketHistoryResponseModel.data.data.tabData[0]
                          .ticketData
                      : [],
              sortTicketData:
                  res.nTicketHistoryResponseModel.data.data.tabData.isNotEmpty
                      ? res.nTicketHistoryResponseModel.data.data.tabData[0]
                          .ticketData
                      : []),
        ),
      );
    } catch (e) {
      state.copyWith(
          ticketHistoryStatus: BlocStatus.error, errorMsg: 'Error: $e');
    }
  }

  void loadRecentTicketsEvent(
    LoadRecentTicketsEvent event,
    Emitter<TicketDetailsTabState> emit,
  ) async {
    try {
      emit(
        state.copyWith(
            recentStatus: BlocStatus.loading,
            flaggedStatus: BlocStatus.initial),
      );

      var response = await ticketDetailsTabUseCase.loadRecentTickets(
          params: UseCaseRequestModel());
      response.fold(
        (fail) => emit(
          state.copyWith(
            recentStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) => emit(
          state.copyWith(
            recentStatus: BlocStatus.success,
            recentTicketEntity: res,
            flaggedTickets: res.recentTicketsResponseModel.data.isNotEmpty
                ? res.recentTicketsResponseModel.data[0].flagedTickets
                : [],
            openTickets: res.recentTicketsResponseModel.data.isNotEmpty
                ? res.recentTicketsResponseModel.data[0].openTickets
                : [],
          ),
        ),
      );
    } catch (e) {
      state.copyWith(recentStatus: BlocStatus.error, errorMsg: 'Error: $e');
    }
  }

  void updateFlagEvent(
    UpdateFlagEvent event,
    Emitter<TicketDetailsTabState> emit,
  ) async {
    try {
      emit(
        state.copyWith(
            ticketNoFlaggedStatus: event.ticketNo,
            flaggedStatus: BlocStatus.loading),
      );

      String ceName = await SharedPrefUtils.getString('ce_name') ?? "";
      var response = await ticketDetailsTabUseCase.updateFlagged(
          params: UseCaseRequestModel(
              body: flaggedTicketRequestModelToJson(FlaggedTicketRequestModel(
                  ceUserId: ceName,
                  ticketNumber: event.ticketNo,
                  flagStatus: event.isFlagged))));
      response.fold(
        (fail) => emit(
          state.copyWith(
            ticketNoFlaggedStatus: "",
            errorMsg: fail.message,
          ),
        ),
        (res) => emit(
          state.copyWith(
            flaggedStatus: BlocStatus.success,
            ticketNoFlaggedStatus: "",
          ),
        ),
      );
    } catch (e) {
      state.copyWith(
          ticketHistoryStatus: BlocStatus.error, errorMsg: 'Error: $e');
    }
  }

  void updateCeName(
    UpdateCEName event,
    Emitter<TicketDetailsTabState> emit,
  ) async {
    try {
      emit(
        state.copyWith(updateCeNameStatus: BlocStatus.loading),
      );

      String ceName = await SharedPrefUtils.getString('ce_name') ?? "";

      emit(
        state.copyWith(ceName: ceName, updateCeNameStatus: BlocStatus.success),
      );
    } catch (e) {
      state.copyWith(
          updateCeNameStatus: BlocStatus.error, errorMsg: 'Error: $e');
    }
  }

  DateTime customFormatDate(String dateStr) {
    String result = "";
    if (dateStr.contains('Today | ')) {
      result = dateStr.replaceAll('Today | ', '');
    } else if (dateStr.contains('Yesterday | ')) {
      result = dateStr.replaceAll('Yesterday | ', '');
    } else {
      result = dateStr;
    }

    print("customFormatDate $result");
    DateFormat inputFormat = DateFormat("d MMM ''yy");
    try {
      DateTime dateTime = inputFormat.parse(result.trim());
      return dateTime;
    } catch (e) {
      print("DateFormat Error : $e");
      return DateTime.now();
    }
  }
}
