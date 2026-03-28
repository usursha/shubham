import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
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

abstract class TicketDetailsRepo {
  Future<Either<Failure, TicketRemarkHistoryEntity>> getRemarkHistoryData({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<Either<Failure, TicketDetailsEntity>> getTicketDetailsData({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<Either<Failure, MtdUptimeEntity>> getMtdUptimeData({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<Either<Failure, TicketDetailsGalleryEntity>> getGalleryData({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, TicketDetailsAllocationEntity>> getAllocationData({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, TicketDetailsDowntimeEntity>> getDowntimeData({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, AtmLocationDetailsEntity>> getAtmLocationDetailsData({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, BroadCategoryEntity>> getBroadCategoryData({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, SubCallTypeEntity>> getSubCallTypeData({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, CustomerRemarkEntity>> getCustomerRemarksData({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, CommentETAByCmEntity>> commentETAByCMData({
    required UseCaseRequestModel useCaseRequestModel,
  });
}
