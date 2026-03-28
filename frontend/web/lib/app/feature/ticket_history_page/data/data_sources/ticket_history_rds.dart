import 'dart:convert';
import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter_framework/app/core/http_helper/api_response_status_model.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/http_helper/web_http_client_manager.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/Data/Remote/Network/retrofit/api_calls.dart';
import 'package:ops360/app/core/common/api_endpoints.dart';
import 'package:ops360/app/core/common/api_header.dart';
import 'package:ops360/app/feature/index_of_tickets/data/models/index_of_ticket_search_suggestion_response_model.dart';
import 'package:ops360/app/feature/index_of_tickets/domain/entities/index_of_ticket_search_suggestion_entity.dart';
import 'package:ops360/app/feature/ticket_history_page/data/models/ticket_history_response_model.dart';
import 'package:ops360/app/feature/ticket_history_page/domain/entities/ticket_history_entity.dart';

abstract class TicketHistoryDataSource {
  Future<RequestStatus<TicketHistoryEntity>> getTicketList({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<RequestStatus<IndexOfTicketsSearchSuggestionEntity>> getSearchList({
    required UseCaseRequestModel useCaseRequestModel,
  });
}

class TicketHistoryDataSourceImpl extends TicketHistoryDataSource {
  WebHttpClientManager webHttpClientManager;

  TicketHistoryDataSourceImpl({required this.webHttpClientManager});

  @override
  Future<RequestStatus<TicketHistoryEntity>> getTicketList(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      APIResponseStatusModel response = await webHttpClientManager.postAPI(
          apiURL: ApiEndpoints.ticketHistoryUrl,
          header: header,
          body: useCaseRequestModel.body);

      if (response.status == APIResponseStatusModel.success) {
        var res = ticketHistoryResponseModelFromJson(jsonEncode(response.body));
        TicketHistoryEntity data = TicketHistoryEntity(
            totalCount: res.totalCount,
            groupedTicketHistory: res.groupedTicketHistory);
        return RequestStatus<TicketHistoryEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<TicketHistoryEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getListing Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<TicketHistoryEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<IndexOfTicketsSearchSuggestionEntity>> getSearchList(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      APIResponseStatusModel response = await webHttpClientManager.postAPI(
          apiURL: ApiEndpoints.ticketHistorySearchUrl,
          header: header,
          body: useCaseRequestModel.body);

      if (response.status == APIResponseStatusModel.success) {
        var res = indexOfTicketSearchSuggestionResponseModelFromJson(
            jsonEncode(response.body));
        IndexOfTicketsSearchSuggestionEntity data =
            IndexOfTicketsSearchSuggestionEntity(searchList: res);
        return RequestStatus<IndexOfTicketsSearchSuggestionEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<IndexOfTicketsSearchSuggestionEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getListing Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<IndexOfTicketsSearchSuggestionEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }
}
