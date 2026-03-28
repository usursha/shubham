import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_framework/app/core/http_helper/api_response_status_model.dart';
import 'package:flutter_framework/app/core/http_helper/web_http_client_manager.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/Data/Local/shared_preference.dart';
import 'package:ops360/app/core/common/api_endpoints.dart';
import 'package:ops360/app/core/common/api_header.dart';
import 'package:ops360/app/core/constants/api_constants.dart';
import 'package:ops360/app/feature/ce_mapping/data/models/ce_list_response_model.dart';
import 'package:ops360/app/feature/ce_mapping/data/models/ce_mapping_atm_list_response_model.dart';
import 'package:ops360/app/feature/ce_mapping/data/models/submit_ce_mapping_response_model.dart';
import 'package:ops360/app/feature/ce_mapping/domain/entities/atm_list_entity.dart';
import 'package:ops360/app/feature/ce_mapping/domain/entities/ce_list_entity.dart';
import 'package:ops360/app/feature/ce_mapping/domain/entities/submit_ce_mapping_entity.dart';
import 'package:ops360/app/feature/ticket_details_tab/data/models/flagged_ticket_response_model.dart';
import 'package:ops360/app/feature/ticket_details_tab/data/models/recent_ticket_response_model.dart';
import 'package:ops360/app/feature/ticket_details_tab/domain/entities/flagged_ticket_entity.dart';
import 'package:ops360/app/feature/ticket_details_tab/domain/entities/recent_ticket_entity.dart';
import 'package:ops360/app/feature/ticket_details_tab/domain/entities/ticket_details_tab_entity.dart';
import 'package:ops360/app/feature/ticket_details_tab/data/models/n_ticket_history_response_model.dart';

abstract class TicketDetailsTabDataSource {
  Future<RequestStatus<TicketDetailsTabEntity>> getNTicketHistory({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<RequestStatus<RecentTicketEntity>> getRecentTickets({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<RequestStatus<FlaggedTicketEntity>> updateFlagged({
    required UseCaseRequestModel useCaseRequestModel,
  });
}

class TicketDetailsTabDataSourceImpl extends TicketDetailsTabDataSource {
  WebHttpClientManager webHttpClientManager;

  TicketDetailsTabDataSourceImpl({required this.webHttpClientManager});

  @override
  Future<RequestStatus<TicketDetailsTabEntity>> getNTicketHistory({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    try {
      var header = await ApiHeader.getHeader();
      http.Response response =
          await http.post(Uri.parse(ApiEndpoints.nTicketHistoryURL), headers: header, body: useCaseRequestModel.body);
      if (response.statusCode == 200) {
        var res = nTicketHistoryResponseModelFromJson(response.body);
        return RequestStatus<TicketDetailsTabEntity>(
          RequestStatus.SUCCESS,
          null,
          TicketDetailsTabEntity(nTicketHistoryResponseModel: res),
        );
      } else {
        return RequestStatus<TicketDetailsTabEntity>(
          RequestStatus.FAILURE,
          "Something went wrong",
          null,
        );
      }
    } catch (e) {
      return RequestStatus<TicketDetailsTabEntity>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<RecentTicketEntity>> getRecentTickets({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    try {
      String atmId = await SharedPrefUtils.getString('atmId') ?? "";
      String ceName = await SharedPrefUtils.getString('ce_name') ?? "";
      var header = await ApiHeader.getHeader();
      http.Response response =
          await http.get(Uri.parse("${ApiEndpoints.recentTicketsURL}/$atmId/$ceName"), headers: header);

      if (response.statusCode == 200) {
        var res = recentTicketsResponseModelFromJson(response.body);
        return RequestStatus<RecentTicketEntity>(
          RequestStatus.SUCCESS,
          null,
          RecentTicketEntity(recentTicketsResponseModel: res),
        );
      } else {
        return RequestStatus<RecentTicketEntity>(
          RequestStatus.FAILURE,
          "Something went wrong",
          null,
        );
      }
    } catch (e) {
      return RequestStatus<RecentTicketEntity>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<FlaggedTicketEntity>> updateFlagged({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    try {
      var header = await ApiHeader.getHeader();
      http.Response response = await http.put(Uri.parse(ApiEndpoints.updateFlaggedStatusURL),
          headers: header, body: useCaseRequestModel.body);

      if (response.statusCode == 200) {
        var res = flaggedTicketResponseModelFromJson(response.body);
        return RequestStatus<FlaggedTicketEntity>(
          RequestStatus.SUCCESS,
          null,
          FlaggedTicketEntity(flaggedTicketResponseModel: res),
        );
      } else {
        return RequestStatus<FlaggedTicketEntity>(
          RequestStatus.FAILURE,
          "Something went wrong",
          null,
        );
      }
    } catch (e) {
      return RequestStatus<FlaggedTicketEntity>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }
}
