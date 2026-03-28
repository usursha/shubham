import 'package:ceworkflow/app/data/exception_handler.dart';
import 'package:ceworkflow/packages/login_toolkit/data/remote/network/api.end.points.dart';
import 'package:ceworkflow/packages/login_toolkit/data/remote/network/base.api.service.dart';
import 'package:ceworkflow/packages/login_toolkit/data/remote/network/network.api.service.dart';

class LanguageRepo {
  final BaseApiService _apiService = NetworkApiService();

  Future<Map<String, dynamic>> getLanguageList() async {
    try {
      final response = await _apiService.getResponse(ApiEndPoints().Lang_URL);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getLanguageList catch error $e");

      rethrow;
    }
  }

  Future<Map<String, dynamic>> getUserDetails() async {
    try {
      final response = await _apiService.getResponse(ApiEndPoints().USER_DETAILS_URL);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getUserDetails catch error $e");

      rethrow;
    }
  }
}
