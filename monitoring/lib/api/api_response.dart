import 'dart:developer';

import 'package:flutter_framework/app/core/http_helper/api_response_status_model.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';

class ApiResponse<T> {
  final APIResponseStatusModel response;
  final T Function(dynamic res) decode;
  final String methodName;
  final bool enableLog;

  ApiResponse({
    required this.response,
    required this.methodName,
    required this.decode,
    this.enableLog = true,
  });

  Future<RequestStatus<T>> get() async {
    try {
      if (enableLog) {
        log("$methodName: Request ${response.body}");
        log("$methodName: response.body! ${response.status}");
      }

      if (response.status == APIResponseStatusModel.success) {
        T model = decode(response.body);

        return RequestStatus<T>(
          RequestStatus.SUCCESS,
          null,
          model,
        );
      } else if (response.status == APIResponseStatusModel.unauthorized) {
        return RequestStatus<T>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      } else {
        return RequestStatus<T>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e, st) {
      print(st);
      if (enableLog) {
        log('$methodName:  catch -- ${e.toString()}');
      }
      return RequestStatus<T>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }
}
