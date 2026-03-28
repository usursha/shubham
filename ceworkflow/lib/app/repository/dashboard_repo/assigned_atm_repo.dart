import 'dart:developer';

import 'package:ceworkflow/app/data/exception_handler.dart';
import 'package:ceworkflow/app/data/remote/network/api.end.points.dart';
import 'package:ceworkflow/app/data/remote/network/base.api.service.dart';
import 'package:ceworkflow/app/data/remote/network/network.api.service.dart';
import 'package:flutter/foundation.dart';

class AssignedAtmRepo {
  final BaseApiService _apiService = NetworkApiService();

  Future<Map<String, dynamic>> getAssignedAtmData(ref) async {
    try {
      final response =
          await _apiService.getResponse(ApiEndPoints().Assigned_Atm_URL, ref);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getAssignedAtmData catch error $e");

      rethrow;
    }
  }

  Future<Map<String, dynamic>> getAssignedAtmFilterData(ref) async {
    try {
      final response =
      await _apiService.getResponse(ApiEndPoints().Assigned_Atm_Filter_URL, ref);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getAssignedAtmData catch error $e");

      rethrow;
    }
  }

  Future<Map<String, dynamic>> getAllBankData(ref) async {
    try {
      final response =
          await _apiService.getResponse(ApiEndPoints().Search_Bank_URL, ref);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getAllBankData catch error $e");

      rethrow;
    }
  }

  Future<Map<String, dynamic>> getAllLocationData(ref) async {
    try {
      final response = await _apiService.getResponse(
          ApiEndPoints().Search_Location_URL, ref);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getAllLocationData catch error $e");

      rethrow;
    }
  }

  Future<Map<String, dynamic>> getAssignedAtmDetailsData(
      Map<String, dynamic> body, ref) async {
    try {
      final response = await _apiService.postResponse(
          ApiEndPoints().Assigned_Atm_Details_URL, body, ref, false);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getAssignedAtmDetailsData catch error $e");

      rethrow;
    }
  }
  Future<Map<String, dynamic>> getAssignedAtmTicketHistoryData(
      Map<String, dynamic> body, ref) async {
    try {
      final response = await _apiService.postResponse(
          ApiEndPoints().Assigned_Atm_Ticket_History_URL, body, ref, false);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getAssignedAtmDetailsData catch error $e");

      rethrow;
    }
  }
  Future<Map<String, dynamic>> getAtmOwnerFilter(
      Map<String, dynamic> body, ref) async {
    try {
      final response = await _apiService.getResponse(
          ApiEndPoints().Atm_Owner_Detail, ref);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "atmOwnerDetail catch error $e");

      rethrow;
    }
  }

  Future<Map<String, dynamic>> getAtmSubCategory(
      Map<String, dynamic> body, ref) async {
    try {
      final response = await _apiService.postResponse(
          ApiEndPoints().Atm_Sub_Category, body, ref, false);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getAtmSubCategory catch error $e");

      rethrow;
    }
  }

}
