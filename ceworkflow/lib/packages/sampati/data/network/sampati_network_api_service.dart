import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'dart:typed_data';

import 'package:ceworkflow/app/data/exception_handler.dart';
import 'package:ceworkflow/app/data/local/shared_preference.dart';
import 'package:ceworkflow/app/data/remote/network/api.end.points.dart';
import 'package:ceworkflow/app/data/remote/network_security/CertReader.dart';
import 'package:ceworkflow/app/utils/environment.dart';
import 'package:ceworkflow/app/utils/values.dart';
import 'package:ceworkflow/app/view_model/AppInit/app_init.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:ceworkflow/packages/login_toolkit/data/remote/app.exception.dart';
import 'package:ceworkflow/packages/sampati/data/network/sampati_base_api_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'package:http/http.dart';
import 'package:http/io_client.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:http/http.dart' as http1;

class SampatiNetworkApiService extends BaseApiService {
  String baseUrl = 'https://ftweb.hitachi-payments.com:8443';
  // final ioc = new HttpClient();

  SampatiNetworkApiService() {
    // baseUrl = FlavorConfig.instance.values.baseUrl;
    // ioc.badCertificateCallback =
    //     (X509Certificate cert, String host, int port) => true;
  }

  Future<HttpClient> _initialiseHttpClient() async {
    return await withoutSecurity();
    // if(kDebugMode)
    // {
    //   return await withoutSecurity();
    // }
    // else{
    //   // if (container.read(appInitController).onSecurity) {
    //   //   return await withSecurity();
    //   // } else {
    //     return await withoutSecurity();
    //   // }
    // }

  }

  Future<HttpClient> withoutSecurity() async {
    // ================= without security -==========================

    final iocHttp = new HttpClient();
    iocHttp.badCertificateCallback =
        (X509Certificate cert, String host, int port) => true;

    return iocHttp;
  }

  Future<HttpClient> withSecurity() async {
    //  await CertReader.initialize(isOld : false);
    //  ByteData newCertificateValue = CertReader.getNewCert()!;

    // ============ with security -==============================

    String certificatePath = ApiEndPoints().sampattiSslCertificatePathProd;
    // if(FlavorConfig.isDevelopment())
    // {
    //   certificatePath = ApiEndPoints().sslCertificatePathDev;
    // }
    ByteData newCertificateValue = await rootBundle.load(certificatePath);

    SecurityContext securityContext = SecurityContext();
    securityContext.setTrustedCertificatesBytes(newCertificateValue.buffer.asUint8List());
    return HttpClient(context: securityContext);
  }

  @override
  Future<Map<String, dynamic>> getResponse(String url) async {
    final ioc = await _initialiseHttpClient();
    Map<String, dynamic> responseJson;
    try {
      String username = await SharedPrefUtils.getString('username') ?? '';
      String token = await SharedPrefUtils.getString('sampati_token') ?? '';

      final http = new IOClient(ioc);

      final headers = {
        'Content-Type': 'application/json',
        "Accept": "application/json",
        "Authorization": "Bearer $token",
      };
      final beforeCallingTime = DateTime.now();
      final response = await http.get(Uri.parse(baseUrl + url), headers: headers);
      final afterCalling = DateTime.now();
      debugPrint("${baseUrl + url} ${response.body}");
      String logs = "\n\n----------------------------------\n----------------------------------\n\nUser: $username,\nDate: ${DateTime.now()},\nResponse Time: ${_timeDifference(beforeCalling: beforeCallingTime,afterCalling: afterCalling)},\nMethod: GET,\nAPI: ${baseUrl+url},\nResponse: ${response.statusCode} - ${response.body}";
      _writeLog(logs);

      ExceptionHandler().exceptionLog(msg: "🚀 Sampatti GET ${baseUrl + url} - ${response.statusCode}");

      responseJson = returnResponse(response);

    // } on SocketException {
    //   throw FetchDataException('No Internet Connection');
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "Sampatti Network getResponse Error $e");
      rethrow;
    }
    return responseJson;
  }

  @override
  Future<Map<String, dynamic>> postResponse(
      String url, Map<String, String> jsonBody) async {
     final ioc = await _initialiseHttpClient();
    // final HttpClient _httpClient;
    Map<String, dynamic> responseJson;
    try {
      //  Utils.toastMessage("${Uri.parse(baseUrl + url)} then");

      // String sampati_token = await SharedPrefUtils.getString('sampati_token') ?? '';

      String username = await SharedPrefUtils.getString('username') ?? '';
      String token = await SharedPrefUtils.getString('sampati_token') ?? '';
      final http = new IOClient(ioc);

      final headers = {
        'Content-Type': 'application/json',
        "Accept": "application/json",
      };

      final beforeCallingTime = DateTime.now();
      final response = await http.post(Uri.parse(baseUrl + url), body: json.encode(jsonBody), headers: headers);

      final afterCalling = DateTime.now();
      debugPrint("${baseUrl + url} ${response.body}");
      String logs = "\n\n----------------------------------\n----------------------------------\n\nUser: $username,\nDate: ${DateTime.now()},\nResponse Time: ${_timeDifference(beforeCalling: beforeCallingTime,afterCalling: afterCalling)},\nMethod: GET,\nAPI: ${baseUrl+url},\nResponse: ${response.statusCode} - ${response.body}";
      _writeLog(logs);

      ExceptionHandler().exceptionLog(msg: "🚀 Sampatti POST ${baseUrl + url} - ${response.statusCode}");


      responseJson = returnResponse(response);
    // } on SocketException {
    //   ExceptionHandler().exceptionLog(msg: 'No Internet Connection');
    //   throw FetchDataException('No Internet Connection');
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: 'Sampatti Network postResponse catch $e');
      rethrow;
    }

    return responseJson;
  }

  Map<String, dynamic> returnResponse(Response response) {
    switch (response.statusCode) {
      case 200:
        final Map<String, dynamic> responseJson = {
          'true': json.decode(utf8.decode(response.bodyBytes))
        };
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
        throw FetchDataException(
            'Error occurred while communication with server with status code : ${response.statusCode}');
    }
  }

  _writeLog(String text) async {

    try{
      bool? isLogging = await SharedPrefUtils.getBool(CeValues.logValue);
      if(isLogging ?? false)
      {
        final bool storageStatus = await Permission.manageExternalStorage.isGranted;
        if (storageStatus) {
          debugPrint("write logs called in smapatti service network service");

          String fileName = "ce_log_data.txt";
          String preText = "";
          File file;
          // final Directory directory = await getApplicationDocumentsDirectory();
          Directory directory = Directory('/storage/emulated/0/Download');
          if (!await directory.exists()) {
            directory = (await getExternalStorageDirectory())!;
          }
          if (await File("${directory.path}/$fileName").exists()) {
            file = File("${directory.path}/$fileName");
            // preText = await rootBundle.loadString('${directory.path}/$fileName');
          } else {
            file = File('${directory.path}/$fileName');
          }
          file.createSync();
          final fileSize = file.lengthSync();
          file.writeAsStringSync(text,mode: FileMode.append);
        }

      }
    }catch (e)
    {
      ExceptionHandler().exceptionLog(msg: "Sampatti Logs error $e");
    }


  }

  String _timeDifference({required DateTime beforeCalling,required DateTime afterCalling}){
    try{
      Duration difference = afterCalling.difference(beforeCalling);

      // Print the difference in minutes, seconds, and milliseconds
      int minutes = difference.inMinutes;
      int seconds = difference.inSeconds % 60;
      int milliseconds = difference.inMilliseconds % 1000;

      String differenceTime = '$minutes minutes, $seconds seconds, $milliseconds milliseconds';
      return differenceTime;
    }catch(e){
      return "";
    }
  }
}
