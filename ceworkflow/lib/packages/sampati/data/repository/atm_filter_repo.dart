
import 'package:ceworkflow/app/data/exception_handler.dart';
import 'package:ceworkflow/app/data/remote/network/base.api.service.dart';
import 'package:ceworkflow/app/data/remote/network/network.api.service.dart';
import 'package:ceworkflow/packages/sampati/data/network/sampati_api_end_points.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AtmFilterRepo {
  final BaseApiService _apiService = NetworkApiService();

  Future<Map<String, dynamic>> getTargetMtdAssignedAtmFilterData({required WidgetRef ref}) async {
    try {

      final response = await _apiService.getResponse(ApiEndPoints().Target_Mtd_Assigned_Atm_Filter_URL, ref);
      return response;

    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getTargetMtdAssignedAtmFilterData catch error $e");
      rethrow;
    }
  }
}