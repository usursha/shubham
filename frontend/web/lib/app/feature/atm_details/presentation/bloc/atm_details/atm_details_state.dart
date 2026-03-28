import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_framework/app/core/bloc_helpers/state_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:ops360/app/feature/atm_details/data/models/adg_filter_vars.dart';
import 'package:ops360/app/feature/atm_details/data/models/adg_image_details_model.dart';
import 'package:ops360/app/feature/atm_details/data/models/adg_image_list_model.dart';
import 'package:ops360/app/feature/atm_details/data/models/adg_image_remark_model.dart';
import 'package:ops360/app/feature/atm_details/data/models/adt_filter_vars.dart';
import 'package:ops360/app/feature/atm_details/data/models/atm_details_filter_model.dart';
import 'package:ops360/app/feature/atm_details/data/models/atm_details_model.dart';
import 'package:ops360/app/feature/atm_details/data/models/photo_video_response_model.dart';
import 'package:ops360/app/feature/atm_details/domain/entities/photo_video_entity.dart';
import 'package:ops360/app/feature/atm_details/domain/entities/ticket_filter.dart';
import 'package:ops360/app/feature/atm_details/domain/entities/ticket_response.dart';
import 'package:ops360/app/feature/atm_details/presentation/widgets/ticket_details_list_item.dart';
import 'package:ops360/app/feature/ce_mapping/domain/entities/atm_list_entity.dart';
import 'package:ops360/app/feature/ce_mapping/domain/entities/ce_list_entity.dart';
import 'package:ops360/app/feature/ce_mapping/domain/entities/submit_ce_mapping_entity.dart';
// import 'package:ops360/app/feature/ticket_details_tab/data/models/n_ticket_history_response_model.dart';

class AtmDetailsState extends StateWrapper {
  final BlocStatus photoVideoStatus;
  final BlocStatus atmDetailsStatus;
  final BlocStatus searchStatus;
  final BlocStatus galleryFilterStatus;
  final BlocStatus galleryRemarkDatesStatus;
  final BlocStatus galleryImageListStatus;
  final BlocStatus galleryImageDetailsStatus;
  final TextEditingController? searchController;
  final String atmId;
  final String username;
  final String errorMsg;
  final PhotoVideoEntity? photoVideoEntity;
  final PhotoVideoEntity? filterPhotoVideoEntity;
  final PhotoVideoResponseModel? photoVideoResponseModel;
  final int? selectedPhotoIndex;
  final bool enableSort;
  final bool isNewest;
  final int tabIndex;
  final String? selectedDetails;
  final TicketView ticketView;
  final AtmDetailsModel? atmDetails;
  final ADTFilterVars filterVars;
  final ADGFilterVars adgFilterVars;
  final AtmDetailsFilterModel? galleryFilterModel;
  final List<ADGImageRemarkModel> imageRemarkModelList;
  final ADGImageDetailsModel? imageDetailsModel;
  final List<ADGImageListModel> imageModelList;
  final List<ADGImageListModel> searchImageModelList;
  final String selectedRemarkDate;
  final BlocStatus filterStatus;
  final TicketSummaryFilter? ticketSummaryFilter;
  final BlocStatus ticketsStatus;
  final List<TicketItem> atmTickets;
  final bool hasMoreTickets;
  final int totalTicketCount;
  final List<TicketItem> atmTicketSearchList;
  final String adgSearch;

  const AtmDetailsState(
      {super.status,
      required this.filterVars,
      required this.adgFilterVars,
      this.photoVideoStatus = BlocStatus.initial,
      this.atmDetailsStatus = BlocStatus.initial,
      this.searchStatus = BlocStatus.initial,
      this.galleryFilterStatus = BlocStatus.initial,
      this.galleryRemarkDatesStatus = BlocStatus.initial,
      this.galleryImageDetailsStatus = BlocStatus.initial,
      this.galleryImageListStatus = BlocStatus.initial,
      this.errorMsg = '',
      this.atmId = '',
      this.username = '',
      this.photoVideoEntity,
      this.filterPhotoVideoEntity,
      this.selectedPhotoIndex,
      this.photoVideoResponseModel,
      this.searchController,
      this.enableSort = false,
      this.isNewest = true,
      this.tabIndex = 0,
      this.selectedDetails,
      this.ticketView = TicketView.list,
      this.atmDetails,
      this.galleryFilterModel,
      this.imageRemarkModelList = const [],
      this.imageDetailsModel,
      this.imageModelList = const [],
      this.searchImageModelList = const [],
      this.selectedRemarkDate = '',
      this.ticketsStatus = BlocStatus.initial,
      this.filterStatus = BlocStatus.success,
      this.ticketSummaryFilter,
      this.atmTickets = const [],
      this.hasMoreTickets = true,
      this.totalTicketCount = 0,
      this.atmTicketSearchList = const [],
      this.adgSearch = ''});

  @override
  List<Object?> get props => [
        adgFilterVars,
        photoVideoStatus,
        status,
        atmDetailsStatus,
        searchStatus,
        galleryFilterStatus,
        galleryRemarkDatesStatus,
        galleryImageListStatus,
        galleryImageDetailsStatus,
        errorMsg,
        atmId,
        username,
        photoVideoEntity,
        filterPhotoVideoEntity,
        photoVideoResponseModel,
        searchController,
        enableSort,
        isNewest,
        tabIndex,
        selectedDetails,
        ticketView,
        atmDetails,
        galleryFilterModel,
        imageModelList,
        searchImageModelList,
        imageDetailsModel,
        imageRemarkModelList,
        selectedRemarkDate,
        ticketsStatus,
        filterVars,
        filterStatus,
        ticketSummaryFilter,
        atmTickets,
        hasMoreTickets,
        totalTicketCount,
        adgSearch,
      ];

  AtmDetailsState copyWith(
      {ADTFilterVars? filterVars,
      ADGFilterVars? adgFilterVars,
      BlocStatus? status,
      BlocStatus? photoVideoStatus,
      BlocStatus? atmDetailsStatus,
      BlocStatus? searchStatus,
      BlocStatus? galleryFilterStatus,
      BlocStatus? galleryRemarkDatesStatus,
      BlocStatus? galleryImageListStatus,
      BlocStatus? galleryImageDetailsStatus,
      String? errorMsg,
      String? atmId,
      String? username,
      PhotoVideoEntity? photoVideoEntity,
      PhotoVideoEntity? filterPhotoVideoEntity,
      PhotoVideoResponseModel? photoVideoResponseModel,
      int? selectedPhotoIndex,
      TextEditingController? searchController,
      bool? enableSort,
      bool? isNewest,
      int? tabIndex,
      String? selectedDetails,
      TicketView? ticketView,
      AtmDetailsModel? atmDetails,
      AtmDetailsFilterModel? galleryFilterModel,
      List<ADGImageRemarkModel>? imageRemarkModelList,
      ADGImageDetailsModel? imageDetailsModel,
      List<ADGImageListModel>? imageModelList,
      List<ADGImageListModel>? searchImageModelList,
      String? selectedRemarkDate,
      BlocStatus? filterStatus,
      BlocStatus? ticketsStatus,
      TicketSummaryFilter? ticketSummaryFilter,
      List<TicketItem>? atmTickets,
      List<TicketItem>? atmTicketSearchList,

      /// adg = Atm Details Gallery
      String? adgSearch,
      bool? hasMoreTickets,
      int? totalTicketCount}) {
    return AtmDetailsState(
      status: status ?? this.status,
      filterVars: filterVars ?? this.filterVars,
      adgFilterVars: adgFilterVars ?? this.adgFilterVars,
      photoVideoStatus: photoVideoStatus ?? this.photoVideoStatus,
      atmDetailsStatus: atmDetailsStatus ?? this.atmDetailsStatus,
      searchStatus: searchStatus ?? this.searchStatus,
      galleryFilterStatus: galleryFilterStatus ?? this.galleryFilterStatus,
      galleryRemarkDatesStatus: galleryRemarkDatesStatus ?? this.galleryRemarkDatesStatus,
      galleryImageListStatus: galleryImageListStatus ?? this.galleryImageListStatus,
      galleryImageDetailsStatus: galleryImageDetailsStatus ?? this.galleryImageDetailsStatus,
      errorMsg: errorMsg ?? this.errorMsg,
      atmId: atmId ?? this.atmId,
      username: username ?? this.username,
      photoVideoEntity: photoVideoEntity ?? this.photoVideoEntity,
      filterPhotoVideoEntity: filterPhotoVideoEntity ?? this.filterPhotoVideoEntity,
      selectedPhotoIndex: selectedPhotoIndex ?? this.selectedPhotoIndex,
      photoVideoResponseModel: photoVideoResponseModel ?? this.photoVideoResponseModel,
      searchController: searchController ?? this.searchController,
      enableSort: enableSort ?? this.enableSort,
      isNewest: isNewest ?? this.isNewest,
      tabIndex: tabIndex ?? this.tabIndex,
      selectedDetails: selectedDetails ?? this.selectedDetails,
      ticketView: ticketView ?? this.ticketView,
      atmDetails: atmDetails ?? this.atmDetails,
      galleryFilterModel: galleryFilterModel ?? this.galleryFilterModel,
      imageRemarkModelList: imageRemarkModelList ?? this.imageRemarkModelList,
      imageDetailsModel: imageDetailsModel ?? this.imageDetailsModel,
      imageModelList: imageModelList ?? this.imageModelList,
      searchImageModelList: searchImageModelList ?? this.searchImageModelList,
      selectedRemarkDate: selectedRemarkDate ?? this.selectedRemarkDate,
      filterStatus: filterStatus ?? this.filterStatus,
      ticketSummaryFilter: ticketSummaryFilter ?? this.ticketSummaryFilter,
      ticketsStatus: ticketsStatus ?? this.ticketsStatus,
      atmTickets: atmTickets ?? this.atmTickets,
      hasMoreTickets: hasMoreTickets ?? this.hasMoreTickets,
      totalTicketCount: totalTicketCount ?? this.totalTicketCount,
      atmTicketSearchList: atmTicketSearchList ?? this.atmTicketSearchList,
      adgSearch: adgSearch ?? this.adgSearch,
    );
  }
}
