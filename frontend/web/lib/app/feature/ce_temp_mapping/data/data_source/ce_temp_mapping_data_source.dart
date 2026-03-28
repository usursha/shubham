import 'dart:convert';
import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter_framework/app/core/api_response/api_response.dart';
import 'package:flutter_framework/app/core/http_helper/api_response_status_model.dart';
import 'package:flutter_framework/app/core/http_helper/web_http_client_manager.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import '../../../../core/common/api_endpoints.dart';
import '../../../../core/common/api_header.dart';
import '../../domain/entities/ce_mapping_details_entity.dart';
import '../models/ce_mapping_details_response.dart';

abstract class CeTempMappingDataSource {
  Future<RequestStatus<CeMappingDetailsEntity>> getCeMappingDetails({required UseCaseRequestModel useCaseRequestModel});
}

class CeTempMappingDataSourceImpl extends CeTempMappingDataSource {
  WebHttpClientManager webHttpClientManager;

  CeTempMappingDataSourceImpl({required this.webHttpClientManager});

  @override
  Future<RequestStatus<CeMappingDetailsEntity>> getCeMappingDetails({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      debugPrint("header--- $header");
      // print("api--- ${ApiEndpoints.monthListUrl}");
       print("request body --- ${useCaseRequestModel.body}");
      APIResponseStatusModel response =
          await webHttpClientManager.postAPI(apiURL: ApiEndpoints.tempCeLeaveList, header: header, body: useCaseRequestModel.body);
         print("getTotalTeamMembers response123 --- $response");
      List<CeTempMappingDetailsResponseModel> data = ceMappingDetailsResponseModelFromJson(json.encode(response.body));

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
}
