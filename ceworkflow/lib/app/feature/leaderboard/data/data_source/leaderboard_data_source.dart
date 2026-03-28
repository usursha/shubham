import 'dart:convert';

import 'package:ceworkflow/app/config/consts_strings.dart';
import 'package:ceworkflow/app/core/api_endpoints.dart';
import 'package:ceworkflow/app/core/api_header.dart';
import 'package:ceworkflow/app/feature/leaderboard/data/models/apply_filter_response_model.dart';
import 'package:ceworkflow/app/feature/leaderboard/data/models/load_filter_data_response_data.dart';
import 'package:ceworkflow/app/feature/leaderboard/data/models/month_year_response_model.dart';
import 'package:ceworkflow/app/feature/leaderboard/domain/entities/apply_filter_data_entity.dart';
import 'package:ceworkflow/app/feature/leaderboard/domain/entities/load_filter_data_entity.dart';
import 'package:ceworkflow/app/feature/leaderboard/domain/entities/month_year_entity.dart';
import 'package:ceworkflow/app/utils/environment.dart';
import 'package:flutter_framework/app/core/http_helper/api_response_status_model.dart';
import 'package:flutter_framework/app/core/http_helper/http_client.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';

abstract class LeaderBoardDataSource {
  Future<RequestStatus<MonthYearEntity>> getMonthYearData({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<RequestStatus<LoadFilterDataEntity>> loadFilterData({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<RequestStatus<ApplyFilterDataEntity>> applyFilterData({
    required UseCaseRequestModel useCaseRequestModel,
  });
}

class LeaderBoardDataSourceImpl extends LeaderBoardDataSource {
  HttpClientManager httpClientManager;

  LeaderBoardDataSourceImpl({required this.httpClientManager});

  @override
  Future<RequestStatus<MonthYearEntity>> getMonthYearData({
    required UseCaseRequestModel useCaseRequestModel,
    bool isTestCaseRun = false,
  }) async {
    try {
      String certificatePath = CommonStrings.uatCertificate;
      if (FlavorConfig.isProduction()) {
        certificatePath = CommonStrings.prodCertificate;
      }
      var header = await ApiHeader.getHeader(isTestCaseRun: isTestCaseRun);
      APIResponseStatusModel response = await httpClientManager.getAPI(
          apiURL: APIEndPoints().LeaderboardMonthYearURL, header: header, onSecurity: true, certificatePath: certificatePath);
      if (response.status == APIResponseStatusModel.success) {
        // String dummy_response = await rootBundle.loadString('assets/dummy_json/month_year_response.json');
        // var res = monthYearResponseModelFromJson(dummy_response);
        var res = monthYearResponseModelFromJson(jsonEncode(response.body));
        MonthYearEntity data = MonthYearEntity(monthYearList: res);
        return RequestStatus<MonthYearEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<MonthYearEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      return RequestStatus<MonthYearEntity>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<LoadFilterDataEntity>> loadFilterData({required UseCaseRequestModel useCaseRequestModel, bool isTestCaseRun = false}) async {
    try {
      String certificatePath = CommonStrings.uatCertificate;
      if (FlavorConfig.isProduction()) {
        certificatePath = CommonStrings.prodCertificate;
      }
      var header = await ApiHeader.getHeader(isTestCaseRun: isTestCaseRun);
      APIResponseStatusModel response = await httpClientManager.postAPI(
          apiURL: APIEndPoints().LeaderboardLoadFilterDataURL,
          header: header,
          body: useCaseRequestModel.body,
          onSecurity: true,
          certificatePath: certificatePath);
      if (response.status == APIResponseStatusModel.success) {
        // String dummy_response = await rootBundle.loadString('assets/dummy_json/load_filter_data_response.json');
        // var res = loadFilterDataResponseModelFromJson(dummy_response);
        var res = loadFilterDataResponseModelFromJson(jsonEncode(response.body));
        LoadFilterDataEntity data = LoadFilterDataEntity(
            sortDataList: res.sortDataList, cityDataDtoList: res.cityDataDtoList, stateDtoList: res.stateDtoList, zoneDataList: res.zoneDataList);
        return RequestStatus<LoadFilterDataEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<LoadFilterDataEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      return RequestStatus<LoadFilterDataEntity>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<ApplyFilterDataEntity>> applyFilterData({required UseCaseRequestModel useCaseRequestModel, bool isTestCaseRun = false}) async {
    try {
      String certificatePath = CommonStrings.uatCertificate;
      if (FlavorConfig.isProduction()) {
        certificatePath = CommonStrings.prodCertificate;
      }
      var header = await ApiHeader.getHeader(isTestCaseRun: isTestCaseRun);
      APIResponseStatusModel response = await httpClientManager.postAPI(
          apiURL: APIEndPoints().LeaderboardApplyFilterDataURL,
          header: header,
          body: useCaseRequestModel.body,
          onSecurity: true,
          certificatePath: certificatePath);
      if (response.status == APIResponseStatusModel.success) {
        // String dummy_response = await rootBundle.loadString('assets/dummy_json/apply_filter.json');
        // var res = applyFilterDataResponseModelFromJson(dummy_response);
        var res = applyFilterDataResponseModelFromJson(jsonEncode(response.body));
        ApplyFilterDataEntity data = ApplyFilterDataEntity(count: res.count, records: res.records);
        return RequestStatus<ApplyFilterDataEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<ApplyFilterDataEntity>(
          RequestStatus.FAILURE,
          response.message!.isEmpty ? "No Data Found" : response.message,
          null,
        );
      }
    } catch (e) {
      return RequestStatus<ApplyFilterDataEntity>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }
}
