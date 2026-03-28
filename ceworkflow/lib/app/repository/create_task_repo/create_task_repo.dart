import 'dart:developer';

import 'package:ceworkflow/app/data/exception_handler.dart';
import 'package:ceworkflow/app/data/remote/network/api.end.points.dart';
import 'package:ceworkflow/app/data/remote/network/base.api.service.dart';
import 'package:ceworkflow/app/data/remote/network/network.api.service.dart';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';

class CreateTaskRepo {
  final BaseApiService _apiService = NetworkApiService();

  Future<Map<String, dynamic>> getAtmIdListData(ref) async {
    try {
      final response = await _apiService.getResponse(
          ApiEndPoints().Create_Task_Atmid_list_URL, ref);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getAtmIdListData catch error $e");

      rethrow;
    }
  }

  Future<Map<String, dynamic>> getReasonListData(ref) async {
    try {
      final response = await _apiService.getResponse(
          ApiEndPoints().Create_Task_Reasons_list_URL, ref);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getReasonListData catch error $e");

      rethrow;
    }
  }

  Future<Map<String, dynamic>> creatTicketRepo(
      Map<String, dynamic> jsonBody, ref) async {
    try {
      final response = await _apiService.postResponse(
          ApiEndPoints().Create_Taskt_URL, jsonBody, ref, false);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "creatTicketRepo catch error $e");

      rethrow;
    }
  }
}
