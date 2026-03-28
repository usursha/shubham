import 'dart:convert';

import 'package:flutter_framework/app/core/http_helper/api_response_status_model.dart';
import 'package:flutter_framework/app/core/http_helper/web_http_client_manager.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/core/common/api_endpoints.dart';
import 'package:ops360/app/core/common/api_header.dart';
import 'package:ops360/app/feature/ce_mapping/data/models/ce_list_response_model.dart';
import 'package:ops360/app/feature/ce_mapping/data/models/ce_mapping_atm_list_response_model.dart';
import 'package:ops360/app/feature/ce_mapping/data/models/submit_ce_mapping_response_model.dart';
import 'package:ops360/app/feature/ce_mapping/domain/entities/atm_list_entity.dart';
import 'package:ops360/app/feature/ce_mapping/domain/entities/ce_list_entity.dart';
import 'package:ops360/app/feature/ce_mapping/domain/entities/submit_ce_mapping_entity.dart';

abstract class CeMappingDataSource {
  Future<RequestStatus<CeListEntity>> getCeList({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<RequestStatus<AtmListEntity>> getAtmList({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<RequestStatus<SubmitCeMappingEntity>> submitCeMapping({
    required UseCaseRequestModel useCaseRequestModel,
  });
}

class CeMappingDataSourceImpl extends CeMappingDataSource {
  WebHttpClientManager webHttpClientManager;

  CeMappingDataSourceImpl({required this.webHttpClientManager});

  @override
  Future<RequestStatus<CeListEntity>> getCeList({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    try {
      var header = await ApiHeader.getHeader();
      APIResponseStatusModel response = await webHttpClientManager.postAPI(
        apiURL: ApiEndpoints.ceListURL,
        header: header,
        body: useCaseRequestModel.body,
      );
      if (response.status == APIResponseStatusModel.success) {
        var res = ceListResponseModelFromJson(jsonEncode(response.body!));
        CeListEntity data = CeListEntity(ceList: res);
        return RequestStatus<CeListEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<CeListEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      return RequestStatus<CeListEntity>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<AtmListEntity>> getAtmList({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    try {
      var header = await ApiHeader.getHeader();

      APIResponseStatusModel response = await webHttpClientManager.postAPI(
        apiURL: ApiEndpoints.atmListURL,
        header: header,
        body: useCaseRequestModel.body,
      );
      print("response.status ${response.status}");

      if (response.status == APIResponseStatusModel.success) {
        var res =
            ceMappingAtmListResponseModelFromJson(jsonEncode(response.body!));
        print("length ${res.length}");
        AtmListEntity data = AtmListEntity(atmList: res);
        return RequestStatus<AtmListEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<AtmListEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      return RequestStatus<AtmListEntity>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<SubmitCeMappingEntity>> submitCeMapping(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      APIResponseStatusModel response = await webHttpClientManager.postAPI(
        apiURL: ApiEndpoints.submitMappingListURL,
        header: header,
        body: useCaseRequestModel.body,
      );

      if (response.status == APIResponseStatusModel.success) {
        var res =
            submitCeMappingResponseModelFromJson(jsonEncode(response.body));
        return RequestStatus<SubmitCeMappingEntity>(
          RequestStatus.SUCCESS,
          null,
          SubmitCeMappingEntity(data: res),
        );
      } else {
        return RequestStatus<SubmitCeMappingEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      return RequestStatus<SubmitCeMappingEntity>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }
}
