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
import 'package:ops360/app/feature/ce_permanent_mapping/data/models/ce_permanent_mapping_primary_ce_response_model.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/data/models/ce_permanent_mapping_secondary_ce_response_model.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/data/data.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/data/models/active_leaves_model.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/data/models/atm_mapped_model.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/data/models/filters_model.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/data/models/modify_ce_mapping_data_response_model.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/data/models/reset_mapping_reasons_model.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/data/models/upcomming_leave_model.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/entities/active_leave_entity.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/entities/atm_mapped_entity.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/entities/filter_entity.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/entities/modify_ce_mapping_data_entity.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/entities/modify_ce_mapping_primary_ce_entity.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/entities/modify_ce_mapping_secondary_ce_entity.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/entities/reset_mapping_reasons_entity.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/entities/upcomming_leave_entity.dart';

abstract class TempMappingResource {
  Future<RequestStatus<UpcomingLeaveEntity>> getUpcommingLeaves({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<RequestStatus<ActiveLeaveEntity>> getActiveLeaves({required UseCaseRequestModel useCaseRequestModel});
  Future<RequestStatus<AtmMappedEntity>> getMappedAtms({required UseCaseRequestModel useCaseRequestModel});
  Future<RequestStatus<bool>> resetMappings({required UseCaseRequestModel useCaseRequestModel});
  Future<RequestStatus<FilterEntity>> getFilters({required UseCaseRequestModel useCaseRequestModel});
  Future<RequestStatus<bool>> extendMappings({required UseCaseRequestModel useCaseRequestModel});
  Future<RequestStatus<ResetMappingReasonsEntity>> getReasons({required UseCaseRequestModel useCaseRequestModel});
  Future<RequestStatus<ModifyCeMappingDataEntity>> getAtmData({required UseCaseRequestModel useCaseRequestModel});
  Future<RequestStatus<ModifyCeMappingPrimaryCeEntity>> getPrimaryData({required UseCaseRequestModel useCaseRequestModel});
  Future<RequestStatus<ModifyCeMappingSecondaryCeEntity>> getSecondaryData({required UseCaseRequestModel useCaseRequestModel});
}

class TempMappingResourceImpl extends TempMappingResource {
  WebHttpClientManager webHttpClientManager;

  TempMappingResourceImpl({required this.webHttpClientManager});

  @override
  Future<RequestStatus<UpcomingLeaveEntity>> getUpcommingLeaves({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      // var header = await ApiHeader.getHeader();

      // APIResponseStatusModel response = await webHttpClientManager.postAPI(
      //     apiURL: ApiEndpoints.profileURL,
      //     header: header,
      //     body: useCaseRequestModel.body);

      await Future.delayed(const Duration(seconds: 2));

      final response = APIResponseStatusModel(status: APIResponseStatusModel.success, message: 'success', body: upcommingLeavesData);

      if (response.status == APIResponseStatusModel.success) {
        final res = UpcommingLeaveModel.fromJson(response.body);

        UpcomingLeaveEntity data = UpcomingLeaveEntity(ucommingLeaveModel: res.mappings);
        return RequestStatus<UpcomingLeaveEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<UpcomingLeaveEntity>(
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

      return RequestStatus<UpcomingLeaveEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<ActiveLeaveEntity>> getActiveLeaves({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      // var header = await ApiHeader.getHeader();

      // APIResponseStatusModel response = await webHttpClientManager.postAPI(
      //     apiURL: ApiEndpoints.profileURL,
      //     header: header,
      //     body: useCaseRequestModel.body);

      await Future.delayed(const Duration(seconds: 2));

      final response = APIResponseStatusModel(status: APIResponseStatusModel.success, message: 'success', body: activeLeavesData);

      if (response.status == APIResponseStatusModel.success) {
        final res = ActiveLeavesModel.fromJson(response.body).mappings;
        ActiveLeaveEntity data = ActiveLeaveEntity(activeLeaves: res);
        return RequestStatus<ActiveLeaveEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<ActiveLeaveEntity>(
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

      return RequestStatus<ActiveLeaveEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<FilterEntity>> getFilters({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      // var header = await ApiHeader.getHeader();

      // APIResponseStatusModel response = await webHttpClientManager.postAPI(
      //     apiURL: ApiEndpoints.profileURL,
      //     header: header,
      //     body: useCaseRequestModel.body);

      await Future.delayed(const Duration(seconds: 2));

      final response = APIResponseStatusModel(status: APIResponseStatusModel.success, message: 'success', body: filterValuesData);

      if (response.status == APIResponseStatusModel.success) {
        final res = FiltersModel.fromJson(response.body);
        FilterEntity data = FilterEntity(filtersModel: res);
        return RequestStatus<FilterEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<FilterEntity>(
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

      return RequestStatus<FilterEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<AtmMappedEntity>> getMappedAtms({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      // var header = await ApiHeader.getHeader();

      // APIResponseStatusModel response = await webHttpClientManager.postAPI(
      //     apiURL: ApiEndpoints.profileURL,
      //     header: header,
      //     body: useCaseRequestModel.body);

      await Future.delayed(const Duration(seconds: 2));

      final response = APIResponseStatusModel(status: APIResponseStatusModel.success, message: 'success', body: mappedAtmsData);

      if (response.status == APIResponseStatusModel.success) {
        final data = AtmMappedEntity(atmMappedModel: AtmMappedModel.fromJson(response.body));
        return RequestStatus<AtmMappedEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<AtmMappedEntity>(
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

      return RequestStatus<AtmMappedEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<bool>> resetMappings({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      // var header = await ApiHeader.getHeader();

      // APIResponseStatusModel response = await webHttpClientManager.postAPI(
      //     apiURL: ApiEndpoints.profileURL,
      //     header: header,
      //     body: useCaseRequestModel.body);

      await Future.delayed(const Duration(seconds: 2));

      final response = APIResponseStatusModel(status: APIResponseStatusModel.success, message: 'success', body: {
        "status": "success",
      });

      if (response.status == APIResponseStatusModel.success) {
        final data = response.body['status'] == 'success';
        return RequestStatus<bool>(
          RequestStatus.SUCCESS,
          'success',
          data,
        );
      } else {
        return RequestStatus<bool>(
          RequestStatus.FAILURE,
          response.message,
          false,
        );
      }
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getListing Data Source  catch ${e.toString()}');
      }

      return RequestStatus<bool>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<bool>> extendMappings({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      // var header = await ApiHeader.getHeader();

      // APIResponseStatusModel response = await webHttpClientManager.postAPI(
      //     apiURL: ApiEndpoints.profileURL,
      //     header: header,
      //     body: useCaseRequestModel.body);

      await Future.delayed(const Duration(seconds: 2));

      final response = APIResponseStatusModel(status: APIResponseStatusModel.success, message: 'success', body: {
        "status": "success",
      });

      if (response.status == APIResponseStatusModel.success) {
        final data = response.body['status'] == 'success';
        return RequestStatus<bool>(
          RequestStatus.SUCCESS,
          'success',
          data,
        );
      } else {
        return RequestStatus<bool>(
          RequestStatus.FAILURE,
          response.message,
          false,
        );
      }
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getListing Data Source  catch ${e.toString()}');
      }

      return RequestStatus<bool>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<ResetMappingReasonsEntity>> getReasons({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      // var header = await ApiHeader.getHeader();

      // APIResponseStatusModel response = await webHttpClientManager.postAPI(
      //     apiURL: ApiEndpoints.profileURL,
      //     header: header,
      //     body: useCaseRequestModel.body);

      await Future.delayed(const Duration(seconds: 2));

      final response = APIResponseStatusModel(status: APIResponseStatusModel.success, message: 'success', body: {
        "reasons": [
          "reason 1",
          "reason 2",
          "reason 3",
          "reason 4",
          "Other",
        ]
      });

      if (response.status == APIResponseStatusModel.success) {
        final data = ResetMappingReasonsEntity(reasonsModel: ResetMappingReasonsModel.fromJson(response.body));
        return RequestStatus<ResetMappingReasonsEntity>(
          RequestStatus.SUCCESS,
          'success',
          data,
        );
      } else {
        return RequestStatus<ResetMappingReasonsEntity>(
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

      return RequestStatus<ResetMappingReasonsEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<ModifyCeMappingDataEntity>> getAtmData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      APIResponseStatusModel response =
          await webHttpClientManager.postAPI(apiURL: ApiEndpoints.modifyCeMappingAtmData, header: header, body: useCaseRequestModel.body);
      if (response.status == APIResponseStatusModel.success) {
        var res = modifyCeMappingDataResponseModelFromJson(jsonEncode(response.body));
        ModifyCeMappingDataEntity data = ModifyCeMappingDataEntity(data: res);
        return RequestStatus<ModifyCeMappingDataEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<ModifyCeMappingDataEntity>(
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

      return RequestStatus<ModifyCeMappingDataEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<ModifyCeMappingPrimaryCeEntity>> getPrimaryData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      APIResponseStatusModel response = await webHttpClientManager.getAPI(
        apiURL: "${ApiEndpoints.permanentCeMappingPrimaryCeDetailsURL}/${useCaseRequestModel.body}",
        header: header,
      );
      if (response.status == APIResponseStatusModel.success) {
        var res = cePermanentMappingPrimaryCeResponseModelFromJson(jsonEncode(response.body));
        ModifyCeMappingPrimaryCeEntity data = ModifyCeMappingPrimaryCeEntity(primaryCe: res);
        return RequestStatus<ModifyCeMappingPrimaryCeEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<ModifyCeMappingPrimaryCeEntity>(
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

      return RequestStatus<ModifyCeMappingPrimaryCeEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<ModifyCeMappingSecondaryCeEntity>> getSecondaryData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      APIResponseStatusModel response =
          await webHttpClientManager.postAPI(apiURL: ApiEndpoints.permanentCeMappingSecondaryCesURL, header: header, body: useCaseRequestModel.body);
      if (response.status == APIResponseStatusModel.success) {
        var res = cePermanentMappingSecondaryCeResponseModelFromJson(jsonEncode(response.body));
        ModifyCeMappingSecondaryCeEntity data = ModifyCeMappingSecondaryCeEntity(secondaryCEs: res);
        return RequestStatus<ModifyCeMappingSecondaryCeEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<ModifyCeMappingSecondaryCeEntity>(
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

      return RequestStatus<ModifyCeMappingSecondaryCeEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }
}
