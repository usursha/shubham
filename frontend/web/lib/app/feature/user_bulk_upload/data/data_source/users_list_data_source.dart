import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_framework/app/core/http_helper/api_response_status_model.dart';
import 'package:flutter_framework/app/core/http_helper/web_http_client_manager.dart';
import 'package:flutter_framework/app/core/http_helper/models/api_response_sucess_model.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/core/common/api_endpoints.dart';
import 'package:ops360/app/core/common/inner_response.dart';
import 'package:ops360/app/feature/login/data/model/sign_response_model.dart';
import 'package:ops360/app/feature/login/domain/entity/login_entity.dart';
import 'package:ops360/app/feature/user_bulk_upload/data/model/bulk_upload_request_model.dart';
import 'package:ops360/app/feature/user_bulk_upload/data/model/bulk_upload_response_model.dart'
    as bsdm;
import 'package:ops360/app/feature/user_bulk_upload/data/model/chnage_password_request_model.dart';
import 'package:ops360/app/feature/user_bulk_upload/data/model/chnage_password_response_model.dart';
import 'package:ops360/app/feature/user_bulk_upload/data/model/group_list_response_model.dart'
    as gstm;
import 'package:ops360/app/feature/user_bulk_upload/data/model/user_creation_response_model.dart'
    as usdm;
import 'package:ops360/app/feature/user_bulk_upload/data/model/user_details_update_response_model.dart';
import 'package:ops360/app/feature/user_bulk_upload/data/model/user_response_model.dart'
    as ustm;
import 'package:ops360/app/feature/user_bulk_upload/data/model/user_status_chnage_response_model.dart'
    as uscrm;
import 'package:ops360/app/feature/user_bulk_upload/domain/entity/group_list_entity.dart';
import 'package:ops360/app/feature/user_bulk_upload/domain/entity/user_creation_entity.dart';
import 'package:ops360/app/feature/user_bulk_upload/domain/entity/user_details_update_entity.dart';
import 'package:ops360/app/feature/user_bulk_upload/domain/entity/user_list_entity.dart';
import 'package:ops360/app/feature/user_bulk_upload/domain/entity/user_status_chnage_entity.dart';

import '../../../../core/common/api_header.dart';
import '../../domain/entity/bulk_upload_entity.dart';
import '../../domain/entity/chnage_password_entity.dart';
import '../model/user_creation_request_model.dart';

abstract class UsersListDataSource {
  Future<RequestStatus<UsersListResponseEntity>> getUsersList();

  Future<RequestStatus<ChangePasswordEntity>> changePassword({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<RequestStatus<UserCreationEntity>> newUserCreation({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<RequestStatus<UserStatusChangeEntity>> userStatusChange({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<RequestStatus<UserDetailsUpdateEntity>> updateUserDetails({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<RequestStatus<GroupListEntity>> getGroupList();

  Future<RequestStatus<BulkUserUploadEntity>> bulkUserUpload({
    required UseCaseRequestModel useCaseRequestModel,
  });
}

class UsersListDataSourceImpl extends UsersListDataSource {
  WebHttpClientManager webHttpClientManager;

  UsersListDataSourceImpl({required this.webHttpClientManager});

  @override
  Future<RequestStatus<UsersListResponseEntity>> getUsersList() async {
    try {
      var header = await ApiHeader.getHeader();

      APIResponseStatusModel response = await webHttpClientManager.getAPI(
          apiURL: ApiEndpoints.usersListUrl, header: header);

      print("API ${ApiEndpoints.usersListUrl} - ${response.status}");

      if (kDebugMode) {
        print("My Tasks Data Source ${response.status}");
      }

      //var data = apiResponseSuccessModelFromJson(response.body!);

      //print("response.body! ${data.data}");
      if (response.status == APIResponseStatusModel.success) {
        print("UserListResponse${response.body!}");
        // var apiResponse = innerHandler(data : response.body!);
        // print("apiResponse ${apiResponse}");
        print("sachin bulk upload12");
        ustm.Data userListResponseResponseModel =
            ustm.dataReposneModelFromJson(json.encode(response.body!));
        print("sachin bulk upload");
        // print("UserListResponse1${userListResponseResponseModel.toJson()}");
        return RequestStatus<UsersListResponseEntity>(
          RequestStatus.SUCCESS,
          null,
          userListResponseResponseModel.toEntity(),
        );
      } else {
        return RequestStatus<UsersListResponseEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      if (kDebugMode) {
        print('Products Data Source  catch${e.toString()}');
      }
      return RequestStatus<UsersListResponseEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<ChangePasswordEntity>> changePassword(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    var header = await ApiHeader.getHeader();
    try {
      APIResponseStatusModel response = await webHttpClientManager.postAPI(
        apiURL: ApiEndpoints.changePasswordUrl,
        header: header,
        body: useCaseRequestModel.body,
      );

      if (kDebugMode) {
        print("My Tasks Data Source ${response.status}");
      }

      if (response.status == APIResponseStatusModel.success) {
        ChangePasswordResponseModel changePasswordResponseModel =
            changePasswordResponseModelFromJson(json.encode(response.body!));
        return RequestStatus<ChangePasswordEntity>(
          RequestStatus.SUCCESS,
          null,
          changePasswordResponseModel.toEntity(),
        );
      } else {
        return RequestStatus<ChangePasswordEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      if (kDebugMode) {
        print('Products Data Source  catch${e.toString()}');
      }
      return RequestStatus<ChangePasswordEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<UserCreationEntity>> newUserCreation(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    var header = await ApiHeader.getHeader();
    try {
      APIResponseStatusModel response = await webHttpClientManager.postAPI(
        apiURL: ApiEndpoints.createSingleUser,
        header: header,
        body: useCaseRequestModel.body,
      );

      if (kDebugMode) {
        print("My Tasks Data Source ${response.status}");
        debugPrint("response.body! for user creation model${response.body!}");
      }

      if (response.status == APIResponseStatusModel.success) {
        usdm.Data userCreationModel = usdm
            .dataUserCreationResponseModelFromJson(json.encode(response.body!));
        return RequestStatus<UserCreationEntity>(
          RequestStatus.SUCCESS,
          null,
          userCreationModel.toEntity(),
        );
      } else {
        return RequestStatus<UserCreationEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      if (kDebugMode) {
        print('Products Data Source  catch${e.toString()}');
      }
      return RequestStatus<UserCreationEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<UserStatusChangeEntity>> userStatusChange(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    var header = await ApiHeader.getHeader();
    try {
      APIResponseStatusModel response = await webHttpClientManager.postAPI(
        apiURL: ApiEndpoints.enableUser,
        header: header,
        body: useCaseRequestModel.body,
      );

      if (kDebugMode) {
        print("My Tasks Data Source ${response.status}");
      }

      if (response.status == APIResponseStatusModel.success) {
        uscrm.Data userCreationModel =
            uscrm.dataUserStatusChangeResponseModelFromJson(
                json.encode(response.body!));
        return RequestStatus<UserStatusChangeEntity>(
          RequestStatus.SUCCESS,
          null,
          userCreationModel.toEntity(),
        );
      } else {
        return RequestStatus<UserStatusChangeEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      if (kDebugMode) {
        print('Products Data Source  catch${e.toString()}');
      }
      return RequestStatus<UserStatusChangeEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<UserDetailsUpdateEntity>> updateUserDetails(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    var header = await ApiHeader.getHeader();
    try {
      APIResponseStatusModel response = await webHttpClientManager.postAPI(
        apiURL: ApiEndpoints.updateUserDetails,
        header: header,
        body: useCaseRequestModel.body,
      );

      if (kDebugMode) {
        print("My Tasks Data Source ${response.status}");
      }

      if (response.status == APIResponseStatusModel.success) {
        UserDetailsUpdateResponseModel userCreationModel =
            userDetailsUpdateResponseModelFromJson(json.encode(response.body!));
        return RequestStatus<UserDetailsUpdateEntity>(
          RequestStatus.SUCCESS,
          null,
          userCreationModel.toEntity(),
        );
      } else {
        return RequestStatus<UserDetailsUpdateEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      if (kDebugMode) {
        print('Products Data Source  catch${e.toString()}');
      }
      return RequestStatus<UserDetailsUpdateEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<GroupListEntity>> getGroupList() async {
    try {
      var header = await ApiHeader.getHeader();

      APIResponseStatusModel response = await webHttpClientManager.getAPI(
          apiURL: ApiEndpoints.groupList, header: header);

      if (kDebugMode) {
        print("My Tasks Data Source ${response.status}");
      }

      //var data = apiResponseSuccessModelFromJson(response.body!);

      //print("response.body! ${data.data}");
      if (response.status == APIResponseStatusModel.success) {
        print("UserListResponse${response.body!}");
        // var apiResponse = innerHandler(data : response.body!);
        // print("apiResponse ${apiResponse}");
        gstm.Data userListResponseResponseModel = gstm
            .dataGroupListResponseModelFromJson(json.encode(response.body!));
        // print("UserListResponse1${userListResponseResponseModel.toJson()}");
        return RequestStatus<GroupListEntity>(
          RequestStatus.SUCCESS,
          null,
          userListResponseResponseModel.toEntity(),
        );
      } else {
        return RequestStatus<GroupListEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      if (kDebugMode) {
        print('Products Data Source  catch${e.toString()}');
      }
      return RequestStatus<GroupListEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<BulkUserUploadEntity>> bulkUserUpload(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    var header = await ApiHeader.getHeader();
    try {
      APIResponseStatusModel response = await webHttpClientManager.postAPI(
          apiURL: ApiEndpoints.bulkUserCreation,
          header: header,
          body: useCaseRequestModel.body,
          query: {});

      if (kDebugMode) {
        print("My Tasks Data Source ${response.status}");
      }

      if (response.status == APIResponseStatusModel.success) {
        print("response body bulk upload ${response.body}");
        bsdm.Data userCreationModel = bsdm
            .dataBulkUploadResponseModelFromJson(json.encode(response.body!));
        return RequestStatus<BulkUserUploadEntity>(
          RequestStatus.SUCCESS,
          null,
          userCreationModel.toEntity(),
        );
      } else {
        return RequestStatus<BulkUserUploadEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      if (kDebugMode) {
        print('Products Data Source  catch${e.toString()}');
      }
      return RequestStatus<BulkUserUploadEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }
}
