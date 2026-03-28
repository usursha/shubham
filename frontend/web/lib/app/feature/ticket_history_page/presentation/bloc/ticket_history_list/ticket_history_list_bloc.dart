import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/bloc_helpers/state_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/Data/Local/shared_preference.dart';
import 'package:ops360/Utils/Constants/constants.dart' as c;
import 'package:ops360/app/feature/index_of_tickets/domain/entities/index_of_ticket_search_suggestion_entity.dart';
import 'package:ops360/app/feature/ticket_history_page/data/models/ticket_history_request_model.dart';
import 'package:ops360/app/feature/ticket_history_page/data/models/ticket_history_response_model.dart';
import 'package:ops360/app/feature/ticket_history_page/data/models/ticket_history_search_request_model.dart';
import 'package:ops360/app/feature/ticket_history_page/domain/entities/ticket_history_entity.dart';
import 'package:ops360/app/feature/ticket_history_page/domain/use_cases/ticket_history_list_uc.dart';
import 'package:ops360/app/feature/ticket_history_page/domain/use_cases/ticket_history_search_uc.dart';

part 'ticket_history_list_event.dart';
part 'ticket_history_list_state.dart';

class TicketHistoryBloc
    extends Bloc<TicketHistoryListEvent, TicketHistoryListState> {
  final TicketHistoryListUc ticketHistoryListUc;
  final TicketHistorySearchUc ticketHistorySearchUc;

  TicketHistoryBloc(
      {required this.ticketHistoryListUc, required this.ticketHistorySearchUc})
      : super(const TicketHistoryListState(status: BlocStatus.initial)) {
    on<LoadTicketHistoryList>((getListEvent));
    on<AppendTicketHistoryList>((appendIndexOfTicketList));
    on<LoadTicketHistorySearch>((loadTicketHistorySearch));
  }

  final ValueNotifier<int> selectedYearId = ValueNotifier(0);

  void getListEvent(
    LoadTicketHistoryList event,
    Emitter<TicketHistoryListState> emit,
  ) async {
    try {
      emit.call(state.copyWith(status: BlocStatus.loading));
      String userName =
          (await SharedPrefUtils.getString(c.UserDetails.userName)) ?? "";

      var response = await ticketHistoryListUc.call(
          params: UseCaseRequestModel(
              body: ticketHistoryRequestModelToJson(TicketHistoryRequestModel(
                  cmUserId: userName,
                  pageSize: 10,
                  pageNumber: 1,
                  flag: "Close",
                  searchText: event.searchTerms))));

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
            ticketHistoryEntity: res,
            ticketList: res.groupedTicketHistory,
          ));
        },
      );
    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void appendIndexOfTicketList(
    AppendTicketHistoryList event,
    Emitter<TicketHistoryListState> emit,
  ) async {
    try {
      emit.call(state.copyWith(isLazyLoading: true));
      String userName =
          (await SharedPrefUtils.getString(c.UserDetails.userName)) ?? "";

      int pageNumber = state.pageNumber + 1;
      var response = await ticketHistoryListUc.call(
          params: UseCaseRequestModel(
              body: ticketHistoryRequestModelToJson(TicketHistoryRequestModel(
                  cmUserId: userName,
                  pageSize: 10,
                  pageNumber: pageNumber,
                  flag: "Close",
                  searchText: event.searchTerms))));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            isLazyLoading: false,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          List<GroupedTicketHistory> records = List.of(state.ticketList ?? [])
            ..addAll(res.groupedTicketHistory ?? []);
          Map<String, List<TicketHistoryData>> groupedByRank = {};
          for (var group in records) {
            if (!groupedByRank.containsKey(group.date)) {
              groupedByRank[group.date ?? ""] = [];
            }
            groupedByRank[group.date]!.addAll(group.ticketData ?? []);
          }
          List<GroupedTicketHistory> groupedList =
              groupedByRank.entries.map((entry) {
            return GroupedTicketHistory(
                date: entry.key, ticketData: entry.value);
          }).toList();
          emit.call(state.copyWith(
            isLazyLoading: false,
            ticketList: groupedList,
            pageNumber: pageNumber,
          ));
        },
      );
    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void loadTicketHistorySearch(
    LoadTicketHistorySearch event,
    Emitter<TicketHistoryListState> emit,
  ) async {
    try {
      emit.call(state.copyWith(searchStatus: BlocStatus.loading));
      String userName =
          (await SharedPrefUtils.getString(c.UserDetails.userName)) ?? "";

      var response = await ticketHistorySearchUc.call(
          params: UseCaseRequestModel(
              body: ticketsHistoryRequestModelToJson(
                  TicketsHistoryRequestModel(cmUserId: userName))));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            searchStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          emit.call(state.copyWith(
            searchStatus: BlocStatus.success,
            indexOfTicketsSearchSuggestionEntity: res,
          ));
        },
      );
    } catch (e) {
      state.copyWith(
          searchStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }
}
