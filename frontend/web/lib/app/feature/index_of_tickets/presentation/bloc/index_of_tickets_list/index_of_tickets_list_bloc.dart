import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/bloc_helpers/state_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/Data/Local/shared_preference.dart';
import 'package:ops360/Utils/Constants/constants.dart' as c;
import 'package:ops360/app/feature/index_of_tickets/data/models/index_of_ticket_list_request_model.dart';
import 'package:ops360/app/feature/index_of_tickets/data/models/index_of_ticket_search_suggestions_request_model.dart';
import 'package:ops360/app/feature/index_of_tickets/data/models/index_of_tickets_list_response_model.dart';
import 'package:ops360/app/feature/index_of_tickets/domain/entities/index_of_ticket_search_suggestion_entity.dart';
import 'package:ops360/app/feature/index_of_tickets/domain/entities/index_of_tickets_list_entity.dart';
import 'package:ops360/app/feature/index_of_tickets/domain/use_cases/index_of_ticket_search_suggestion_uc.dart';
import 'package:ops360/app/feature/index_of_tickets/domain/use_cases/index_of_tickets_list_uc.dart';

part 'index_of_tickets_list_event.dart';
part 'index_of_tickets_list_state.dart';

class IndexOfTicketsListBloc
    extends Bloc<IndexOfTicketsListEvent, IndexOfTicketsListState> {
  final IndexOfTicketsListUc indexOfTicketsListUc;
  final IndexOfTicketsSearchSuggestionUc indexOfTicketsSearchSuggestionUc;

  IndexOfTicketsListBloc(
      {required this.indexOfTicketsListUc,
      required this.indexOfTicketsSearchSuggestionUc})
      : super(const IndexOfTicketsListState(status: BlocStatus.initial)) {
    on<LoadIndexOfTicketList>((getListEvent));
    on<AppendIndexOfTicketList>((appendIndexOfTicketList));
    on<LoadSearchSuggestionEvent>((loadSearchSuggestionEvent));
  }

  final ValueNotifier<int> selectedYearId = ValueNotifier(0);

  void getListEvent(
    LoadIndexOfTicketList event,
    Emitter<IndexOfTicketsListState> emit,
  ) async {
    try {
      emit.call(state.copyWith(status: BlocStatus.loading));
      String userName =
          (await SharedPrefUtils.getString(c.UserDetails.userName)) ?? "";

      var response = await indexOfTicketsListUc.call(
          params: UseCaseRequestModel(
              body: indexOfTicketListRequestModelToJson(
                  IndexOfTicketListRequestModel(
                      cmUserId: userName,
                      pageSize: 10,
                      pageNumber: 1,
                      flag: event.isOpenTicket ? "open" : "close",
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
            indexOfTicketsListEntity: res,
            openTicketCount:
                event.isOpenTicket ? res.totalCount : state.openTicketCount,
            closeTicketCount:
                !event.isOpenTicket ? res.totalCount : state.closeTicketCount,
            openTicketList: event.isOpenTicket
                ? res.groupedTickets ?? []
                : state.openTicketList,
            closeTicketList: !event.isOpenTicket
                ? res.groupedTickets ?? []
                : state.closeTicketList,
          ));
        },
      );
    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void appendIndexOfTicketList(
    AppendIndexOfTicketList event,
    Emitter<IndexOfTicketsListState> emit,
  ) async {
    try {
      emit.call(state.copyWith(isLazyLoading: true));
      String userName =
          (await SharedPrefUtils.getString(c.UserDetails.userName)) ?? "";

      int pageNumber = event.isOpenTicket
          ? state.openTicketPageNumber + 1
          : state.closeTicketPageNumber + 1;
      var response = await indexOfTicketsListUc.call(
          params: UseCaseRequestModel(
              body: indexOfTicketListRequestModelToJson(
                  IndexOfTicketListRequestModel(
                      cmUserId: userName,
                      pageSize: 10,
                      pageNumber: pageNumber,
                      flag: event.isOpenTicket ? "open" : "close",
                      searchText: event.searchTerms))));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            isLazyLoading: false,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          List<GroupedTicket> records = List.of(event.isOpenTicket
              ? state.openTicketList ?? []
              : state.closeTicketList ?? [])
            ..addAll(res.groupedTickets ?? []);
          Map<String, List<IndexOfTicketData>> groupedByRank = {};
          for (var group in records) {
            if (!groupedByRank.containsKey(group.date)) {
              groupedByRank[group.date ?? ""] = [];
            }
            groupedByRank[group.date]!.addAll(group.ticketData ?? []);
          }
          List<GroupedTicket> groupedList = groupedByRank.entries.map((entry) {
            return GroupedTicket(date: entry.key, ticketData: entry.value);
          }).toList();
          emit.call(state.copyWith(
            isLazyLoading: false,
            openTicketList:
                event.isOpenTicket ? groupedList : state.openTicketList,
            closeTicketList:
                !event.isOpenTicket ? groupedList : state.closeTicketList,
            openTicketPageNumber:
                event.isOpenTicket ? pageNumber : state.openTicketPageNumber,
            closeTicketPageNumber:
                !event.isOpenTicket ? pageNumber : state.closeTicketPageNumber,
          ));
        },
      );
    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void loadSearchSuggestionEvent(
    LoadSearchSuggestionEvent event,
    Emitter<IndexOfTicketsListState> emit,
  ) async {
    try {
      emit.call(state.copyWith(searchStatus: BlocStatus.loading));
      String userName =
          (await SharedPrefUtils.getString(c.UserDetails.userName)) ?? "";

      var response = await indexOfTicketsSearchSuggestionUc.call(
          params: UseCaseRequestModel(
              body: indexOfTicketSearchSuggestionRequestModelToJson(
                  IndexOfTicketSearchSuggestionRequestModel(
                      cmUserId: userName,
                      flag: event.isOpenTicket ? "open" : "close"))));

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
