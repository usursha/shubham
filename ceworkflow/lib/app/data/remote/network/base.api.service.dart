import 'package:image_picker/image_picker.dart';

abstract class BaseApiService {
  final String BASE_URL = "";

  Future<dynamic> getResponse(String url,ref);
  Future<dynamic> postResponse(String url, Map<String, dynamic> jsonBody,ref, bool isRefreshToken);
  Future<dynamic> putResponse(String url, Map<String, dynamic> jsonBody,ref);
  Future<dynamic> multipartFileResponse(
      String url, Map<String, dynamic> jsonBody, List<XFile> images,ref);
}
