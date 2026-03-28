import 'package:ceworkflow/app/data/exception_handler.dart';
import 'package:ceworkflow/app/data/local/shared_preference.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:ceworkflow/packages/login_toolkit/data/remote/network/api.end.points.dart';
import 'package:ceworkflow/packages/login_toolkit/data/remote/network/base.api.service.dart';
import 'package:ceworkflow/packages/login_toolkit/data/remote/network/network.api.service.dart';

class UserRepo {
  final BaseApiService _apiService = NetworkApiService();

  Future<Map<String, dynamic>> getLoginData(userName, password) async {
    try {
      final response = await _apiService.postResponse(ApiEndPoints().LOGIN_URL,
          {'username': '$userName', 'password': '$password'});
      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getLoginData catch error $e");

      rethrow;
    }
  }

  Future<Map<String, dynamic>> getRefreshTokenData() async {
    String? refreshToken = await SharedPrefUtils.getString('refreshToken');

    try {

      final response = await _apiService.postResponse(
          ApiEndPoints().Refresh_Token_URL, {"refreshToken": refreshToken!},true);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getRefreshTokenData catch error $e");

      rethrow;
    }
  }

  Future<Map<String, dynamic>> getAppVersionData() async {
    try {
      final response = await _apiService.getResponseNoAuth(ApiEndPoints().App_Config_URL);
      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getAppVersionData catch error $e");

      rethrow;
    }
  }
}
