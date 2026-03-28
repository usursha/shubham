import 'dart:convert';
import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter_framework/app/core/api_response/api_response.dart';
import 'package:flutter_framework/app/core/http_helper/api_response_status_model.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/http_helper/web_http_client_manager.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/Data/Remote/Network/retrofit/api_calls.dart';
import 'package:ops360/app/core/common/api_endpoints.dart';
import 'package:ops360/app/core/common/api_header.dart';
import 'package:ops360/app/feature/profile/data/models/privacy_policy_model.dart';
import 'package:ops360/app/feature/profile/data/models/profile_response_model.dart';
import 'package:ops360/app/feature/profile/domain/entities/privacy_policy.dart';
import 'package:ops360/app/feature/profile/domain/entities/profile_entity.dart';

abstract class ProfileDataSource {
  Future<RequestStatus<PrivacyPolicy>> getPrivacyPolicy();
  Future<RequestStatus<bool>> loginUpdatePassword({required UseCaseRequestModel useCaseRequestModel});
  Future<RequestStatus<bool>> updatePassword({required UseCaseRequestModel useCaseRequestModel});
  Future<RequestStatus<ProfileEntity>> getProfileData({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<RequestStatus<bool>> uploadProfilePic({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<RequestStatus<bool>> deleteprofilePic({
    required UseCaseRequestModel useCaseRequestModel,
  });
}

class ProfileDataSourceImplementation implements ProfileDataSource {
  WebHttpClientManager webHttpClientManager;

  ProfileDataSourceImplementation({required this.webHttpClientManager});

  @override
  Future<RequestStatus<ProfileEntity>> getProfileData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      APIResponseStatusModel response = await webHttpClientManager.getAPI(
        apiURL: ApiEndpoints.profileURL,
        header: header,
        // body: useCaseRequestModel.body
      );
      log('got response ${response.body}');

      if (response.status == APIResponseStatusModel.success) {
        var res = profileResponseModelFromJson(jsonEncode(response.body));
        ProfileEntity data = ProfileEntity(profileResponseModel: res);
        return RequestStatus<ProfileEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<ProfileEntity>(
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

      return RequestStatus<ProfileEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<PrivacyPolicy>> getPrivacyPolicy() async {
    try {
      var header = await ApiHeader.getHeader();
      print("My Tasks Data Source ${header}");

      APIResponseStatusModel response = await webHttpClientManager.getAPI(
        apiURL: ApiEndpoints.getPrivacyPolicy,
        header: header,
      );

      if (kDebugMode) {
        print("My Tasks Data Source ${response.body}");
      }

      print("response.body! ${response.status!}");

      if (response.status == APIResponseStatusModel.success) {
        PrivacyPolicy privacyPolicy = PrivacyPolicyModel.fromJson(response.body);
        return RequestStatus<PrivacyPolicy>(
          RequestStatus.SUCCESS,
          null,
          privacyPolicy,
        );
      } else if (response.status == APIResponseStatusModel.unauthorized) {
        return RequestStatus<PrivacyPolicy>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      } else {
        return RequestStatus<PrivacyPolicy>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e, st) {
      if (kDebugMode) {
        print(st);
        print('Products Data Source  catch${e.toString()}');
      }
      return RequestStatus<PrivacyPolicy>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<bool>> loginUpdatePassword({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      var apiURL = ApiEndpoints.loginUpdatePassword;
      print("header--- $header");
      print("api--- $apiURL");

      APIResponseStatusModel apiResponse =
          await webHttpClientManager.postAPI(apiURL: apiURL, header: header, body: jsonEncode(useCaseRequestModel.body));

      print("Get Update Password response --- $apiResponse");

      return await ApiResponseWrapper<bool>(
        response: apiResponse,
        methodName: "Get Update Password",
        decode: (res) => res != null,
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('Get Update Password Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<bool>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<bool>> updatePassword({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      var apiURL = ApiEndpoints.updatePassword;
      print("header--- $header");
      print("api--- $apiURL");

      APIResponseStatusModel apiResponse =
          await webHttpClientManager.putAPI(apiURL: apiURL, header: header, body: jsonEncode(useCaseRequestModel.body));

      print(" Update Password response --- $apiResponse");

      return await ApiResponseWrapper<bool>(
        response: apiResponse,
        methodName: " Update Password",
        decode: (res) => res != null,
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log(' Update Password Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<bool>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<bool>> uploadProfilePic({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      var apiURL = ApiEndpoints.uploadProfilePic;
      print("header--- $header");
      print("api--- $apiURL");

      APIResponseStatusModel apiResponse =
          await webHttpClientManager.postAPI(apiURL: apiURL, header: header, body: jsonEncode(useCaseRequestModel.body));

      return await ApiResponseWrapper<bool>(
        response: apiResponse,
        methodName: "Update Profile Pic",
        decode: (res) => res != null,
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log(' Update Profile Pic catch ${e.toString()}');
      }
      return RequestStatus<bool>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<bool>> deleteprofilePic({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      var apiURL = ApiEndpoints.deleteProfilePic + useCaseRequestModel.body;

      APIResponseStatusModel apiResponse = await webHttpClientManager.postAPI(apiURL: apiURL, header: header, body: jsonEncode({}));

      return await ApiResponseWrapper<bool>(
        response: apiResponse,
        methodName: "Delete Profile Pic",
        decode: (res) => res != null,
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log(' Delete Profile Pic catch ${e.toString()}');
      }
      return RequestStatus<bool>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }
}
