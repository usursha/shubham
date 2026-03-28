import 'package:ops360/Data/Remote/Network/api_end_points.dart';
import 'package:ops360/Data/Remote/Network/base_api_service.dart';
import 'package:ops360/Data/Remote/Network/network_api_service.dart';
import 'package:ops360/Data/Remote/app_exception.dart';
import 'package:ops360/commons/extensions/map_extensions.dart';

abstract class IUserVerificationRepository {
  Future<bool> verifyByToken(
      String username, String userId, String accessToken, String token);
}

class UserVerificationRepository implements IUserVerificationRepository {
  final BaseApiService _apiService;

  UserVerificationRepository() : _apiService = NetworkApiService();

  @override
  Future<bool> verifyByToken(
      String username, String userId, String accessToken, String token) async {
    bool? verified;
    try {
      Map<String, dynamic> response = await _apiService.postResponse(
          ApiEndPoints.verifyUser,
          _ParamBuilder.buildVerifyByTokenApiParams(
              username, userId, accessToken, token));
      verified = _ResponseParser.parseVerifyByTokenApiResponse(response);

      if (verified == null) {
        throw ResultException('response is null');
      }

      return verified;
    } on NetworkException catch (e) {
      throw ResultException(e.toString());
    }
  }
}

class _ParamBuilder {
  _ParamBuilder._internal();

  static Map<String, dynamic> buildVerifyByTokenApiParamsMap(
      String username, String userId, String accessToken, String token) {
    return <String, dynamic>{
      'username': username,
      'userId': userId,
      'accessToken': accessToken,
      'token': token
    };
  }

  static String buildVerifyByTokenApiParams(
      String username, String userId, String accessToken, String token) {
    return (buildVerifyByTokenApiParamsMap(username, userId, accessToken, token)
          ..removeWhere((key, value) => value == null))
        .json;
  }
}

class _ResponseParser {
  _ResponseParser._internal();

  static bool? parseVerifyByTokenApiResponse(Map<String, dynamic>? response) {
    return true;
  }
}
