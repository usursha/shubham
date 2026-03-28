import 'dart:convert';
import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter_framework/app/core/api_response/api_response.dart';
import 'package:flutter_framework/app/core/http_helper/api_response_status_model.dart';
import 'package:flutter_framework/app/core/http_helper/web_http_client_manager.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/temporary_mapping/manual_assigned/data/models/ce_mapping_details_response.dart' as mctm;
import 'package:ops360/app/feature/ce_temp_mapping/data/models/ce_mapping_details_response.dart' as ctm;

import '../../../../../../Data/Remote/Network/retrofit/api_calls.dart';
import '../../../../../core/common/api_endpoints.dart';
import '../../../../../core/common/api_header.dart';
import '../../../../ce_permanent_mapping/data/models/ce_permanent_mapping_filter_response_model.dart';
import '../../../../ce_permanent_mapping/domain/entities/ce_permanent_mapping_filter_entity.dart';
import '../../domain/entities/ce_details_entity.dart';
import '../../domain/entities/ce_mapping_details_entity.dart';
import '../../domain/entities/ce_temp_mapping_filter_entity.dart';
import '../../domain/entities/date_range_entity.dart';
import '../../domain/entities/secondary_ce_details_entity.dart';

import '../models/date_range_response_model.dart';
import '../models/secondary_ce_details_response.dart';

abstract class ManualAssignedCeDataSource {
  Future<RequestStatus<CeTempDetailsEntity>> getCeDetails({required UseCaseRequestModel useCaseRequestModel});

  Future<RequestStatus<DateRangeEntity>> getDateRangeMappedAtm({required UseCaseRequestModel useCaseRequestModel});

  Future<RequestStatus<SecondaryCeDetailsEntity>> getSecondaryCeData({required UseCaseRequestModel useCaseRequestModel});

  Future<RequestStatus<CeTempMappingFilterEntity>> getFilterData({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<RequestStatus<CeMappingDetailsEntity>> getCeMappingDetails({required UseCaseRequestModel useCaseRequestModel});
}

class ManualAssignedCeDataSourceImpl extends ManualAssignedCeDataSource {
  WebHttpClientManager webHttpClientManager;

  ManualAssignedCeDataSourceImpl({required this.webHttpClientManager});

  @override
  Future<RequestStatus<CeMappingDetailsEntity>> getCeMappingDetails({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      // debugPrint("header--- $header");
      // print("api--- ${ApiEndpoints.monthListUrl}");

      APIResponseStatusModel response =
          await webHttpClientManager.postAPI(apiURL: ApiEndpoints.tampCeAtmDetails, header: header, body: useCaseRequestModel.body);
      //   print("getTotalTeamMembers response --- $response");
      mctm.CeMappingListResponseModel data = mctm.ceMappingListResponseModelFromJson(json.encode(response.body));
      //   print("monthList data loaded $data");
      return await ApiResponseWrapper<CeMappingDetailsEntity>(
        response: response,
        methodName: "getTotalTeamMembers",
        decode: (res) => CeMappingDetailsEntity(ceMappingDetailsResponseModel: data),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getTotalTeamMembers Data Source  catch ${e.toString()}');
      }
      return RequestStatus<CeMappingDetailsEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<DateRangeEntity>> getDateRangeMappedAtm({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      // debugPrint("header--- $header");
      // print("api--- ${ApiEndpoints.leaderBoardDataUrl}");
      debugPrint("useCaseModel ${useCaseRequestModel.body}");
      APIResponseStatusModel response =
          await webHttpClientManager.postAPI(apiURL: ApiEndpoints.leaderBoardDataUrl, header: header, body: useCaseRequestModel.body);
      // print("getLeaderBoardData response --- $response");
      DateRangeMappedAtmResponseModel data = dateRangeMappedAtmResponseModelFromJson(json.encode(response.body));
      //  print("getLeaderBoardData response success $data");
      return await ApiResponseWrapper<DateRangeEntity>(
        response: response,
        methodName: "getTotalTeamMembers",
        decode: (res) => DateRangeEntity(dateRangeMappedAtmResponseModel: data),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getTotalTeamMembers Data Source  catch ${e.toString()}');
      }
      return RequestStatus<DateRangeEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<SecondaryCeDetailsEntity>> getSecondaryCeData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      //debugPrint("useCaseModel ${useCaseRequestModel.body}");
      APIResponseStatusModel response =
          await webHttpClientManager.postAPI(apiURL: ApiEndpoints.searchUrl, header: header, body: useCaseRequestModel.body);
      //  print("getLeaderBoardData response --- $response");
      List<SecondaryCeDetailsResponseModel> data = secondaryCeDetailsResponseModelFromJson(json.encode(response.body));
      // print("getLeaderBoardData response success $data");
      return await ApiResponseWrapper<SecondaryCeDetailsEntity>(
        response: response,
        methodName: "getTotalTeamMembers",
        decode: (res) => SecondaryCeDetailsEntity(secondaryCeDetailsResponseModel: data),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getTotalTeamMembers Data Source  catch ${e.toString()}');
      }
      return RequestStatus<SecondaryCeDetailsEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<CeTempMappingFilterEntity>> getFilterData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      APIResponseStatusModel response =
          await webHttpClientManager.postAPI(apiURL: ApiEndpoints.permanentCeMappingFilterURL, header: header, body: useCaseRequestModel.body);
      if (response.status == APIResponseStatusModel.success) {
        var res = cePermanentMappingFilterResponseModelFromJson(jsonEncode(response.body));
        CeTempMappingFilterEntity data = CeTempMappingFilterEntity(bankList: res.bankList, cityList: res.cityList);
        return RequestStatus<CeTempMappingFilterEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<CeTempMappingFilterEntity>(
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

      return RequestStatus<CeTempMappingFilterEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<CeTempDetailsEntity>> getCeDetails({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      // debugPrint("header--- $header");
      // print("api--- ${ApiEndpoints.monthListUrl}");

      APIResponseStatusModel response =
      await webHttpClientManager.postAPI(apiURL: ApiEndpoints.tempCeLeaveList, header: header,body: useCaseRequestModel.body);
      //   print("getTotalTeamMembers response --- $response");
      List<ctm.CeTempMappingDetailsResponseModel> data = ctm.ceMappingDetailsResponseModelFromJson(json.encode(response.body));

      return await ApiResponseWrapper<CeTempDetailsEntity>(
        response: response,
        methodName: "getTotalTeamMembers",
        decode: (res) => CeTempDetailsEntity(ceDetailsResponse: data),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getTotalTeamMembers Data Source  catch ${e.toString()}');
      }
      return RequestStatus<CeTempDetailsEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }
}
