abstract class BaseApiService {
  final String BASE_URL = "";

  Future<dynamic> getResponse(String url);
  Future<dynamic> postResponse(String url, String jsonBody);
  Future<dynamic> putResponse(String url, Map<String, String> jsonBody);
  // Future<dynamic> multipartFileResponse(String url,Map<String, String> jsonBody,List<XFile> images);
}
