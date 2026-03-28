import 'package:ops360/Data/Remote/Network/api_end_points.dart';
import 'package:ops360/Data/Remote/Network/base_api_service.dart';
import 'package:ops360/Data/Remote/Network/network_api_service.dart';
import 'package:ops360/Data/Remote/app_exception.dart';
import 'package:ops360/View/Auth/onboarding/models/auth_response.dart';
import 'package:ops360/View/Auth/onboarding/models/user.dart';
import 'package:ops360/commons/extensions/map_extensions.dart';
import 'package:ops360/commons/extensions/string_extensions.dart';

abstract class IAuthRepository {
  Future<AuthResponse> authByPassword(String username, String password,
      {String? captcha});
}

class AuthRepository implements IAuthRepository {
  final BaseApiService _apiService;

  AuthRepository() : _apiService = NetworkApiService();

  @override
  Future<AuthResponse> authByPassword(String username, String password,
      {String? captcha}) async {
    AuthResponse? authResponse;
    try {
      Map<String, dynamic> response = await _apiService.postResponse(
          ApiEndPoints.signIn,
          _ParamBuilder.buildAuthByPasswordApiParams(username, password,
              captcha: captcha));
      // print('signIn $response');
      authResponse = _ResponseParser.parseAuthByPasswordApiResponse(response);

      if (authResponse == null) {
        throw ResultException('response is null');
      }
      return authResponse;
    } on NetworkException catch (e) {
      throw ResultException(e.toString());
    }
  }
}

class _ParamBuilder {
  _ParamBuilder._internal();

  static Map<String, dynamic> buildAuthByPasswordApiParamsMap(
      String username, String password,
      {String? captcha}) {
    return <String, dynamic>{
      'username': username,
      'password': password,
      'captcha': captcha
    };
  }

  static String buildAuthByPasswordApiParams(String username, String password,
      {String? captcha}) {
    return (buildAuthByPasswordApiParamsMap(username, password,
            captcha: captcha)
          ..removeWhere((key, value) => value == null))
        .json;
  }
}

class _ResponseParser {
  _ResponseParser._internal();

  static AuthResponse? parseAuthByPasswordApiResponse(
      Map<String, dynamic>? response) {
    if (response == null || response.isEmpty) {
      return null;
    }

    Map<String, dynamic>? coreResponse;

    if (response case {'true': String str?}) {
      coreResponse = str.json;
    }

    String? accessToken;

    if (coreResponse case {'accessToken': String token?}) {
      accessToken = token;
    }

    if (accessToken.isNullOrWithoutChars) {
      return null;
    }

    User? user;
    if (coreResponse
        case {'representation': {'userDetails': Map<String, dynamic> userJson?}}
        when userJson.isNotEmpty) {
      user = User.fromJson(userJson);
    }

    if (user == null) {
      return null;
    }

    return AuthResponse(accessToken: accessToken!, user: user);
  }
}
