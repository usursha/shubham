import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

import '../app_exception.dart';
import 'base_api_service.dart';

class NetworkApiService extends BaseApiService {
  // String baseUrl = 'http://localhost:8085';

  NetworkApiService() {
    // baseUrl = FlavorConfig.instance.values.baseUrl;
  }

  @override
  Future<Map<String, dynamic>> getResponse(String url) async {
    Map<String, dynamic> responseJson;
    try {
      print("${Uri.parse(url)} then");
      final response = await http.get(Uri.parse(url));
      responseJson = returnResponse(response);
      print("${response.body} then");
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    } catch (e) {
      rethrow;
    }
    return responseJson;
  }

  @override
  Future<Map<String, dynamic>> postResponse(String url, String jsonBody) async {
    Map<String, dynamic> responseJson;
    try {
      //  Utils.toastMessage("${Uri.parse(baseUrl + url)} then");

      final headers = {'Content-Type': 'application/json'};

      print(url);

      final response =
          await http.post(Uri.parse(url), body: jsonBody, headers: headers);

      print(response.body);

      responseJson = returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    } catch (e) {
      print('in network api $e');
      rethrow;
    }

    return responseJson;
  }

  @override
  Future putResponse(String url, Map<String, String> jsonBody) async {
    dynamic responseJson;
    try {
      final response = await http.put(Uri.parse(url), body: jsonBody);
      responseJson = returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
    return responseJson;
  }

  // @override
  // Future multipartFileResponse(
  //     String url, Map<String, String> jsonBody, List<XFile> files) async {
  //   dynamic responseJson;
  //   try {
  //     //  Utils.toastMessage("${Uri.parse(baseUrl + url)} then");

  //     final headers = {'Content-Type': 'application/json'};

  //     //    Map<String,String> headers={
  //     //   "Authorization":"Bearer $token",
  //     //   "Content-type": "multipart/form-data"
  //     // };

  //     // Prepare HTTP request
  //     var request = await http.MultipartRequest('POST', Uri.parse(url));

  //     // Attach files to the request
  //     for (var file in files) {
  //       request.files
  //           .add(await http.MultipartFile.fromPath('image', file.path));
  //     }

  //     request.headers.addAll(headers);
  //     request.fields
  //         .addAll({"name": "test", "email": "test@gmail.com", "id": "12345"});

  //     print("request: " + request.toString());

  //     var response = await request.send();
  //     print("This is response:" + response.toString());

  //     responseJson = returnResponse(response as http.Response);
  //   } on SocketException {
  //     throw FetchDataException('No Internet Connection');
  //   }
  //   return responseJson;
  // }

  dynamic returnResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
        final Map<String, dynamic> responseJson = {
          'true': json.decode(utf8.decode(response.bodyBytes))
        };
        return responseJson;
      case 400:
        throw BadRequestException(response.toString());
      case 401:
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
}
