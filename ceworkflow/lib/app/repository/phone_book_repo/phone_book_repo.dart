
import 'package:ceworkflow/app/data/exception_handler.dart';
import 'package:ceworkflow/app/data/remote/network/api.end.points.dart';
import 'package:ceworkflow/app/data/remote/network/base.api.service.dart';
import 'package:ceworkflow/app/data/remote/network/network.api.service.dart';

class PhoneBookRepo {
  final BaseApiService _apiService = NetworkApiService();

  Future<Map<String, dynamic>> getContactListData(ref, body) async {
    try {
      final response = await _apiService.postResponse(ApiEndPoints().Contact_List_URL,body, ref, false);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getContactListData catch error $e");

      rethrow;
    }
  }

  Future<Map<String, dynamic>> saveContactData(ref, body) async {
    try {
      final response = await _apiService.postResponse(ApiEndPoints().Save_Contact_URL,body, ref, false);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getContactListData catch error $e");

      rethrow;
    }
  }
}