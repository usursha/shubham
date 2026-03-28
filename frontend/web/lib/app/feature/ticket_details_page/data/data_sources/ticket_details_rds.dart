import 'dart:convert';
import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter_framework/app/core/http_helper/api_response_status_model.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/http_helper/web_http_client_manager.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/Data/Remote/Network/retrofit/api_calls.dart';
import 'package:ops360/app/core/common/api_endpoints.dart';
import 'package:ops360/app/core/common/api_header.dart';
import 'package:ops360/app/feature/ticket_details_page/data/models/atm_location_response_model.dart';
import 'package:ops360/app/feature/ticket_details_page/data/models/broad_category_response_model.dart';
import 'package:ops360/app/feature/ticket_details_page/data/models/comment_eta_by_cm_response_model.dart';
import 'package:ops360/app/feature/ticket_details_page/data/models/customer_remark_response_model.dart';
import 'package:ops360/app/feature/ticket_details_page/data/models/mtd_uptime_response_model.dart';
import 'package:ops360/app/feature/ticket_details_page/data/models/sub_call_type_response_model.dart';
import 'package:ops360/app/feature/ticket_details_page/data/models/ticket_details_allocation_response_model.dart';
import 'package:ops360/app/feature/ticket_details_page/data/models/ticket_details_down_time_response_model.dart';
import 'package:ops360/app/feature/ticket_details_page/data/models/ticket_details_gallery_response_model.dart';
import 'package:ops360/app/feature/ticket_details_page/data/models/ticket_details_response_model.dart';
import 'package:ops360/app/feature/ticket_details_page/data/models/ticket_reamrk_history_response_model.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/entities/atm_location_details_entity.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/entities/broad_category_entity.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/entities/customer_remark_entity.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/entities/mtd_uptime_entity.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/entities/sub_call_type_entity.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/entities/ticket_details_allocation_entity.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/entities/ticket_details_downtime_entity.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/entities/ticket_details_entity.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/entities/ticket_details_gallery_entity.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/entities/ticket_remark_history_entity.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/entities/update_eta_by_cm_entity.dart';

abstract class TicketDetailsDataSource {
  Future<RequestStatus<TicketRemarkHistoryEntity>> getRemarkHistoryData({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<RequestStatus<TicketDetailsEntity>> getTicketDetailsData({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<RequestStatus<MtdUptimeEntity>> getMtdUptimeData({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<RequestStatus<TicketDetailsGalleryEntity>> getGalleryData({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<RequestStatus<TicketDetailsAllocationEntity>> getAllocationData({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<RequestStatus<TicketDetailsDowntimeEntity>> getDowntimeData({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<RequestStatus<AtmLocationDetailsEntity>> getAtmLocationDetailsData({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<RequestStatus<BroadCategoryEntity>> getBroadCategoryData({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<RequestStatus<SubCallTypeEntity>> getSubCallTypeData({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<RequestStatus<CustomerRemarkEntity>> getCustomerRemarksData({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<RequestStatus<CommentETAByCmEntity>> commentETAByCMData({
    required UseCaseRequestModel useCaseRequestModel,
  });
}

class TicketDetailsDataSourceImpl extends TicketDetailsDataSource {
  WebHttpClientManager webHttpClientManager;

  TicketDetailsDataSourceImpl({required this.webHttpClientManager});

  @override
  Future<RequestStatus<TicketRemarkHistoryEntity>> getRemarkHistoryData(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      APIResponseStatusModel response = await webHttpClientManager.postAPI(
          apiURL: ApiEndpoints.ticketRemarkHistoryUrl,
          header: header,
          body: useCaseRequestModel.body);

      if (response.status == APIResponseStatusModel.success) {
        var res =
            ticketRemarkHistoryResponseModelFromJson(jsonEncode(response.body));
        TicketRemarkHistoryEntity data =
            TicketRemarkHistoryEntity(ticketRemarkHistoryResponseModel: res);
        return RequestStatus<TicketRemarkHistoryEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<TicketRemarkHistoryEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getListing Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<TicketRemarkHistoryEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<TicketDetailsEntity>> getTicketDetailsData(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      APIResponseStatusModel response = await webHttpClientManager.postAPI(
          apiURL: ApiEndpoints.ticketDetailsUrl,
          header: header,
          body: useCaseRequestModel.body);

      if (response.status == APIResponseStatusModel.success) {
        var res = ticketDetailsResponseModelFromJson(jsonEncode(response.body));
        TicketDetailsEntity data =
            TicketDetailsEntity(ticketDetailsResponseModel: res);
        return RequestStatus<TicketDetailsEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<TicketDetailsEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getListing Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<TicketDetailsEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<MtdUptimeEntity>> getMtdUptimeData(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      APIResponseStatusModel response = await webHttpClientManager.getAPI(
          apiURL:
              "${ApiEndpoints.ticketDetailsMtdUptimeUrl}/${useCaseRequestModel.body}",
          header: header);

      if (response.status == APIResponseStatusModel.success) {
        var res = mtdUptimeResponseModelFromJson(jsonEncode(response.body));
        MtdUptimeEntity data = MtdUptimeEntity(mtdUptimeResponseModel: res);
        return RequestStatus<MtdUptimeEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<MtdUptimeEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getListing Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<MtdUptimeEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<TicketDetailsGalleryEntity>> getGalleryData(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();
      print("Gallery DS: ${useCaseRequestModel.body}");
      APIResponseStatusModel response = await webHttpClientManager.postAPI(
          apiURL: ApiEndpoints.ticketDetailsGalleryUrl,
          header: header,
          body: useCaseRequestModel.body);

      if (response.status == APIResponseStatusModel.success) {
        if (response.body == null) {
          return RequestStatus<TicketDetailsGalleryEntity>(
            RequestStatus.FAILURE,
            "No Data Found",
            null,
          );
        } else {
          var res = ticketDetailsGalleryResponseModelFromJson(
              jsonEncode(response.body));
          TicketDetailsGalleryEntity data = TicketDetailsGalleryEntity(
              ticketDetailsGalleryResponseModel: res);
          return RequestStatus<TicketDetailsGalleryEntity>(
            RequestStatus.SUCCESS,
            null,
            data,
          );
        }
      } else {
        return RequestStatus<TicketDetailsGalleryEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getListing Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<TicketDetailsGalleryEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<TicketDetailsAllocationEntity>> getAllocationData(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      APIResponseStatusModel response = await webHttpClientManager.postAPI(
          apiURL: ApiEndpoints.ticketDetailsAllocationUrl,
          header: header,
          body: useCaseRequestModel.body);

      if (response.status == APIResponseStatusModel.success) {
        var res = ticketDetailsAllocationResponseModelFromJson(
            jsonEncode(response.body));
        TicketDetailsAllocationEntity data = TicketDetailsAllocationEntity(
            ticketAllocation: res.ticketAllocation);
        return RequestStatus<TicketDetailsAllocationEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<TicketDetailsAllocationEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getListing Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<TicketDetailsAllocationEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<TicketDetailsDowntimeEntity>> getDowntimeData(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      APIResponseStatusModel response = await webHttpClientManager.postAPI(
          apiURL: ApiEndpoints.ticketDetailsDowntimeUrl,
          header: header,
          body: useCaseRequestModel.body);

      if (response.status == APIResponseStatusModel.success) {
        if (response.body == null) {
          return RequestStatus<TicketDetailsDowntimeEntity>(
            RequestStatus.FAILURE,
            "No Data Found",
            null,
          );
        } else {
          var res = ticketDetailsDownTimeResponseModelFromJson(
              jsonEncode(response.body));
          TicketDetailsDowntimeEntity data = TicketDetailsDowntimeEntity(
              ticketDetailsDownTimeResponseModel: res);
          return RequestStatus<TicketDetailsDowntimeEntity>(
            RequestStatus.SUCCESS,
            null,
            data,
          );
        }
      } else {
        return RequestStatus<TicketDetailsDowntimeEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getListing Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<TicketDetailsDowntimeEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<AtmLocationDetailsEntity>> getAtmLocationDetailsData(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      APIResponseStatusModel response = await webHttpClientManager.postAPI(
          apiURL: ApiEndpoints.ticketDetailsAtmLocationDetailsUrl,
          header: header,
          body: useCaseRequestModel.body);

      if (response.status == APIResponseStatusModel.success) {
        if (response.body == null) {
          return RequestStatus<AtmLocationDetailsEntity>(
            RequestStatus.FAILURE,
            "No Data Found",
            null,
          );
        } else {
          var res = atmLocationResponseModelFromJson(jsonEncode(response.body));
          AtmLocationDetailsEntity data =
              AtmLocationDetailsEntity(atmLocationResponseModel: res);
          return RequestStatus<AtmLocationDetailsEntity>(
            RequestStatus.SUCCESS,
            null,
            data,
          );
        }
      } else {
        return RequestStatus<AtmLocationDetailsEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getListing Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<AtmLocationDetailsEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<BroadCategoryEntity>> getBroadCategoryData(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      APIResponseStatusModel response = await webHttpClientManager.postAPI(
          apiURL: ApiEndpoints.broadCategoryUrl,
          header: header,
          body: useCaseRequestModel.body);

      if (response.status == APIResponseStatusModel.success) {
        if (response.body == null) {
          return RequestStatus<BroadCategoryEntity>(
            RequestStatus.FAILURE,
            "No Data Found",
            null,
          );
        } else {
          var res =
              broadCategoryResponseModelFromJson(jsonEncode(response.body));
          BroadCategoryEntity data = BroadCategoryEntity(
              selectedCategory: res.selectedCategory,
              broadCategoryDtos: res.broadCategoryDtos);
          return RequestStatus<BroadCategoryEntity>(
            RequestStatus.SUCCESS,
            null,
            data,
          );
        }
      } else {
        return RequestStatus<BroadCategoryEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getListing Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<BroadCategoryEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<SubCallTypeEntity>> getSubCallTypeData(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      APIResponseStatusModel response = await webHttpClientManager.postAPI(
          apiURL: ApiEndpoints.subCallTypeUrl,
          header: header,
          body: useCaseRequestModel.body);

      if (response.status == APIResponseStatusModel.success) {
        if (response.body == null) {
          return RequestStatus<SubCallTypeEntity>(
            RequestStatus.FAILURE,
            "No Data Found",
            null,
          );
        } else {
          var res = subCallTypeResponseModelFromJson(jsonEncode(response.body));
          SubCallTypeEntity data = SubCallTypeEntity(subCallTypeList: res);
          return RequestStatus<SubCallTypeEntity>(
            RequestStatus.SUCCESS,
            null,
            data,
          );
        }
      } else {
        return RequestStatus<SubCallTypeEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getListing Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<SubCallTypeEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<CustomerRemarkEntity>> getCustomerRemarksData(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      APIResponseStatusModel response = await webHttpClientManager.postAPI(
          apiURL: ApiEndpoints.customerRemarkUrl,
          header: header,
          body: useCaseRequestModel.body);

      if (response.status == APIResponseStatusModel.success) {
        if (response.body == null) {
          return RequestStatus<CustomerRemarkEntity>(
            RequestStatus.FAILURE,
            "No Data Found",
            null,
          );
        } else {
          var res =
              customerRemarkResponseModelFromJson(jsonEncode(response.body));
          CustomerRemarkEntity data = CustomerRemarkEntity(remarkLis: res);
          return RequestStatus<CustomerRemarkEntity>(
            RequestStatus.SUCCESS,
            null,
            data,
          );
        }
      } else {
        return RequestStatus<CustomerRemarkEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getListing Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<CustomerRemarkEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<CommentETAByCmEntity>> commentETAByCMData(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      APIResponseStatusModel response = await webHttpClientManager.postAPI(
          apiURL: ApiEndpoints.commentETAByCmUrl,
          header: header,
          body: useCaseRequestModel.body);

      if (response.status == APIResponseStatusModel.success) {
        if (response.body == null) {
          return RequestStatus<CommentETAByCmEntity>(
            RequestStatus.FAILURE,
            "No Data Found",
            null,
          );
        } else {
          var res =
              commentEtaByCmResponseModelFromJson(jsonEncode(response.body));
          CommentETAByCmEntity data =
              CommentETAByCmEntity(commentEtaByCmResponseModel: res);
          return RequestStatus<CommentETAByCmEntity>(
            RequestStatus.SUCCESS,
            null,
            data,
          );
        }
      } else {
        return RequestStatus<CommentETAByCmEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getListing Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<CommentETAByCmEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }
}
