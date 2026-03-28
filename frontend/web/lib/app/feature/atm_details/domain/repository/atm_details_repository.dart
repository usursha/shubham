import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/atm_details/data/models/adg_image_details_model.dart';
import 'package:ops360/app/feature/atm_details/data/models/adg_image_list_model.dart';
import 'package:ops360/app/feature/atm_details/data/models/adg_image_remark_model.dart';
import 'package:ops360/app/feature/atm_details/data/models/atm_details_filter_model.dart';
import 'package:ops360/app/feature/atm_details/data/models/atm_details_model.dart';
import 'package:ops360/app/feature/atm_details/data/models/status_and_down_time_model.dart';
import 'package:ops360/app/feature/atm_details/domain/entities/photo_video_entity.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/mtd_uptime_model.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/ticket_raised_model.dart';

import '../entities/ticket_filter.dart';
import '../entities/ticket_response.dart';

abstract class AtmDetailsRepository {
  Future<Either<Failure, PhotoVideoEntity>> photoVideoDataLoad({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, CmWiseBankList>> getMTDUptimeChart({required UseCaseRequestModel useCaseRequestModel});
  Future<Either<Failure, List<TicketRaisedModel>>> getTicketRaisedChart(
      {required UseCaseRequestModel useCaseRequestModel});
  Future<Either<Failure, StatusAndDownTimeModel>> getStatusAndDownTime(
      {required UseCaseRequestModel useCaseRequestModel});

  Future<Either<Failure, TicketSummaryFilter>> getTicketFilters({required UseCaseRequestModel useCaseRequestModel});

  Future<Either<Failure, TicketResponse>> getTicketResponse({required UseCaseRequestModel useCaseRequestModel});

  Future<Either<Failure, List<TicketItem>>> getTicketSearchList({required UseCaseRequestModel useCaseRequestModel});
  Future<Either<Failure, AtmDetailsModel>> getAtmDetails({required UseCaseRequestModel useCaseRequestModel});
  Future<Either<Failure, AtmDetailsFilterModel>> getGalleryFilterData(
      {required UseCaseRequestModel useCaseRequestModel});

  Future<Either<Failure, List<ADGImageListModel>>> getGalleryImageList(
      {required UseCaseRequestModel useCaseRequestModel});
  Future<Either<Failure, ADGImageDetailsModel>> getGalleryImageDetails(
      {required UseCaseRequestModel useCaseRequestModel});
  Future<Either<Failure, List<ADGImageRemarkModel>>> getGalleryImageDetailsRemarkDates(
      {required UseCaseRequestModel useCaseRequestModel});
}
