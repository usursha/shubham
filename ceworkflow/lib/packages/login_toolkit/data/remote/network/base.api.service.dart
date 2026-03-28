abstract class BaseApiService {

  final String BASE_URL = "";

  Future<Map<String, dynamic>> getResponse(String url);
  Future<Map<String, dynamic>> getResponseNoAuth(String url);
  Future<Map<String, dynamic>> postResponse(String url,Map<String, String> jsonBody,[bool isRefreshToken]);

}