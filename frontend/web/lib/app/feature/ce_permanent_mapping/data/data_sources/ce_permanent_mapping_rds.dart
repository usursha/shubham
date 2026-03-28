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
import 'package:ops360/app/feature/ce_permanent_mapping/data/models/ce_permanent_mapping_data_response_model.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/data/models/ce_permanent_mapping_exited_list_response_model.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/data/models/ce_permanent_mapping_filter_response_model.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/data/models/ce_permanent_mapping_primary_ce_response_model.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/data/models/ce_permanent_mapping_secondary_ce_response_model.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/entities/ce_permanent_mapping_data_entity.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/entities/ce_permanent_mapping_exited_list_entity.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/entities/ce_permanent_mapping_filter_entity.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/entities/ce_permanent_mapping_primary_ce_entity.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/entities/ce_permanent_mapping_secondary_ce_entity.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/entities/ce_permanent_mapping_submit_entity.dart';

abstract class CePermanentMappingDataSource {
  Future<RequestStatus<CePermanentMappingExitedListEntity>> getExitedCeList({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<RequestStatus<CePermanentMappingPrimaryCeEntity>> getPrimaryCeDetails({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<RequestStatus<CePermanentMappingSecondaryCeEntity>> getSecondaryCeList({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<RequestStatus<CePermanentMappingDataEntity>> getMappingData({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<RequestStatus<CePermanentMappingFilterEntity>> getFilterData({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<RequestStatus<CePermanentMappingSubmitEntity>> submitMapping({
    required UseCaseRequestModel useCaseRequestModel,
  });
}

class CePermanentMappingDataSourceImpl extends CePermanentMappingDataSource {
  WebHttpClientManager webHttpClientManager;

  CePermanentMappingDataSourceImpl({required this.webHttpClientManager});

  @override
  Future<RequestStatus<CePermanentMappingExitedListEntity>> getExitedCeList({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      APIResponseStatusModel response = await webHttpClientManager.getAPI(apiURL: ApiEndpoints.permanentCeMappingExitedCeListURL, header: header);
      if (response.status == APIResponseStatusModel.success) {
        var res = cePermanentMappingExitedCeListResponseModelFromJson(jsonEncode(response.body));
        CePermanentMappingExitedListEntity data = CePermanentMappingExitedListEntity(exitedCeList: res);
        return RequestStatus<CePermanentMappingExitedListEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<CePermanentMappingExitedListEntity>(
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

      return RequestStatus<CePermanentMappingExitedListEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<CePermanentMappingPrimaryCeEntity>> getPrimaryCeDetails({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      APIResponseStatusModel response = await webHttpClientManager.getAPI(
          apiURL: "${ApiEndpoints.permanentCeMappingPrimaryCeDetailsURL}/${useCaseRequestModel.body}", header: header);
      if (response.status == APIResponseStatusModel.success) {
        var res = cePermanentMappingPrimaryCeResponseModelFromJson(jsonEncode(response.body));
        CePermanentMappingPrimaryCeEntity data = CePermanentMappingPrimaryCeEntity(primaryCe: res);
        return RequestStatus<CePermanentMappingPrimaryCeEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<CePermanentMappingPrimaryCeEntity>(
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

      return RequestStatus<CePermanentMappingPrimaryCeEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<CePermanentMappingSecondaryCeEntity>> getSecondaryCeList({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      APIResponseStatusModel response =
          await webHttpClientManager.postAPI(apiURL: ApiEndpoints.permanentCeMappingSecondaryCesURL, header: header, body: useCaseRequestModel.body);
      if (response.status == APIResponseStatusModel.success) {
        var res = cePermanentMappingSecondaryCeResponseModelFromJson(jsonEncode(response.body));
        CePermanentMappingSecondaryCeEntity data = CePermanentMappingSecondaryCeEntity(secondaryCEs: res);
        return RequestStatus<CePermanentMappingSecondaryCeEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<CePermanentMappingSecondaryCeEntity>(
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

      return RequestStatus<CePermanentMappingSecondaryCeEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<CePermanentMappingDataEntity>> getMappingData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      APIResponseStatusModel response =
          await webHttpClientManager.postAPI(apiURL: ApiEndpoints.permanentCeMappingDataListURL, header: header, body: useCaseRequestModel.body);
      if (response.status == APIResponseStatusModel.success) {
        var res = cePermanentMappingDataResponseModelFromJson(jsonEncode(response.body));
        CePermanentMappingDataEntity data = CePermanentMappingDataEntity(data: res);
        return RequestStatus<CePermanentMappingDataEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<CePermanentMappingDataEntity>(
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

      return RequestStatus<CePermanentMappingDataEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<CePermanentMappingFilterEntity>> getFilterData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      APIResponseStatusModel response =
          await webHttpClientManager.postAPI(apiURL: ApiEndpoints.permanentCeMappingFilterURL, header: header, body: useCaseRequestModel.body);
      if (response.status == APIResponseStatusModel.success) {
        var res = cePermanentMappingFilterResponseModelFromJson(jsonEncode(response.body));
        CePermanentMappingFilterEntity data = CePermanentMappingFilterEntity(bankList: res.bankList, cityList: res.cityList);
        return RequestStatus<CePermanentMappingFilterEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<CePermanentMappingFilterEntity>(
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

      return RequestStatus<CePermanentMappingFilterEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<CePermanentMappingSubmitEntity>> submitMapping({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      APIResponseStatusModel response =
          await webHttpClientManager.postAPI(apiURL: ApiEndpoints.permanentCeMappingSubmitURL, header: header, body: useCaseRequestModel.body);
      if (response.status == APIResponseStatusModel.success) {
        CePermanentMappingSubmitEntity data = CePermanentMappingSubmitEntity(message: response.body);
        return RequestStatus<CePermanentMappingSubmitEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<CePermanentMappingSubmitEntity>(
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

      return RequestStatus<CePermanentMappingSubmitEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }
}
