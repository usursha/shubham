import 'dart:developer';

import 'package:ceworkflow/app/data/exception_handler.dart';
import 'package:ceworkflow/app/data/remote/network/api.end.points.dart';
import 'package:ceworkflow/app/data/remote/network/base.api.service.dart';
import 'package:ceworkflow/app/data/remote/network/network.api.service.dart';
import 'package:flutter/foundation.dart';

class LanguageRepo {
  final BaseApiService _apiService = NetworkApiService();

  Future<Map<String, dynamic>> getProfileScreenTransalationData(
      String page,ref) async {
    try {
      final response =
          await _apiService.getResponse(ApiEndPoints().Language_URL + '/$page',ref);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getProfileScreenTransalationData catch error $e");

      rethrow;
    }
  }
}
