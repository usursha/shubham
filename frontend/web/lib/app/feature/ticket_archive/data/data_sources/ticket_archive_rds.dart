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
import 'package:ops360/app/feature/ticket_archive/data/models/ticket_archive_download_response_model.dart';
import 'package:ops360/app/feature/ticket_archive/data/models/ticket_archive_dropdown_list_response_model.dart';
import 'package:ops360/app/feature/ticket_archive/domain/entities/ticket_archive_download_entity.dart';
import 'package:ops360/app/feature/ticket_archive/domain/entities/ticket_archive_entity.dart';

abstract class TicketArchiveDataSource {
  Future<RequestStatus<TicketArchiveEntity>> getDropdownData({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<RequestStatus<TicketArchiveDownloadEntity>> downloadData({
    required UseCaseRequestModel useCaseRequestModel,
  });
}

class TicketArchiveDataSourceImpl extends TicketArchiveDataSource {
  WebHttpClientManager webHttpClientManager;

  TicketArchiveDataSourceImpl({required this.webHttpClientManager});

  @override
  Future<RequestStatus<TicketArchiveEntity>> getDropdownData(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      APIResponseStatusModel response = await webHttpClientManager.postAPI(
          apiURL: ApiEndpoints.ticketArchiveDropdownListUrl,
          header: header,
          body: useCaseRequestModel.body);

      if (response.status == APIResponseStatusModel.success) {
        var res = ticketArchiveDropdownListResponseModelFromJson(
            jsonEncode(response.body));
        TicketArchiveEntity data = TicketArchiveEntity(
            bankName: res.bankName,
            atmId: res.atmId,
            channelExecutive: res.channelExecutive,
            ticketNumber: res.ticketNumber);
        return RequestStatus<TicketArchiveEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<TicketArchiveEntity>(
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

      return RequestStatus<TicketArchiveEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<TicketArchiveDownloadEntity>> downloadData(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();
      print("DS downloadData");

      APIResponseStatusModel response = await webHttpClientManager.postAPI(
          apiURL: ApiEndpoints.ticketArchiveDownloadUrl,
          header: header,
          body: useCaseRequestModel.body);
      print("DS downloadData - ${useCaseRequestModel.body}");
      if (response.status == APIResponseStatusModel.success) {
        var res = ticketArchiveDownloadResponseModelFromJson(
            jsonEncode(response.body));
        TicketArchiveDownloadEntity data =
            TicketArchiveDownloadEntity(message: res.message, data: res.data);
        return RequestStatus<TicketArchiveDownloadEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<TicketArchiveDownloadEntity>(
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

      return RequestStatus<TicketArchiveDownloadEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }
}
