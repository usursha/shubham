import 'package:ceworkflow/app/data/remote/network/api.end.points.dart';
import 'package:ceworkflow/app/data/remote/network/base.api.service.dart';
import 'package:ceworkflow/app/data/remote/network/network.api.service.dart';

import '../../data/exception_handler.dart';

class TelemetryRepo{

  final BaseApiService _apiService = NetworkApiService();

  Future<Map<String, dynamic>> sendTelemetryData(
      Map<String, dynamic> body, ref) async {
    try {
      final response = await _apiService.postResponse(ApiEndPoints().Telemetry_URL, body, ref, false);
      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "telemetry catch error $e");

      rethrow;
    }
  }
}