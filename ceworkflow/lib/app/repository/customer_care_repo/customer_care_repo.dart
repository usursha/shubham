import 'dart:developer';

import 'package:ceworkflow/app/data/exception_handler.dart';
import 'package:ceworkflow/app/data/remote/network/api.end.points.dart';
import 'package:flutter/foundation.dart';

import '../../../packages/login_toolkit/data/remote/network/base.api.service.dart';
import '../../../packages/login_toolkit/data/remote/network/network.api.service.dart';

class CustomerCareRepo {
  final BaseApiService _apiService = NetworkApiService();

Future<Map<String, dynamic >> getCustomerCare() async{
  try{
    final res = await _apiService.getResponse(ApiEndPoints().Customer_Care_No);
    return res;
  }
  catch(e){
    ExceptionHandler().exceptionLog(msg: "Get Customer Care number $e");
    rethrow;
  }

}

}