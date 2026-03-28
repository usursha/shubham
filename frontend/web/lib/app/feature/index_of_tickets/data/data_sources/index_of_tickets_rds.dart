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
import 'package:ops360/app/feature/index_of_tickets/data/models/index_of_tickets_list_response_model.dart';
import 'package:ops360/app/feature/index_of_tickets/domain/entities/index_of_ticket_search_suggestion_entity.dart';
import 'package:ops360/app/feature/index_of_tickets/domain/entities/index_of_tickets_list_entity.dart';

abstract class IndexOfTicketsDataSource {
  Future<RequestStatus<IndexOfTicketsListEntity>> getTicketList({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<RequestStatus<IndexOfTicketsSearchSuggestionEntity>> getSearchData({
    required UseCaseRequestModel useCaseRequestModel,
  });
}

class IndexOfTicketsDataSourceImpl extends IndexOfTicketsDataSource {
  WebHttpClientManager webHttpClientManager;

  IndexOfTicketsDataSourceImpl({required this.webHttpClientManager});

  @override
  Future<RequestStatus<IndexOfTicketsListEntity>> getTicketList(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      print("header--- $header");
      print("api--- ${ApiEndpoints.scorecardListing}");

      APIResponseStatusModel response = await webHttpClientManager.postAPI(
          apiURL: ApiEndpoints.indexOfTicketsListUrl,
          header: header,
          body: useCaseRequestModel.body);
      print("getListing response --- $response");

      if (response.status == APIResponseStatusModel.success) {
        // print("response.body! ${response.body!}");
        var res =
            indexOfTicketListResponsetModelFromJson(jsonEncode(response.body));
        IndexOfTicketsListEntity data = IndexOfTicketsListEntity(
            totalCount: res.totalCount, groupedTickets: res.groupedTickets);
        return RequestStatus<IndexOfTicketsListEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<IndexOfTicketsListEntity>(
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

      return RequestStatus<IndexOfTicketsListEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<IndexOfTicketsSearchSuggestionEntity>> getSearchData(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      print("header--- $header");
      print("api--- ${ApiEndpoints.scorecardListing}");

      APIResponseStatusModel response = await webHttpClientManager.postAPI(
          apiURL: ApiEndpoints.indexOfTicketsSearchSuggestionUrl,
          header: header,
          body: useCaseRequestModel.body);
      print("getListing response --- $response");

      if (response.status == APIResponseStatusModel.success) {
        // print("response.body! ${response.body!}");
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
