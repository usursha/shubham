import 'dart:convert';

import 'package:flutter_framework/app/core/http_helper/api_response_status_model.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/http_helper/web_http_client_manager.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/Data/Local/shared_preference.dart';
import 'package:ops360/app/feature/language/data/models/language_model.dart';
import 'package:ops360/app/feature/language/domain/entities/language.dart';

import '../../../../core/common/api_endpoints.dart';
import '../../../../core/common/api_header.dart';

abstract class LanguageDataSource {
  Future<RequestStatus<List<Language>>> getLanguages(
      {required UseCaseRequestModel useCaseRequestModel});
  Future<RequestStatus<Map<String, dynamic>>> getTranslations(
      {required UseCaseRequestModel useCaseRequestModel});
}

class LanguageDataSourceImpl extends LanguageDataSource {
  WebHttpClientManager webHttpClientManager;

  LanguageDataSourceImpl({required this.webHttpClientManager});
  @override
  Future<RequestStatus<List<Language>>> getLanguages(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();
      APIResponseStatusModel response = await webHttpClientManager.getAPI(
        apiURL: ApiEndpoints.languages,
        header: header,
      );
      print("getLanguages ${response.status}");
      if (response.status == APIResponseStatusModel.success) {
        final data = response.body;
        print("DATA   ${data}");
        final suggestedLanguages = List<Language>.from(
            data['suggestedLanguage']!.map(
                (e) => LanguageModel.fromJson(e).copyWith(isSuggested: true)));
        final allLanguages = List<Language>.from(data['all']!.map(
            (e) => LanguageModel.fromJson(e).copyWith(isSuggested: false)));

        return RequestStatus<List<Language>>(
          RequestStatus.SUCCESS,
          null,
          [
            ...suggestedLanguages,
            ...allLanguages,
          ],
        );
      } else {
        return RequestStatus<List<Language>>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      print("getLanguages $e");
      return RequestStatus<List<Language>>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<Map<String, dynamic>>> getTranslations(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();
      final languageCode =
          await SharedPrefUtils.getString('user_language') ?? 'en';
      APIResponseStatusModel response = await webHttpClientManager.getAPI(
        apiURL:
            '${ApiEndpoints.getTranslations}/${useCaseRequestModel.query!['page-name']}',
        header: header..addAll({'Accept-Language': languageCode}),
      );
      print("Language Translations ${response.status}");
      if (response.status == APIResponseStatusModel.success) {
        // print("Language Translations ${response.body}");
        final data = response.body['map'];
        print("Language Translations DEcded ${data}");

        return RequestStatus<Map<String, dynamic>>(
            RequestStatus.SUCCESS, null, data);
      } else {
        return RequestStatus<Map<String, dynamic>>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      print("Language Translations Error $e ");
      return RequestStatus<Map<String, dynamic>>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }
}

/*


 // final data = {
      //   "suggested": [  
      //     {
      //       "id": 1,
      //       "languageLevel": "English",
      //       "name": "English",
      //       "languageCode": "en"
      //     },
      //     {
      //       "id": 2,
      //       "languageLevel": "हिन्दी",
      //       "name": "Hindi",
      //       "languageCode": "hi"
      //     },
      //     {
      //       "id": 3,
      //       "languageLevel": "मराठी",
      //       "name": "Marathi",
      //       "languageCode": "mr"
      //     }
      //   ],
      //   "all": [
      //     {
      //       "id": 1,
      //       "languageLevel": "English",
      //       "name": "English",
      //       "languageCode": "en"
      //     },
      //     {
      //       "id": 2,
      //       "languageLevel": "हिन्दी",
      //       "name": "Hindi",
      //       "languageCode": "hi"
      //     },
      //     {
      //       "id": 3,
      //       "languageLevel": "मराठी",
      //       "name": "Marathi",
      //       "languageCode": "mr"
      //     },
      //     {
      //       "id": 4,
      //       "languageLevel": "Español",
      //       "name": "Spanish",
      //       "languageCode": "es"
      //     },
      //     {
      //       "id": 5,
      //       "languageLevel": "Français",
      //       "name": "French",
      //       "languageCode": "fr"
      //     },
      //     {
      //       "id": 6,
      //       "languageLevel": "Deutsch",
      //       "name": "German",
      //       "languageCode": "de"
      //     }
      //   ]
      // };
      
 */
