import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_framework/app/core/http_helper/api_response_status_model.dart';
import 'package:flutter_framework/app/core/http_helper/models/api_response_sucess_model.dart';

import 'package:http/http.dart' as http;

APIResponseStatusModel<T> innerHandler<T>({required String data}) {
  print("data12 ${data}");
  var result = jsonConverter(data);
  print("result ${result}");
  ApiResponseSuccessModel response = ApiResponseSuccessModel.fromJson(result);

  switch (response.responseCode) {
    case 200:
      return APIResponseStatusModel(
          status: APIResponseStatusModel.success,
          message: response.message,
          body: response.data);
    case 204:
      return _checkInnerErrorCode(response);
    case 400:
      return _checkInnerErrorCode(response);
    case 401:
      return APIResponseStatusModel(
          status: APIResponseStatusModel.unauthorized,
          message: response.message ?? "UnAuthorized Access",
          body: response.data);
    case 403:
      return _checkInnerErrorCode(response);
    case 440:
      return APIResponseStatusModel(
          status: APIResponseStatusModel.unauthorized,
          message: response.message ?? "UnAuthorized Access",
          body: response.data);
    case 432:
      return APIResponseStatusModel(
          status: APIResponseStatusModel.invalid,
          message: response.message ??
              "Something went wrong, please try again latter",
          body: response.data);
    case 404:
      return APIResponseStatusModel(
          status: APIResponseStatusModel.invalid,
          message: response.message ??
              "Something went wrong, please try again latter",
          body: response.data);
    case 500:
      return APIResponseStatusModel(
          status: APIResponseStatusModel.invalid,
          message: response.message ??
              "Something went wrong, please try again latter",
          body: response.data);
    default:
      return _checkInnerErrorCode(response);
  }
}

APIResponseStatusModel<T> _checkErrorCode<T>(http.Response response) {
  String msg = jsonDecode(response.body)['message'] ??
      jsonDecode(response.body)['error'] ??
      'Something went wrong, please try again later';
  return APIResponseStatusModel<T>(
      status: APIResponseStatusModel.failure, message: msg, body: null);
}

APIResponseStatusModel<T> _checkInnerErrorCode<T>(
    ApiResponseSuccessModel response) {
  String msg =
      response.message ?? 'Something went wrong, please try again later';
  return APIResponseStatusModel<T>(
      status: APIResponseStatusModel.failure, message: msg, body: null);
}

APIResponseStatusModel<T> _checkErrorMessage<T>(T message) {
  String msg = message as String;
  return APIResponseStatusModel<T>(
      status: APIResponseStatusModel.failure, message: msg, body: null);
}

APIResponseStatusModel<T> _checkMultipartErrorCode<T>(Response response) {
  String msg = jsonDecode(response.data)['message'] ??
      jsonDecode(response.data)['error'] ??
      'Something went wrong, please try again later';
  return APIResponseStatusModel<T>(
      status: APIResponseStatusModel.failure, message: msg, body: null);
}

jsonConverter(String data) {
  var encodedString = jsonEncode(data);

  Map<String, dynamic> valueMap = json.decode(encodedString);

  return valueMap;
}
