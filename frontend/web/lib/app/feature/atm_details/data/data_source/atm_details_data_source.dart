import 'dart:convert';
import 'dart:developer';
import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_framework/app/core/api_response/api_response.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/http_helper/api_response_status_model.dart';
import 'package:flutter_framework/app/core/http_helper/web_http_client_manager.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/core/common/api_endpoints.dart';
import 'package:ops360/app/core/common/api_header.dart';
import 'package:ops360/app/feature/atm_details/data/models/adg_image_details_model.dart';
import 'package:ops360/app/feature/atm_details/data/models/adg_image_list_model.dart';
import 'package:ops360/app/feature/atm_details/data/models/adg_image_remark_model.dart';
import 'package:ops360/app/feature/atm_details/data/models/atm_details_filter_model.dart';
import 'package:ops360/app/feature/atm_details/data/models/atm_details_model.dart';
import 'package:ops360/app/feature/atm_details/data/models/photo_video_response_model.dart';
import 'package:ops360/app/feature/atm_details/data/models/status_and_down_time_model.dart';
import 'package:ops360/app/feature/atm_details/data/models/ticket_filter_model.dart';
import 'package:ops360/app/feature/atm_details/domain/entities/ad_filter_data_entity.dart';
import 'package:ops360/app/feature/atm_details/domain/entities/photo_video_entity.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/mtd_uptime_model.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/ticket_raised_model.dart';

import '../../../../../Data/Remote/Network/retrofit/api_calls.dart';
import '../../domain/entities/ticket_filter.dart';
import '../../domain/entities/ticket_response.dart';
import '../models/ticket_response_model.dart';

abstract class AtmDetailsDataSource {
  Future<RequestStatus<PhotoVideoEntity>> getPhotoVideo({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<RequestStatus<CmWiseBankList>> getMTDUptimeChart({required UseCaseRequestModel useCaseRequestModel});
  Future<RequestStatus<List<TicketRaisedModel>>> getTicketRaisedChart(
      {required UseCaseRequestModel useCaseRequestModel});
  Future<RequestStatus<StatusAndDownTimeModel>> getStatusAndDownTime(
      {required UseCaseRequestModel useCaseRequestModel});
  Future<RequestStatus<AtmDetailsModel>> getAtmDetails({required UseCaseRequestModel useCaseRequestModel});
  Future<RequestStatus<AtmDetailsFilterModel>> getGalleryFilterData({required UseCaseRequestModel useCaseRequestModel});
  Future<RequestStatus<List<ADGImageListModel>>> getGalleryImageList(
      {required UseCaseRequestModel useCaseRequestModel});
  Future<RequestStatus<ADGImageDetailsModel>> getGalleryImageDetails(
      {required UseCaseRequestModel useCaseRequestModel});
  Future<RequestStatus<List<ADGImageRemarkModel>>> getGalleryImageDetailsRemarkDates(
      {required UseCaseRequestModel useCaseRequestModel});
  Future<RequestStatus<TicketSummaryFilter>> getTicketFilters({required UseCaseRequestModel useCaseRequestModel});

  Future<RequestStatus<TicketResponse>> getTicketResponse({required UseCaseRequestModel useCaseRequestModel});

  Future<RequestStatus<List<TicketItem>>> getTicketSearchList({required UseCaseRequestModel useCaseRequestModel});
}

class AtmDetailsDataSourceImpl extends AtmDetailsDataSource {
  WebHttpClientManager webHttpClientManager;

  AtmDetailsDataSourceImpl({required this.webHttpClientManager});

  @override
  Future<RequestStatus<PhotoVideoEntity>> getPhotoVideo({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    try {
      var header = await ApiHeader.getHeader();
      APIResponseStatusModel response = await webHttpClientManager.postAPI(
        apiURL: ApiEndpoints.photoVideoURL,
        header: header,
        body: useCaseRequestModel.body,
      );
      print("getPhotoVideo ${response.status}");
      if (response.status == APIResponseStatusModel.success) {
        // print("response.body! ${response.body!}");
        var res = photoVideoResponseModelFromJson(jsonEncode(response.body));
        PhotoVideoEntity data = PhotoVideoEntity(photoVideoList: res);
        return RequestStatus<PhotoVideoEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<PhotoVideoEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      return RequestStatus<PhotoVideoEntity>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<CmWiseBankList>> getMTDUptimeChart({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    try {
      var header = await ApiHeader.getHeader();

      var apiURL = "${ApiEndpoints.atmDetailsMtdUptime}/${useCaseRequestModel.body}";
      print("header--- $header");
      print("api--- $apiURL");

      APIResponseStatusModel apiResponse = await webHttpClientManager.getAPI(
        apiURL: apiURL,
        header: header,
      );

      print("ATMDetailsGetMTDUptimeChart response --- $apiResponse");

      return await ApiResponseWrapper<CmWiseBankList>(
        response: apiResponse,
        methodName: "ATMDetailsGetMTDUptimeChart",
        decode: (res) => CmWiseBankList.fromJson(res),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('ATMDetailsGetMTDUptimeChart Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<CmWiseBankList>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<List<TicketRaisedModel>>> getTicketRaisedChart({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    try {
      var header = await ApiHeader.getHeader();

      var apiURL = ApiEndpoints.atmDetailsTicketRaised;
      print("header--- $header");
      print("api--- $apiURL");

      APIResponseStatusModel apiResponse = await webHttpClientManager.postAPI(
        apiURL: apiURL,
        header: header,
        body: json.encode(useCaseRequestModel.body),
      );

      print("AtmDetailsGetTicketRaisedChart response --- $apiResponse");

      return await ApiResponseWrapper<List<TicketRaisedModel>>(
        response: apiResponse,
        methodName: "IndexOfAtmGetTicketRaisedChart",
        decode: (res) => TicketRaisedModel.fromList(res['data']),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('IndexOfAtmGetMTDUptimeChart Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<List<TicketRaisedModel>>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<StatusAndDownTimeModel>> getStatusAndDownTime({required useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      var apiURL = "${ApiEndpoints.statusAndDownTimeUrl}/${useCaseRequestModel.body}";
      print("header--- $header");
      print("api--- $apiURL");

      APIResponseStatusModel apiResponse = await webHttpClientManager.getAPI(
        apiURL: apiURL,
        header: header,
      );

      print("getStatusAndDownTime response --- $apiResponse");

      return await ApiResponseWrapper<StatusAndDownTimeModel>(
        response: apiResponse,
        methodName: "getStatusAndDownTime",
        decode: (res) => StatusAndDownTimeModel.fromJson(res),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getStatusAndDownTime Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<StatusAndDownTimeModel>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<AtmDetailsModel>> getAtmDetails({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      var apiURL = "${ApiEndpoints.atmDetailsUrl}/${useCaseRequestModel.body}";
      print("header--- $header");
      print("api--- $apiURL");

      APIResponseStatusModel apiResponse = await webHttpClientManager.getAPI(
        apiURL: apiURL,
        header: header,
      );

      print("getAtmDetails response --- $apiResponse");

      return await ApiResponseWrapper<AtmDetailsModel>(
        response: apiResponse,
        methodName: "getAtmDetails",
        decode: (res) => AtmDetailsModel.fromJson(res),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getAtmDetails Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<AtmDetailsModel>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<AtmDetailsFilterModel>> getGalleryFilterData(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      var apiURL = ApiEndpoints.atmDetailsGalleryFilterDataUrl;
      print("header--- $header");
      print("api--- $apiURL");

      APIResponseStatusModel apiResponse =
          await webHttpClientManager.postAPI(apiURL: apiURL, header: header, body: useCaseRequestModel.body);

      print("getAtmDetailsFilterData response --- $apiResponse");

      return await ApiResponseWrapper<AtmDetailsFilterModel>(
        response: apiResponse,
        methodName: "getAtmDetailsFilterData",
        decode: (res) => AtmDetailsFilterModel.fromJson(res),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getAtmDetailsFilterData Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<AtmDetailsFilterModel>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<ADGImageDetailsModel>> getGalleryImageDetails(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      var apiURL = ApiEndpoints.atmDetailsGalleryImageDetailsUrl;
      print("header--- $header");
      print("api--- $apiURL");

      APIResponseStatusModel apiResponse =
          await webHttpClientManager.postAPI(apiURL: apiURL, header: header, body: useCaseRequestModel.body);

      print("getAtmDetailsGalleryImageDetails response --- $apiResponse");

      return await ApiResponseWrapper<ADGImageDetailsModel>(
        response: apiResponse,
        methodName: "getAtmDetailsGalleryImageDetails",
        decode: (res) => ADGImageDetailsModel.fromJson(res[0]),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getAtmDetailsGalleryImageDetails Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<ADGImageDetailsModel>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<List<ADGImageRemarkModel>>> getGalleryImageDetailsRemarkDates(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      var apiURL = ApiEndpoints.atmDetailsGalleryImageDetailsRemarkDatesUrl;
      print("header--- $header");
      print("api--- $apiURL");

      APIResponseStatusModel apiResponse =
          await webHttpClientManager.postAPI(apiURL: apiURL, header: header, body: useCaseRequestModel.body);

      print("getAtmDetailsGalleryImageDetailsRemarkDates response --- $apiResponse");

      return await ApiResponseWrapper<List<ADGImageRemarkModel>>(
        response: apiResponse,
        methodName: "getAtmDetailsGalleryImageDetailsRemarkDates",
        decode: (res) => ADGImageRemarkModel.fromList(res),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getAtmDetailsGalleryImageDetailsRemarkDates Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<List<ADGImageRemarkModel>>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<List<ADGImageListModel>>> getGalleryImageList(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      var apiURL = ApiEndpoints.atmDetailsGalleryListUrl;
      print("header--- $header");
      print("api--- $apiURL");

      APIResponseStatusModel apiResponse =
          await webHttpClientManager.postAPI(apiURL: apiURL, header: header, body: useCaseRequestModel.body);

      print("getAtmDetailsGalleryImageList response --- $apiResponse");

      return await ApiResponseWrapper<List<ADGImageListModel>>(
        response: apiResponse,
        methodName: "getAtmDetailsGalleryImageList",
        decode: (res) => ADGImageListModel.fromList(res),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getAtmDetailsGalleryImageList Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<List<ADGImageListModel>>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<TicketSummaryFilter>> getTicketFilters(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      var apiURL = '${ApiEndpoints.atmTicketsFilters}/${useCaseRequestModel.body['atmId']}';
      print("header--- $header");
      print("api--- $apiURL");

      APIResponseStatusModel apiResponse = await webHttpClientManager.getAPI(
        apiURL: apiURL,
        header: header,
      );

      print("ATMDetailsGetFilterData response --- $apiResponse");

      return await ApiResponseWrapper<TicketSummaryFilter>(
        response: apiResponse,
        methodName: "ATMDetailsGetFilterData",
        decode: (res) => TicketSummaryFilterModel.fromJson(res),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('ATMDetailsGetFilterData Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<TicketSummaryFilter>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<TicketResponse>> getTicketResponse({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      var apiURL = ApiEndpoints.atmTickets;
      print("header--- $header");
      print("api--- $apiURL");

      APIResponseStatusModel apiResponse = await webHttpClientManager.postAPI(
        apiURL: apiURL,
        header: header,
        body: json.encode(useCaseRequestModel.body),
      );

      print("ATMDetailsTicketData response --- $apiResponse");

      return await ApiResponseWrapper<TicketResponse>(
        response: apiResponse,
        methodName: "ATMDetailsTicketData",
        decode: (res) => TicketResponseModel.fromJson(res),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('ATMDetailsTicketData Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<TicketResponse>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<List<TicketItem>>> getTicketSearchList(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      var apiURL = ApiEndpoints.searchList;
      print("header--- $header");
      print("api--- $apiURL");

      APIResponseStatusModel apiResponse = await webHttpClientManager.postAPI(
        apiURL: apiURL,
        header: header,
        body: json.encode(useCaseRequestModel.body),
      );

      print("TicketItem response --- $apiResponse");

      return await ApiResponseWrapper<List<TicketItem>>(
        response: apiResponse,
        methodName: "TicketItem",
        decode: (res) {
          return List.from(res.map((e) => TicketItemModel.fromJson(e)).toList());
        },
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('TicketItem Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<List<TicketItem>>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }
}
