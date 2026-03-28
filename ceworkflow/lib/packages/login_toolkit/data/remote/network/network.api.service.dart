import 'dart:convert';
import 'dart:io';

import 'package:ceworkflow/app/data/exception_handler.dart';
import 'package:ceworkflow/app/data/local/shared_preference.dart';
import 'package:ceworkflow/app/data/remote/network/api.end.points.dart';
import 'package:ceworkflow/app/utils/environment.dart';
import 'package:ceworkflow/app/view_model/AppInit/app_init.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:ceworkflow/packages/login_toolkit/data/remote/app.exception.dart';
import 'package:ceworkflow/packages/login_toolkit/data/remote/network/base.api.service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart';
import 'package:http/io_client.dart';

class NetworkApiService extends BaseApiService {
  String baseUrl = '';
  // final ioc = new HttpClient();

  NetworkApiService() {
    baseUrl = FlavorConfig.instance.values.baseUrl;
  }

  Future<HttpClient> _initialiseHttpClient() async {
    if (kDebugMode) {
      return await withoutSecurity();
    } else {
      if (container.read(appInitController).onSecurity) {
        return await withSecurity();
      } else {
        return await withoutSecurity();
      }
    }

    // if (container.read(appInitController).onSecurity) {
    //   return await withSecurity();
    // } else {
    //   return await withoutSecurity();
    // }
  }

  Future<HttpClient> withoutSecurity() async {
    // ================= without security -==========================

    final iocHttp = new HttpClient();
    iocHttp.badCertificateCallback = (X509Certificate cert, String host, int port) => true;

    return iocHttp;
  }

  Future<HttpClient> withSecurity() async {
    //  await CertReader.initialize(isOld : false);
    //  ByteData newCertificateValue = CertReader.getNewCert()!;

    // ============ with security -==============================

    String certificatePath = ApiEndPoints().sslCertificatePathProd;
    if (FlavorConfig.isDevelopment() || FlavorConfig.isUAT()) {
      certificatePath = ApiEndPoints().sslCertificatePathDev;
    }
    ByteData newCertificateValue = await rootBundle.load(certificatePath);

    SecurityContext securityContext = SecurityContext();
    securityContext.setTrustedCertificatesBytes(newCertificateValue.buffer.asUint8List());
    return HttpClient(context: securityContext);
  }

  Future<Map<String, dynamic>> getResponseNoAuth(String url) async {
    final ioc = await _initialiseHttpClient();
    Map<String, dynamic> responseJson;
    try {
      final http = new IOClient(ioc);

      final headers = {
        'Content-Type': 'application/json',
        "Accept": "application/json",
      };

      final response = await http.get(Uri.parse(baseUrl + url), headers: headers);
      print("getResponseNoAuth Response ${baseUrl + url} ${response.body}");
      ExceptionHandler().exceptionLog(msg: "🚀 GET ${baseUrl + url} - ${response.statusCode}");

      responseJson = returnResponse(response);
    }
    // on SocketException {
    //   print("getResponseNoAuth Response");
    //   ExceptionHandler().exceptionLog(msg: "No Internet Connection");
    //   throw FetchDataException('No Internet Connection');
    // }

    catch (e, st) {
      print("SocketException error $e");
      print(st);
      ExceptionHandler().exceptionLog(msg: "Network GetResponse catch error $e");
      rethrow;
    }
    return responseJson;
  }

  @override
  Future<Map<String, dynamic>> getResponse(String url) async {
    final ioc = await _initialiseHttpClient();
    Map<String, dynamic> responseJson;
    try {
      String token = await SharedPrefUtils.getString('token') ?? '';

      final http = new IOClient(ioc);

      final headers = {
        'Content-Type': 'application/json',
        "Accept": "application/json",
        "Authorization": "Bearer $token",
      };
      final response = await http.get(Uri.parse(baseUrl + url), headers: headers);
      ExceptionHandler().exceptionLog(msg: "🚀 GET ${baseUrl + url} - ${response.statusCode}");

      responseJson = returnResponse(response);
    } on SocketException {
      ExceptionHandler().exceptionLog(msg: "No Internet Connection");
      throw FetchDataException('No Internet Connection');
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "Network GetResponse catch error $e");
      rethrow;
    }
    return responseJson;
  }

  @override
  Future<Map<String, dynamic>> postResponse(String url, Map<String, String> jsonBody, [bool isRefreshToken = false]) async {
    final ioc = await _initialiseHttpClient();
    Map<String, dynamic> responseJson;
    try {
      //  Utils.toastMessage("${Uri.parse(baseUrl + url)} then");

      String token = await SharedPrefUtils.getString('token') ?? '';

      final http = new IOClient(ioc);

      final headers = {
        'Content-Type': 'application/json',
        "Accept": "application/json",
        // "Authorization": "Bearer $token",
      };
      final body = {'username': '${jsonBody['username']}', 'password': '${jsonBody['password']}'};

      final response = await http.post(Uri.parse(baseUrl + url), body: json.encode(body), headers: headers);

      ExceptionHandler().exceptionLog(msg: "🚀 POST ${baseUrl + url} - ${response.statusCode}");

      responseJson = returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "Network PostResponse catch error $e");
      rethrow;
    }

    return responseJson;
  }

  Map<String, dynamic> returnResponse(Response response) {
    switch (response.statusCode) {
      case 200:
        final Map<String, dynamic> responseJson = {'true': json.decode(utf8.decode(response.bodyBytes))};
        return responseJson;
      case 409:
        final Map<String, dynamic> responseJson = {'true': json.decode(utf8.decode(response.bodyBytes))};
        return responseJson;
      case 400:
        throw BadRequestException(response.toString());
      case 401:
        throw UnauthorisedException("401");

      case 403:
        throw UnauthorisedException("403");
      case 404:
        throw UnauthorisedException("404");
      case 500:
      default:
        throw FetchDataException('Error occurred while communication with server with status code : ${response.statusCode}');
    }
  }
}
