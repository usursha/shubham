import 'dart:convert';

import 'package:ceworkflow/app/core/api_endpoints.dart';
import 'package:ceworkflow/app/core/api_header.dart';
import 'package:ceworkflow/app/feature/absent_request/data/models/absent_request_absent_slot_response_model.dart';
import 'package:ceworkflow/app/feature/absent_request/data/models/absent_request_leave_type_response_model.dart';
import 'package:ceworkflow/app/feature/absent_request/data/models/absent_request_reason_response_model.dart';
import 'package:ceworkflow/app/feature/absent_request/data/models/submit_leave_response_model.dart';
import 'package:ceworkflow/app/feature/absent_request/domain/entities/absent_request_absent_slot_entity.dart';
import 'package:ceworkflow/app/feature/absent_request/domain/entities/absent_request_leave_type_entity.dart';
import 'package:ceworkflow/app/feature/absent_request/domain/entities/absent_request_reason_entity.dart';
import 'package:ceworkflow/app/feature/absent_request/domain/entities/absent_request_submit_leave_entity.dart';
import 'package:flutter_framework/app/core/http_helper/api_response_status_model.dart';
import 'package:flutter_framework/app/core/http_helper/http_client.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';

abstract class AbsentRequestDataSource {
  Future<RequestStatus<AbsentRequestReasonEntity>> getReasonData({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<RequestStatus<AbsentRequestLeaveTypeEntity>> getLeaveTypeData({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<RequestStatus<AbsentRequestAbsentSlotEntity>> getAbsentSlotData({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<RequestStatus<AbsentRequestSubmitLeaveEntity>> submitLeave({
    required UseCaseRequestModel useCaseRequestModel,
  });
}

class AbsentRequestDataSourceImpl extends AbsentRequestDataSource {
  HttpClientManager httpClientManager;

  AbsentRequestDataSourceImpl({required this.httpClientManager});

  @override
  Future<RequestStatus<AbsentRequestReasonEntity>> getReasonData(
      {required UseCaseRequestModel useCaseRequestModel, bool isTestCaseRun = false}) async {
    try {
      var header = await ApiHeader.getHeader(isTestCaseRun: isTestCaseRun);
      APIResponseStatusModel response = await httpClientManager.getAPI(
        apiURL: APIEndPoints().AbsentRequestReasonURL,
        header: header,
      );
      if (response.status == APIResponseStatusModel.success) {
        var res = absentRequestReasonResponseModelFromJson(jsonEncode(response.body));
        AbsentRequestReasonEntity data = AbsentRequestReasonEntity(reasonList: res);
        return RequestStatus<AbsentRequestReasonEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<AbsentRequestReasonEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      return RequestStatus<AbsentRequestReasonEntity>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<AbsentRequestLeaveTypeEntity>> getLeaveTypeData(
      {required UseCaseRequestModel useCaseRequestModel, bool isTestCaseRun = false}) async {
    try {
      var header = await ApiHeader.getHeader(isTestCaseRun: isTestCaseRun);
      APIResponseStatusModel response = await httpClientManager.getAPI(
        apiURL: APIEndPoints().AbsentRequestLeaveTypeURL,
        header: header,
      );
      if (response.status == APIResponseStatusModel.success) {
        var res = absentRequestLeaveTypeResponseModelFromJson(jsonEncode(response.body));
        AbsentRequestLeaveTypeEntity data = AbsentRequestLeaveTypeEntity(leaveTypeList: res);
        return RequestStatus<AbsentRequestLeaveTypeEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<AbsentRequestLeaveTypeEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      return RequestStatus<AbsentRequestLeaveTypeEntity>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<AbsentRequestAbsentSlotEntity>> getAbsentSlotData(
      {required UseCaseRequestModel useCaseRequestModel, bool isTestCaseRun = false}) async {
    try {
      var header = await ApiHeader.getHeader(isTestCaseRun: isTestCaseRun);
      APIResponseStatusModel response = await httpClientManager.getAPI(
        apiURL: APIEndPoints().AbsentRequestAbsentSlotURL,
        header: header,
      );
      if (response.status == APIResponseStatusModel.success) {
        var res = absentRequestAbsentSlotResponseModelFromJson(jsonEncode(response.body));
        AbsentRequestAbsentSlotEntity data = AbsentRequestAbsentSlotEntity(absentSlotList: res);
        return RequestStatus<AbsentRequestAbsentSlotEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<AbsentRequestAbsentSlotEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      return RequestStatus<AbsentRequestAbsentSlotEntity>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<AbsentRequestSubmitLeaveEntity>> submitLeave(
      {required UseCaseRequestModel useCaseRequestModel, bool isTestCaseRun = false}) async {
    try {
      var header = await ApiHeader.getHeader(isTestCaseRun: isTestCaseRun);
      APIResponseStatusModel response =
          await httpClientManager.postAPI(apiURL: APIEndPoints().AbsentRequestSubmitLeaveURL, header: header, body: useCaseRequestModel.body);
      if (response.status == APIResponseStatusModel.success) {
        var res = submitLeaveResponseModelFromJson(jsonEncode(response.body));
        AbsentRequestSubmitLeaveEntity data = AbsentRequestSubmitLeaveEntity(message: res.message);
        return RequestStatus<AbsentRequestSubmitLeaveEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<AbsentRequestSubmitLeaveEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      return RequestStatus<AbsentRequestSubmitLeaveEntity>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }
}
