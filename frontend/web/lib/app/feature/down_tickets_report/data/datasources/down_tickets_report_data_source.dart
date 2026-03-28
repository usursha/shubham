import 'dart:convert';

import 'package:flutter_framework/app/core/http_helper/api_response_status_model.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/http_helper/web_http_client_manager.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/core/common/api_endpoints.dart';
import 'package:ops360/app/feature/down_tickets_report/domain/entities/down_ticket_report.dart';
import 'package:ops360/app/feature/down_tickets_report/data/models/down_ticket_report_model.dart';
import 'package:ops360/app/feature/down_tickets_report/data/models/down_tickets_filter_model.dart';
import 'package:ops360/app/feature/down_tickets_report/domain/entities/down_tickets_report_filter.dart';

import '../../../../core/common/api_header.dart';

abstract class DownTicketsReportDataSource {
  Future<RequestStatus<DownTicketsFilter>> getDownTicketsFilters(
      {required UseCaseRequestModel useCaseRequestModel});

  Future<RequestStatus<DownTicketReportResponse>> getDownReports(
      {required UseCaseRequestModel useCaseRequestModel});

  Future<RequestStatus<List<String>>> getDownTicketsSearchData(
      {required UseCaseRequestModel useCaseRequestModel});

  Future<RequestStatus<String>> exportDownTicketsReport(
      {required UseCaseRequestModel useCaseRequestModel});
}

class DownTicketsReportDataSourceImpl implements DownTicketsReportDataSource {
  final WebHttpClientManager webHttpClientManager;

  DownTicketsReportDataSourceImpl({required this.webHttpClientManager});
  @override
  Future<RequestStatus<DownTicketsFilter>> getDownTicketsFilters(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();
      APIResponseStatusModel response = await webHttpClientManager.postAPI(
        apiURL: ApiEndpoints.downReportFilter,
        header: header,
        body: jsonEncode(useCaseRequestModel.body),
      );
      print("getPhotoVideo ${response.body}");
      if (response.status == APIResponseStatusModel.success) {
        // print("response.body! ${response.body!}");
        var res = DownTicketsFilterModel.fromJson(response.body);

        return RequestStatus<DownTicketsFilter>(
          RequestStatus.SUCCESS,
          null,
          res,
        );
      } else {
        return RequestStatus<DownTicketsFilter>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      return RequestStatus<DownTicketsFilter>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<DownTicketReportResponse>> getDownReports(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();
      APIResponseStatusModel response = await webHttpClientManager.postAPI(
        apiURL: ApiEndpoints.downReports,
        header: header,
        body: jsonEncode(useCaseRequestModel.body),
      );
      print("getPhotoVideo ${response.status}");
      if (response.status == APIResponseStatusModel.success) {
        //
        // print("response.body! ${response.body!['data']}");
        var res = DownTicketReportResponseModel.fromJson(response.body);

        return RequestStatus<DownTicketReportResponse>(
          RequestStatus.SUCCESS,
          null,
          res,
        );
      } else {
        return RequestStatus<DownTicketReportResponse>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      return RequestStatus<DownTicketReportResponse>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<String>> exportDownTicketsReport(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();
      APIResponseStatusModel response = await webHttpClientManager.postAPI(
        apiURL: ApiEndpoints.exportReport(
            useCaseRequestModel.query!['format'] ?? ''),
        header: header,
        body: jsonEncode(useCaseRequestModel.body),
      );
      print("GetReportData for downtime tickets ${response.status}");
      if (response.status == APIResponseStatusModel.success) {
        var res = response.body;
        if (res == null || res.isEmpty) {
          return RequestStatus<String>(
            RequestStatus.FAILURE,
            response.message,
            null,
          );
        }
        return RequestStatus<String>(
          RequestStatus.SUCCESS,
          null,
          res,
        );
      } else {
        return RequestStatus<String>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      return RequestStatus<String>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<List<String>>> getDownTicketsSearchData(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();
      APIResponseStatusModel response = await webHttpClientManager.postAPI(
        apiURL: ApiEndpoints.downReportsSerachData,
        header: header,
        body: jsonEncode(useCaseRequestModel.body),
      );
      print("GetReportData for downtime tickets ${response.status}");
      if (response.status == APIResponseStatusModel.success) {
        var res = List<String>.from(response.body);

        return RequestStatus<List<String>>(
          RequestStatus.SUCCESS,
          null,
          res,
        );
      } else {
        return RequestStatus<List<String>>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      return RequestStatus<List<String>>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }
}
