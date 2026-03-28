import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:ceworkflow/app/data/exception_handler.dart';
import 'package:ceworkflow/app/data/local/shared_preference.dart';
import 'package:ceworkflow/app/data/remote/app.exception.dart';
import 'package:ceworkflow/app/data/remote/network/api.end.points.dart';
import 'package:ceworkflow/app/data/remote/network/base.api.service.dart';
import 'package:ceworkflow/app/data/remote/network_security/CertReader.dart';
import 'package:ceworkflow/app/utils/dialog_utils.dart';
import 'package:ceworkflow/app/utils/environment.dart';
import 'package:ceworkflow/app/view_model/AppInit/app_init.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/home_screen_controller.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:ceworkflow/packages/login_toolkit/controllers/loginController.dart';
import 'package:ceworkflow/packages/login_toolkit/data/models/refresh_token_response.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as https;
import 'package:http/io_client.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../utils/values.dart';

enum RequestType { GET, POST, PUT, DELETE, MULTIPART }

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
    iocHttp.badCertificateCallback =
        (X509Certificate cert, String host, int port) => true;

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
    securityContext
        .setTrustedCertificatesBytes(newCertificateValue.buffer.asUint8List());
    return HttpClient(context: securityContext);
  }

  Future<Position?> getCurrentLocation() async {
    try {
      await Geolocator.requestPermission();
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        ScaffoldMessenger.of(
                NavigationService.navigatorKey.currentState!.context)
            .showSnackBar(
          SnackBar(
            backgroundColor: Colors.red,
            content:
                Text('Something went wrong ,Location permission denied !!!!'),
          ),
        );

        return null;
      }

      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);

      return position ?? null;
    } catch (e) {
      ScaffoldMessenger.of(NavigationService.navigatorKey.currentState!.context)
          .showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content:
              Text('Something went wrong ,Location permission denied !!!!'),
        ),
      );
    }
  }

  @override
  Future<Map<String, dynamic>> getResponse(String url, ref) async {
    final ioc = await _initialiseHttpClient();
    Map<String, dynamic> responseJson;
    try {
      String username = await SharedPrefUtils.getString('username') ?? '';
      String token = await SharedPrefUtils.getString('token') ?? '';
      String local = await SharedPrefUtils.getString('local') ?? 'en';
      String latitude = await SharedPrefUtils.getString('latitude') ?? '';
      String longitude = await SharedPrefUtils.getString('longitude') ?? '';

      final http = new IOClient(ioc);
      // Position? position = await getCurrentLocation();

      final headers = {
        'Content-Type': 'application/json;charset=UTF-8',
        'Charset': 'utf-8',
        "Accept": "application/json",
        'Latitude': '$latitude',
        'Longitude': '$longitude',
        "Authorization": "Bearer $token",
        'Accept-Language': '$local',
      };
      final beforeCallingTime = DateTime.now();
      final response =
          await http.get(Uri.parse(baseUrl + url), headers: headers);
      final afterCalling = DateTime.now();
      debugPrint("${baseUrl + url} ${response.body}");
      debugPrint(
          "beforeCalling ${beforeCallingTime} afterCalling ${afterCalling}");
      String logs =
          "\n\n----------------------------------\n----------------------------------\n\nUser: $username,\nDate: ${DateTime.now()},\nResponse Time: ${_timeDifference(beforeCalling: beforeCallingTime, afterCalling: afterCalling)},\nMethod: GET,\nAPI: ${baseUrl + url},\nResponse: ${response.statusCode} - ${response.body}";
      _writeLog(logs);
      ExceptionHandler().exceptionLog(
          msg: "🚀 GET ${Uri.parse(baseUrl + url)} : ${response.statusCode}");

      // responseJson = await returnResponse(response, ref);
      responseJson = await returnResponse2(
          response, ref, url, "", "", RequestType.GET, false);
    } on SocketException {
      ExceptionHandler()
          .exceptionLog(msg: "No Internet Connection : GET - $url");
      throw FetchDataException('No Internet Connection');
    } catch (e) {
      ExceptionHandler()
          .exceptionLog(msg: 'Network getResponse catch error $e');

      rethrow;
    }
    return responseJson;
  }

  @override
  Future<Map<String, dynamic>> postResponse(String url,
      Map<String, dynamic> jsonBody, ref, bool isRefreshToken) async {
    final ioc = await _initialiseHttpClient();
    Map<String, dynamic> responseJson;
    try {
      //  Utils.toastMessage("${Uri.parse(baseUrl + url)} then");
      String username = await SharedPrefUtils.getString('username') ?? '';
      String token = await SharedPrefUtils.getString('token') ?? '';
      String local = await SharedPrefUtils.getString('local') ?? 'en';
      String latitude = await SharedPrefUtils.getString('latitude') ?? '';
      String longitude = await SharedPrefUtils.getString('longitude') ?? '';

      final http = new IOClient(ioc);
      // Position? position = await getCurrentLocation();

      final headers = {
        'Content-Type': 'application/json;charset=UTF-8',
        'Charset': 'utf-8',
        "Accept": "application/json",
        "Authorization": "Bearer $token",
        'Accept-Language': '$local',
        'Latitude': '$latitude',
        'Longitude': '$longitude',
      };

      final beforeCallingTime = DateTime.now();
      final response = await http.post(Uri.parse(baseUrl + url),
          body: json.encode(jsonBody), headers: headers);
      debugPrint("${baseUrl + url} ${response.body}");
      final afterCalling = DateTime.now();

      String logs =
          "\n\n----------------------------------\n----------------------------------\n\nUser: $username,\nDate: ${DateTime.now()},\nResponse Time: ${_timeDifference(beforeCalling: beforeCallingTime, afterCalling: afterCalling)},\nMethod: GET,\nAPI: ${baseUrl + url},\nResponse: ${response.statusCode} - ${response.body}";
      _writeLog(logs);

      ExceptionHandler().exceptionLog(
          msg: "🚀 POST ${baseUrl + url} - ${response.statusCode}");

      // responseJson = await returnResponse(response, ref);
      responseJson = await returnResponse2(
          response, ref, url, jsonBody, "", RequestType.POST, isRefreshToken);
    } on SocketException {
      ExceptionHandler()
          .exceptionLog(msg: 'No Internet Connection : POST - $url');
      throw FetchDataException('No Internet Connection');
    } catch (e) {
      ExceptionHandler()
          .exceptionLog(msg: 'Network postResponse catch error $e');
      rethrow;
    }

    return responseJson;
  }

  @override
  Future putResponse(String url, Map<String, dynamic> jsonBody, ref) async {
    final ioc = await _initialiseHttpClient();
    dynamic responseJson;
    try {
      //  Utils.toastMessage("${Uri.parse(baseUrl + url)} then");
      final http = new IOClient(ioc);
      // Position? position = await getCurrentLocation();

      String username = await SharedPrefUtils.getString('username') ?? '';
      String token = await SharedPrefUtils.getString('token') ?? '';
      String local = await SharedPrefUtils.getString('local') ?? 'en';
      String latitude = await SharedPrefUtils.getString('latitude') ?? '';
      String longitude = await SharedPrefUtils.getString('longitude') ?? '';

      final headers = {
        'Content-Type': 'application/json;charset=UTF-8',
        'Charset': 'utf-8',
        "Accept": "application/json",
        "Authorization": "Bearer $token",
        'Accept-Language': '$local',
        'Latitude': '$latitude',
        'Longitude': '$longitude',
      };

      final beforeCallingTime = DateTime.now();
      final response = await http.put(Uri.parse(baseUrl + url),
          body: json.encode(jsonBody), headers: headers);
      final afterCalling = DateTime.now();
      debugPrint("${baseUrl + url} ${response.body}");

      String logs =
          "\n\n----------------------------------\n----------------------------------\n\nUser: $username,\nDate: ${DateTime.now()},\nResponse Time: ${_timeDifference(beforeCalling: beforeCallingTime, afterCalling: afterCalling)},\nMethod: GET,\nAPI: ${baseUrl + url},\nResponse: ${response.statusCode} - ${response.body}";
      _writeLog(logs);

      ExceptionHandler()
          .exceptionLog(msg: "PUT ${baseUrl + url} - ${response.statusCode}");

      // responseJson = await returnResponse(response, ref);
      responseJson = await returnResponse2(
          response, ref, url, jsonBody, "", RequestType.PUT, false);
    } on SocketException {
      ExceptionHandler()
          .exceptionLog(msg: "No Internet Connection : PUT - $url");
      throw FetchDataException('No Internet Connection');
    } catch (e) {
      ExceptionHandler()
          .exceptionLog(msg: 'Network PutResponse catch error $e');
      rethrow;
    }
    return responseJson;
  }

  @override
  Future multipartFileResponse(
      String url, Map<String, dynamic> jsonBody, List<XFile> files, ref) async {
    final ioc = await _initialiseHttpClient();
    dynamic responseJson;
    try {
      //  Utils.toastMessage("${Uri.parse(baseUrl + url)} then");
      final http = new IOClient(ioc);
      // Position? position = await getCurrentLocation();

      String username = await SharedPrefUtils.getString('username') ?? '';
      String token = await SharedPrefUtils.getString('token') ?? '';
      String latitude = await SharedPrefUtils.getString('latitude') ?? '';
      String longitude = await SharedPrefUtils.getString('longitude') ?? '';

      final headers = {
        'Content-Type': 'multipart/form-data',
        "Accept": "application/json",
        "Authorization": "Bearer $token",
        'Latitude': '$latitude',
        'Longitude': '$longitude',
      };

      //    Map<String,String> headers={
      //   "Authorization":"Bearer $token",
      //   "Content-type": "multipart/form-data"
      // };

      // Prepare HTTP request
      final beforeCallingTime = DateTime.now();
      var request =
          await https.MultipartRequest('POST', Uri.parse(baseUrl + url));

      // Attach files to the request
      for (var file in files) {
        request.files
            .add(await https.MultipartFile.fromPath('image', file.path));
      }

      request.headers.addAll(headers);
      request.fields
          .addAll({"name": "test", "email": "test@gmail.com", "id": "12345"});

      // var response = await request.send();
      final response = await http.send(request);

      final afterCalling = DateTime.now();

      String logs =
          "\n\n----------------------------------\n----------------------------------\n\nUser: $username,\nDate: ${DateTime.now()},\nResponse Time: ${_timeDifference(beforeCalling: beforeCallingTime, afterCalling: afterCalling)},\nMethod: GET,\nAPI: ${baseUrl + url},\nResponse: ${response.statusCode} - ${response}";
      _writeLog(logs);
      ExceptionHandler().exceptionLog(
          msg: "Multipart ${baseUrl + url} - ${response.statusCode}");
      // responseJson = await returnResponse(response as https.Response, ref);
      responseJson = await returnResponse2(response as https.Response, ref, url,
          jsonBody, files, RequestType.MULTIPART, false);
    } on SocketException {
      ExceptionHandler()
          .exceptionLog(msg: "No Internet Connection : MULTI - $url");
      throw FetchDataException('No Internet Connection');
    }
    return responseJson;
  }

  dynamic returnResponse(https.Response response, ref) async {
    switch (response.statusCode) {
      case 200:
        final Map<String, dynamic> responseJson = {
          'true': json.decode(utf8.decode(response.bodyBytes))
        };
        return responseJson;
      case 400:
        throw BadRequestException(response.toString());
      case 401:
        _handleUnauthorized(ref);
        throw UnauthorisedException(response.body.toString());
      case 403:
        throw UnauthorisedException(response.body.toString());
      case 404:
        throw UnauthorisedException(response.body.toString());
      case 500:
      default:
        throw FetchDataException(
            'Error occurred while communication with server with status code : ${response.statusCode}');
    }
  }

  dynamic returnResponse2(https.Response response, ref, url, request, files,
      RequestType requestType, bool isRefreshToken) async {
    switch (response.statusCode) {
      case 200:
        final Map<String, dynamic> responseJson = {
          'true': json.decode(utf8.decode(response.bodyBytes))
        };
        return responseJson;

      case 400:
        throw BadRequestException(response.toString());
      case 401:
        // if (isRefreshToken){
        DialogUtils.showUnauthorisedDialog(
            NavigationService.navigatorKey.currentContext!,
            'Session timed out',
            "Your session has been timed out. Please login again", () {
          if (ref.watch(homeScreenController).apiCallStart != false) {
            ref.watch(homeScreenController).stopTimer();
          }
          ref.read(appInitController).logoutUser();
        });
        // }else{
        //   await ref.read(loginController).fetchRefershToken();
        //   if(requestType == RequestType.GET){
        //     await getResponse(url, ref);
        //   }else if(requestType == RequestType.POST){
        //     await postResponse(url,request, ref,isRefreshToken);
        //   }else if(requestType == RequestType.PUT){
        //     await putResponse(url,request, ref);
        //   }else if(requestType == RequestType.MULTIPART){
        //     await multipartFileResponse(url,request, files, ref);
        //   }
        //
        // }

        // _handleUnauthorized(ref);
        throw UnauthorisedException(response.body.toString());
      case 403:
        throw UnauthorisedException(response.body.toString());
      case 404:
        throw UnauthorisedException(response.body.toString());
      case 500:
      default:
        throw FetchDataException(
            'Error occurred while communication with server with status code : ${response.statusCode}');
    }
  }

  Future<void> _handleUnauthorized(ref) async {
    try {
      DialogUtils.showUnauthorisedDialog(
          NavigationService.navigatorKey.currentContext!,
          'Session timed out',
          "Your session has been timed out. Please login again", () {
        if (ref.watch(homeScreenController).apiCallStart != false) {
          ref.watch(homeScreenController).stopTimer();
        }

        ref.read(appInitController).logoutUser();
      });

      // if (ref.watch(loginController).expireOpenPopup == false) {
      //   ref.watch(loginController).expireOpenPopup = false;
      //   ref.watch(loginController).notifyListeners();
      //   // DialogUtils.showUnauthorisedDialog(
      //   //     NavigationService.navigatorKey.currentContext!,
      //   //     'Invalid Access Token!!!',
      //   //     "Unauthorised Request: 401", () {
      //   //   if (ref.watch(homeScreenController).apiCallStart != false) {
      //   //     ref.watch(homeScreenController).stopTimer();
      //   //   }
      //   //   ref.watch(loginController).expireOpenPopup = true;

      //   //   ref.read(appInitController).logoutUser();
      //   // });

      //   // DialogUtils.showCustomError(
      //   //     NavigationService.navigatorKey.currentContext!,
      //   //     'There was an error while login',
      //   //     "Token expire");

      //   ref.read(loginController).fetchRefershToken();
      // }

      // ref.read(loginController).fetchRefershToken();
    } catch (e) {
      // ref.watch(loginController).expireOpenPopup = true;

      DialogUtils.showUnauthorisedDialog(
          NavigationService.navigatorKey.currentContext!,
          'Session timed out',
          "Your session has been timed out. Please login again", () {
        if (ref.watch(homeScreenController).apiCallStart != false) {
          ref.watch(homeScreenController).stopTimer();
        }

        ref.read(appInitController).logoutUser();
      });
    }
  }

  _writeLog(String text) async {
    try {
      bool? isLogging = await SharedPrefUtils.getBool(CeValues.logValue);
      if (isLogging ?? false) {
        final bool storageStatus =
            await Permission.manageExternalStorage.isGranted;
        if (storageStatus) {
          debugPrint("write logs called in network service");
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
          file.writeAsStringSync(text, mode: FileMode.append);
        }
      }
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "Logs error $e");
    }
  }

  String _timeDifference(
      {required DateTime beforeCalling, required DateTime afterCalling}) {
    try {
      Duration difference = afterCalling.difference(beforeCalling);

      // Print the difference in minutes, seconds, and milliseconds
      int minutes = difference.inMinutes;
      int seconds = difference.inSeconds % 60;
      int milliseconds = difference.inMilliseconds % 1000;

      String differenceTime =
          '$minutes minutes, $seconds seconds, $milliseconds milliseconds';
      return differenceTime;
    } catch (e) {
      return "";
    }
  }
}
