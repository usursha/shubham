
import 'dart:convert';
import 'package:ceworkflow/app/core/api_header.dart';
import 'package:ceworkflow/app/feature/guidelines/data/data_source/guidelines_data_source.dart';
import 'package:ceworkflow/app/feature/guidelines/data/models/guidelines_response_model.dart';
import 'package:ceworkflow/app/feature/guidelines/domain/entities/guidelines_entity.dart';
import 'package:ceworkflow/app/utils/environment.dart';
import 'package:flutter_framework/app/core/http_helper/api_response_status_model.dart';
import 'package:flutter_framework/app/core/http_helper/http_client.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Mocks
class MockHttpClientManager extends Mock implements HttpClientManager {}

class MockApiHeader extends Mock implements ApiHeader {} // If ApiHeader has non-static methods you need to mock

class MockFlutterSecureStorage extends Mock implements FlutterSecureStorage {}

class MockUseCaseRequestModel extends Mock implements UseCaseRequestModel {}

class MockGuidelinesDataSource extends Mock implements GuidelinesDataSource {}

class MockHttpClient extends Mock implements HttpClientManager {}


void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late MockHttpClient mockHttpClient;
  late GuidelinesDataSourceImpl dataSource;

    setUpAll(() {
      // Fallback for any() from mocktail if complex types are used
      registerFallbackValue(Uri.parse('http://example.com'));
      registerFallbackValue(MockUseCaseRequestModel());
      FlavorConfig(
          flavor: Flavor.DEV,
          color: ColorWrapper.whiteColor,
          appVersion: "v1.0.51",
          values: FlavorValues(
            baseUrl: "https://ops360uat.hitachi-payments.com/ops/gateway",
          ));
    });

    setUp(() {
      mockHttpClient = MockHttpClient();
      dataSource = GuidelinesDataSourceImpl(httpClientManager: mockHttpClient);
      SharedPreferences.setMockInitialValues({});
    });

  final tUseCaseRequestModel = UseCaseRequestModel();

  test('Guidelines Data Source - should return html body if the http call completes successfully', () async {
    // Arrange
    final guidelinesResponseJson = {
      "srno": null,
      "content": "<!DOCTYPE html>\r\n<html lang=\"en\">\r\n<head>\r\n  <meta charset=\"UTF-8\">\r\n  <meta name=\"viewport\" content=\"width=device-width, initial-scale=1\"> <!-- ✅ Ensures responsive scaling -->\r\n  <title>Incentive Policy</title>\r\n\r\n  <!-- ✅ Bootstrap CSS CDN -->\r\n  <link href=\"https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css\" rel=\"stylesheet\">\r\n\r\n  <style>\r\n    h1 {\r\n      color: green;\r\n    }\r\n    .info-box {\r\n      border: 1px solid #ccc;\r\n      border-radius: 10px;\r\n      padding: 1rem;\r\n      box-shadow: 0 1px 1px rgba(0,0,0,0.1);\r\n      background-color: white;\r\n      margin-bottom: 1.5rem;\r\n    }\r\n\t.info-box1 {\r\n      border: 1px solid #ccc;\r\n      border-radius: 10px;\r\n      box-shadow: 0 1px 1px rgba(0,0,0,0.1);\r\n      background-color: white;\r\n      margin-bottom: 1.5rem;\r\n      padding-bottom: 0;\r\n    }\r\n    body {\r\n      background-color: #f8f9fa;\r\n    }\r\n\ttable {\r\n      border-spacing: 0;\r\n      border: 2px solid #007bff;\r\n      border-radius: 12px;\r\n      overflow: hidden;\r\n    }\r\n  </style>\r\n</head>\r\n<body>\r\n\r\n<div class=\"container py-4\">\r\n  \r\n  <div class=\"info-box\">\r\n    <p>Channel Executives can earn additional incentive equivalent to the average of last 3 months incentive earned if they are consistent in earning every month.</p>\r\n    <p>For example, if a CE earns Rs. 2000 in Month-1, Rs. 8000 in month 2 and Rs. 200 in Month 3, then the CE will earn an additional of Rs. 4000 [(2000+8000+2000)/3] consistency bonus in month-3. Hit total incentive in month-3 will be Rs. 4000+2000=6000.</p>\r\n  </div>\r\n\r\n  <div class=\"info-box1\">\r\n    <div class=\"table-responsive\">\r\n      <table class=\"table table-bordered table-striped table-hover\">\r\n        <thead class=\"table-secondary\">\r\n          <tr>\r\n            <td>Txn. Improvement*</td>\r\n            <td>Incentive amount (&#8377;)</td>\r\n          </tr>\r\n        </thead>\r\n        <tbody>\r\n          <tr><td>1 to 3</td><td>2,000</td></tr>\r\n          <tr><td>4 to 6</td><td>5,000</td></tr>\r\n          <tr><td>7 to 10</td><td>8,000</td></tr>\r\n          <tr><td>&gt; 10</td><td>15,000</td></tr>\r\n        </tbody>\r\n      </table>\r\n    </div>\r\n  </div>\r\n  \r\n  <strong>The supervisory level incentive % continues to be as below:</strong>\r\n\r\n  <div class=\"mt-3 info-box1\">\r\n    <div class=\"table-responsive\">\r\n      <table class=\"table table-bordered table-striped table-hover\">\r\n        <thead class=\"table-secondary\">\r\n          <tr>\r\n            <td>Unit</td>\r\n            <td>% of total CE earning mapped</td>\r\n          </tr>\r\n        </thead>\r\n        <tbody>\r\n          <tr><td>Payouts to CM (Channel Manager)</td><td>20%</td>\r\n          <tr><td>Payouts to SCM (State Channel Manager)</td><td>10%</td>\r\n          <tr><td>Payouts to ZH (Zonal Head)</td><td>5%</td>\r\n\t\t</tbody>\r\n\t\t</table>\r\n\t\t</div>\r\n\t</div>\r\n\t<strong>\r\n\tConsistency Bonus will also get considered during computation of supervisory incentives.\r\n\t</strong>\r\n"
    };

    var res = guidelinesResponseModelFromJson(jsonEncode(guidelinesResponseJson));
    GuidelinesEntity data = GuidelinesEntity(body: res.content);

    when(() => mockHttpClient.getAPI(
      apiURL: "https://ops360uat.hitachi-payments.com/ops/gateway/app/guideline/get-guidelines-details",
      header: any(named: 'header'),
    )).thenAnswer((_) async {
      return APIResponseStatusModel(status: RequestStatus.SUCCESS, message: null, body: guidelinesResponseJson);
    });
    // Act
    final result = await dataSource.getGuidelinesData(useCaseRequestModel: tUseCaseRequestModel,isTestCaseRun: true);
    // Assert
    expect(result.status, RequestStatus<GuidelinesEntity>(
      RequestStatus.SUCCESS,
      null,
      data,
    ).status);

    verify(() => mockHttpClient.getAPI(
      apiURL: "https://ops360uat.hitachi-payments.com/ops/gateway/app/guideline/get-guidelines-details",
      header: any(named: 'header'),
    )).called(1);
  });

  const String tErrorMessage = 'Guidelines Error';

  test('Guidelines Data Source - should return Error failure when the call to data source is unsuccessful', () async {
    // Arrange
    when(() => mockHttpClient.getAPI(
      apiURL: "https://ops360uat.hitachi-payments.com/ops/gateway/app/guideline/get-guidelines-details",
      header: any(named: 'header'),
    )).thenAnswer((_) async {
      return APIResponseStatusModel(status: RequestStatus.FAILURE, message: tErrorMessage, body: null);
    });

    // Act
    final result = await dataSource.getGuidelinesData(useCaseRequestModel: tUseCaseRequestModel);

    // Assert
    expect(result.status, RequestStatus<GuidelinesEntity>(
      RequestStatus.FAILURE,
      tErrorMessage,
      null,
    ).status);

  });

}