import 'dart:convert';

import 'package:flutter_framework/app/core/http_helper/api_response_status_model.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/http_helper/web_http_client_manager.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/temp-ce-auto-mapping/data/models/temporary_auto_mapping_atm_model.dart';
import 'package:ops360/app/feature/temp-ce-auto-mapping/data/models/temporary_auto_mapping_ce_model.dart';
import 'package:ops360/app/feature/temp-ce-auto-mapping/data/models/temporary_auto_mapping_filters_model.dart';
import 'package:ops360/app/feature/temp-ce-auto-mapping/data/models/temporary_auto_mapping_on_leave_ce_model.dart';

import 'package:ops360/app/feature/temp-ce-auto-mapping/domain/entities/temporary_auto_mapping_on_leave_ce.dart';

import '../../../../core/common/api_endpoints.dart';
import '../../../../core/common/api_header.dart';
import '../../domain/entities/temporary_auto_mapping_atm.dart';
import '../../domain/entities/temporary_auto_mapping_ce.dart';
import '../../domain/entities/temporary_auto_mapping_filters.dart';

abstract class TemporaryAutoMappingDataSource {
  Future<RequestStatus<TemporaryAutoMappingOnLeaveCE>> getOnLeaveCEDetailsForTemporaryCEAutoMapping({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<RequestStatus<TemporaryAutoMappingFilters>> getFiltersForTemporaryCEAutoMapping({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<RequestStatus<List<TemporaryAutoMappingATM>>> getATMsForTemporaryCEAutoMapping({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<RequestStatus<List<TemporaryAutoMappingCE>>> getCEsForTemporaryCEAutoMapping({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<RequestStatus<String>> submitCEsForTemporaryCEAutoMapping({
    required UseCaseRequestModel useCaseRequestModel,
  });
}

class TemporaryAutoMappingDataSourceImpl implements TemporaryAutoMappingDataSource {
  final WebHttpClientManager webHttpClientManager;
  TemporaryAutoMappingDataSourceImpl({required this.webHttpClientManager});

  @override
  Future<RequestStatus<TemporaryAutoMappingOnLeaveCE>> getOnLeaveCEDetailsForTemporaryCEAutoMapping({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    // try {
    var header = await ApiHeader.getHeader();
    APIResponseStatusModel response = await webHttpClientManager.postAPI(
        apiURL: ApiEndpoints.temporaryCeAutoMappingLeavingCEURL, header: header, body: jsonEncode(useCaseRequestModel.body));
    if (response.status == APIResponseStatusModel.success) {
      print('RESPONSE BODY getOnLeaveCEDetailsForTemporaryCEAutoMapping: ${response.body}');
      final body = response.body;
      if (body == null || (body is List && body.isEmpty)) {
        return RequestStatus<TemporaryAutoMappingOnLeaveCE>(
          RequestStatus.FAILURE,
          null,
          null,
        );
      }
      var res = TemporaryAutoMappingOnLeaveCEModel.fromJson(response.body.first);
      return RequestStatus<TemporaryAutoMappingOnLeaveCE>(
        RequestStatus.SUCCESS,
        null,
        res,
      );
    } else {
      return RequestStatus<TemporaryAutoMappingOnLeaveCE>(
        RequestStatus.FAILURE,
        response.message,
        null,
      );
    }
    // } catch (e) {
    //   print('ERROR getOnLeaveCEDetailsForTemporaryCEAutoMapping $e');
    //   return RequestStatus<TemporaryAutoMappingOnLeaveCE>(
    //     RequestStatus.FAILURE,
    //     "Error: ${e.toString()}",
    //     null,
    //   );
    // }
  }

  @override
  Future<RequestStatus<TemporaryAutoMappingFilters>> getFiltersForTemporaryCEAutoMapping({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    try {
      var header = await ApiHeader.getHeader();
      APIResponseStatusModel response = await webHttpClientManager.getAPI(
        apiURL: "${ApiEndpoints.temporaryCeAutoMappingFiltersURL}/${useCaseRequestModel.query!['userName']}",
        header: header,
      );
      if (response.status == APIResponseStatusModel.success) {
        var res = TemporaryAutoMappingFiltersModel.fromJson(response.body);

        return RequestStatus<TemporaryAutoMappingFilters>(
          RequestStatus.SUCCESS,
          null,
          res,
        );
      } else {
        return RequestStatus<TemporaryAutoMappingFilters>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      print('ERROR getFiltersForTemporaryCEAutoMapping $e');
      return RequestStatus<TemporaryAutoMappingFilters>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<List<TemporaryAutoMappingATM>>> getATMsForTemporaryCEAutoMapping({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    try {
      var header = await ApiHeader.getHeader();
      APIResponseStatusModel response = await webHttpClientManager.getAPI(
        apiURL: "${ApiEndpoints.temporaryCeAutoMappingATMsURL}/${useCaseRequestModel.query!['userName']}",
        header: header,
      );
      if (response.status == APIResponseStatusModel.success) {
        var res = (List<TemporaryAutoMappingATMModel>.from(
            (response.body as List).map((e) => TemporaryAutoMappingATMModel.fromJson(e as Map<String, dynamic>))));

        return RequestStatus<List<TemporaryAutoMappingATM>>(
          RequestStatus.SUCCESS,
          null,
          res,
        );
      } else {
        return RequestStatus<List<TemporaryAutoMappingATM>>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      print('ERROR getATMsForTemporaryCEAutoMapping $e');
      return RequestStatus<List<TemporaryAutoMappingATM>>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<List<TemporaryAutoMappingCE>>> getCEsForTemporaryCEAutoMapping({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    try {
      var header = await ApiHeader.getHeader();
      APIResponseStatusModel response = await webHttpClientManager.postAPI(
          apiURL: ApiEndpoints.temporaryCeAutoMappingRemainingCEListURL, header: header, body: jsonEncode(useCaseRequestModel.body));
      if (response.status == APIResponseStatusModel.success) {
        print('RESPONSE BODY getCEsForTemporaryCEAutoMapping: ${response.body}');

        var res = (List<TemporaryAutoMappingCEModel>.from(
            (response.body as List).map((e) => TemporaryAutoMappingCEModel.fromJson(e as Map<String, dynamic>))));
        print('RESPONSE getCEsForTemporaryCEAutoMapping: $res');
        return RequestStatus<List<TemporaryAutoMappingCE>>(
          RequestStatus.SUCCESS,
          null,
          res,
        );
      } else {
        return RequestStatus<List<TemporaryAutoMappingCE>>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      print('ERROR getCEsForTemporaryCEAutoMapping $e');
      return RequestStatus<List<TemporaryAutoMappingCE>>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<String>> submitCEsForTemporaryCEAutoMapping({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    try {
      var header = await ApiHeader.getHeader();
      APIResponseStatusModel response = await webHttpClientManager.postAPI(
          apiURL: ApiEndpoints.temporaryCeAutoMappingSubmitURL, header: header, body: jsonEncode(useCaseRequestModel.body));
      if (response.status == APIResponseStatusModel.success) {
        return RequestStatus<String>(
          RequestStatus.SUCCESS,
          null,
          'Submission Successful',
        );
      } else {
        return RequestStatus<String>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      print('ERROR submitCEsForTemporaryCEAutoMapping $e');
      return RequestStatus<String>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }
}
