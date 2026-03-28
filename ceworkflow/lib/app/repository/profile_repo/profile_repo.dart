import 'dart:developer';

import 'package:ceworkflow/app/data/exception_handler.dart';
import 'package:ceworkflow/app/data/remote/network/api.end.points.dart';
import 'package:ceworkflow/app/data/remote/network/base.api.service.dart';
import 'package:ceworkflow/app/data/remote/network/network.api.service.dart';
import 'package:flutter/foundation.dart';

class ProfileRepo {
  final BaseApiService _apiService = NetworkApiService();

  Future<Map<String, dynamic>> getPrivacyPolicyData(ref) async {
    try {
      final response = await _apiService.getResponse(
          ApiEndPoints().Profile_Privacy_policy_URL, ref);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getPrivacyPolicyData catch error $e");

      rethrow;
    }
  }

  Future<Map<String, dynamic>> getProfileImageData(ref) async {
    try {
      final response =
          await _apiService.getResponse(ApiEndPoints().Profile_Image_URL, ref);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getProfileImageData catch error $e");

      rethrow;
    }
  }

  Future<Map<String, dynamic>> logoutUserData(
      Map<String, dynamic> body, ref) async {
    try {
      final response = await _apiService.postResponse(ApiEndPoints().Logout_URL, body, ref, false);
      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "setProfileImageData catch error $e");

      rethrow;
    }
  }

  Future<Map<String, dynamic>> getManualTicketData(ref) async {
    try {
      final response =
      await _apiService.getResponse(ApiEndPoints().Manual_Ticket_URL, ref);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getProfileImageData catch error $e");

      rethrow;
    }
  }

  Future<Map<String, dynamic>> getHandlerDetailsData(ref) async {
    try {
      final response = await _apiService.getResponse(
          ApiEndPoints().Handler_Details_URL, ref);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getHandlerDetailsData catch error $e");

      rethrow;
    }
  }

  Future<Map<String, dynamic>> setProfileImageData(
      Map<String, dynamic> body, ref) async {
    try {
      final response = await _apiService.postResponse(ApiEndPoints().Profile_Image_Add_URL, body, ref, false);
      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "setProfileImageData catch error $e");

      rethrow;
    }
  }

  Future<Map<String, dynamic>> changePasswordData(
      Map<String, dynamic> body, ref) async {
    try {
      final response = await _apiService.putResponse(
          ApiEndPoints().Change_Password_URL, body, ref);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "changePasswordData catch error $e");

      rethrow;
    }
  }
}
