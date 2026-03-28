import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:intl/intl.dart';
import 'package:ops360/app/feature/atm_details/data/models/adg_filter_vars.dart';
import 'package:ops360/app/feature/atm_details/data/models/adg_image_list_model.dart';
import 'package:ops360/app/feature/atm_details/data/models/adt_filter_vars.dart';
import 'package:ops360/app/feature/atm_details/data/models/photo_video_request_model.dart';
import 'package:ops360/app/feature/atm_details/data/models/photo_video_response_model.dart';
import 'package:ops360/app/feature/atm_details/domain/entities/ad_filter_data_entity.dart';
import 'package:ops360/app/feature/atm_details/domain/entities/adg_image_details_entity.dart';
import 'package:ops360/app/feature/atm_details/domain/entities/adg_image_remark_entity.dart';
import 'package:ops360/app/feature/atm_details/domain/entities/photo_video_entity.dart';
import 'package:ops360/app/feature/atm_details/domain/entities/ticket_response.dart';
import 'package:ops360/app/feature/atm_details/domain/use_cases/get_ad_gallery_filter_data.dart';
import 'package:ops360/app/feature/atm_details/domain/use_cases/get_ad_gallery_image_details_remark_dates_uc.dart';
import 'package:ops360/app/feature/atm_details/domain/use_cases/get_ad_gallery_image_details_uc.dart';
import 'package:ops360/app/feature/atm_details/domain/use_cases/get_ad_gallery_image_list.dart';
import 'package:ops360/app/feature/atm_details/domain/use_cases/get_atm_details_uc.dart';
import 'package:ops360/app/feature/atm_details/domain/use_cases/get_ticket_filters_usecase.dart';
import 'package:ops360/app/feature/atm_details/domain/use_cases/get_ticket_response.dart';
import 'package:ops360/app/feature/atm_details/domain/use_cases/get_ticket_search_list_uc.dart';
import 'package:ops360/app/feature/atm_details/domain/use_cases/old_image_video_usecase.dart';
import 'package:ops360/commons/extensions/date_extensions.dart';
import 'atm_details_event.dart';
import 'atm_details_state.dart';

class AtmDetailsBloc extends Bloc<AtmDetailsEvent, AtmDetailsState> {
  final OldImageVideoUseCase imageVideoUseCaseOld;
  final GetAtmDetailsUC getAtmDetailsUC;
  final GetADGalleryFilterDataUC getADGalleryFilterDataUC;
  final GetADGalleryImageDetailsRemarksDatesUC getADGalleryImageDetailsRemarksDatesUC;
  final GetADGalleryImageDetailsUC getADGalleryImageDetailsUC;
  final GetADGalleryImageListUC getADGalleryImageListUC;
  final GetTicketFiltersUC getTicketFiltersUC;
  final GetTicketResponseUC getTicketResponseUC;
  final GetTicketSearchListUc getATMTicketsSearchList;

  AtmDetailsBloc({
    required this.imageVideoUseCaseOld,
    required this.getAtmDetailsUC,
    required this.getADGalleryFilterDataUC,
    required this.getADGalleryImageDetailsRemarksDatesUC,
    required this.getADGalleryImageDetailsUC,
    required this.getADGalleryImageListUC,
    required this.getTicketFiltersUC,
    required this.getTicketResponseUC,
    required this.getATMTicketsSearchList,
  }) : super(
          AtmDetailsState(
              filterVars: ADTFilterVars.initial(),
              adgFilterVars: ADGFilterVars(
                selectedDate: '',
                selectedStartDate: null,
                selectedEndDate: null,
                selectedTicketType: '',
                selectedStatusList: [],
              )),
        ) {
    /// old events
    on<LoadPhotoVideoEvent>(loadPhotoVideoEvent);
    on<UpdatePhotoIndexEvent>(updatePhotoIndexEvent);
    on<SearchPhotoVideoEvent>(searchPhotoVideoEvent);
    on<SortActionEvent>(sortActionEvent);
    on<SortListActionEvent>(sortListActionEvent);

    /// New events figma 2.0
    on<ChangeTabEvent>(onTabChange);
    on<ChangeTicketViewEvent>(onTicketViewChange);
    on<GetAtmDetailsEvent>(getAtmDetails);
    on<GetADFilterDataEvent>(getGalleryFilterData);
    on<GetADGImageDetailsRemarkDateEvent>(getImageRemarksList);
    on<GetADGImageDetailsEvent>(getGalleryImageDetails);
    on<GetADGalleryImageListEvent>(getGalleryImageList);
    on<GetFiltersEvent>(onGetFiltersEvent);
    on<SaveFiltersEvent>(onSaveFiltersEvent);
    on<GetATMTickets>(onGetATMTickets);
    on<ResetPagination>(onResetPagination);
    on<GetATMTicketsSearchList>(onGetATMTicketsSearchList);
    on<SelectGalleryFilterEvent>(onGalleryFilterSelect);
    on<SetAtmIdAndUserName>(setAtmIdAndUsername);
    on<ADGDetailsRemarkUpdateEvent>(updateRemarkDate);
    on<GetADGallerySearchEvent>(onGalleryImageSearch);
  }

  void onGalleryImageSearch(
    GetADGallerySearchEvent event,
    Emitter<AtmDetailsState> emit,
  ) {
    emit.call(state.copyWith(galleryImageListStatus: BlocStatus.loading));
    // List<ADGImageListModel>? result = List.from(res);
    // if (event.search.isNotEmpty) {
    var result = state.imageModelList.where((e) => e.ticketNumber.contains(event.search)).toList();
    // }

    emit.call(state.copyWith(
        galleryImageListStatus: BlocStatus.success, adgSearch: event.search, searchImageModelList: result));
  }

  void updateRemarkDate(
    ADGDetailsRemarkUpdateEvent event,
    Emitter<AtmDetailsState> emit,
  ) {
    emit.call(state.copyWith(galleryImageDetailsStatus: BlocStatus.loading));
    emit.call(state.copyWith(
      galleryImageDetailsStatus: BlocStatus.success,
      selectedRemarkDate: event.selected,
    ));
  }

  void setAtmIdAndUsername(
    SetAtmIdAndUserName event,
    Emitter<AtmDetailsState> emit,
  ) {
    emit.call(state.copyWith(
      atmId: event.atmId,
      username: event.username,
    ));
  }

  void onGalleryFilterSelect(
    SelectGalleryFilterEvent event,
    Emitter<AtmDetailsState> emit,
  ) {
    emit.call(state.copyWith(status: BlocStatus.loading));
    emit.call(state.copyWith(
      status: BlocStatus.success,
      adgFilterVars: event.selectedFilterVars,
    ));
  }

  // void onGallerySearch(
  //   GetADGallerySearchEvent event,
  //   Emitter<AtmDetailsState> emit,
  // ) async {
  //   try {
  //     emit.call(state.copyWith(galleryImageListStatus: BlocStatus.loading));
  //
  //     var searchedList =
  //         state.imageModelList.where((e) => e.ticketType.toLowerCase().contains(event.search.toLowerCase())).toList();
  //
  //     emit.call(state.copyWith(
  //       galleryImageListStatus: BlocStatus.success,
  //       searchImageModelList: searchedList,
  //     ));
  //   } catch (e) {
  //     state.copyWith(galleryImageListStatus: BlocStatus.error, errorMsg: 'Try Again Later');
  //   }
  // }

  void onGetATMTicketsSearchList(GetATMTicketsSearchList event, Emitter<AtmDetailsState> emit) async {
    try {
      print('GET Search List FILTERS ::: ${event.atmId}');
      emit(
        state.copyWith(searchStatus: BlocStatus.loading),
      );

      final result = await getATMTicketsSearchList(
        params: UseCaseRequestModel(
          body: state.filterVars.copyWith(atmId: event.atmId).toJson(),
        ),
      );

      result.fold(
        (l) {
          emit(state.copyWith(
            searchStatus: BlocStatus.error,
            errorMsg: l.message,
          ));
        },
        (r) {
          print('REQ BODY :: ${r}');
          emit(state.copyWith(
            searchStatus: BlocStatus.success,
            atmTicketSearchList: r,
          ));
        },
      );

      print('TICKET FILTERS ${state.ticketSummaryFilter?.sortOptions.length}');
    } catch (e) {
      emit(state.copyWith(
        searchStatus: BlocStatus.error,
        errorMsg: 'Error: $e',
      ));
    }
  }

  void onResetPagination(ResetPagination event, Emitter<AtmDetailsState> emit) async {
    emit(state.copyWith(hasMoreTickets: true, filterVars: state.filterVars.copyWith(pageNumber: 1)));
  }

  void onGetATMTickets(GetATMTickets event, Emitter<AtmDetailsState> emit) async {
    try {
      // if (!state.hasMoreTickets) return;

      print('GET TICKET ::: ${state.filterVars.pageNumber}');
      emit(
          state.copyWith(ticketsStatus: BlocStatus.loading, filterVars: state.filterVars.copyWith(atmId: event.atmId)));

      final result = await getTicketResponseUC(
        params: UseCaseRequestModel(
          body: state.filterVars.copyWith(atmId: event.atmId).toJson(),
        ),
      );

      final page = state.filterVars.pageNumber;
      bool hasMore = true;

      result.fold(
        (l) {
          emit(state.copyWith(
            ticketsStatus: BlocStatus.error,
            errorMsg: l.message,
          ));
        },
        (r) {
          final newTickets = page > 1
              ? [...List<TicketItem>.from(state.atmTickets), ...r.data.ticketData]
              : List<TicketItem>.from(r.data.ticketData);

          hasMore = r.totalPages != r.currentPage;

          emit(state.copyWith(
            totalTicketCount: int.tryParse(r.data.totalCount),
            ticketsStatus: BlocStatus.success,
            atmTickets: newTickets,
            hasMoreTickets: hasMore,
            filterVars: state.filterVars.copyWith(pageNumber: page + 1),
          ));
        },
      );

      print('TICKET FILTERS ${state.ticketSummaryFilter?.sortOptions.length}');
    } catch (e) {
      emit(state.copyWith(
        ticketsStatus: BlocStatus.error,
        errorMsg: 'Error: $e',
      ));
    }
  }

  void onSaveFiltersEvent(SaveFiltersEvent event, Emitter<AtmDetailsState> emit) async {
    emit(state.copyWith(filterVars: event.updatedFilters));
  }

  void onGetFiltersEvent(GetFiltersEvent event, Emitter<AtmDetailsState> emit) async {
    try {
      print('GET TICKET FILTERS ::: ${event.atmId}');
      emit(
        state.copyWith(filterStatus: BlocStatus.loading),
      );

      final result = await getTicketFiltersUC(
        params: UseCaseRequestModel(
          body: {
            'atmId': event.atmId.trim(),
          },
        ),
      );

      result.fold(
        (l) {
          emit(state.copyWith(
            filterStatus: BlocStatus.error,
            errorMsg: l.message,
          ));
        },
        (r) {
          print('REQ BODY :: ${r}');
          emit(state.copyWith(
            filterStatus: BlocStatus.success,
            ticketSummaryFilter: r,
          ));
        },
      );

      print('TICKET FILTERS ${state.ticketSummaryFilter?.sortOptions.length}');
    } catch (e) {
      emit(state.copyWith(
        filterStatus: BlocStatus.error,
        errorMsg: 'Error: $e',
      ));
    }
  }

  void getGalleryImageList(
    GetADGalleryImageListEvent event,
    Emitter<AtmDetailsState> emit,
  ) async {
    try {
      log("getGalleryImageList called");
      emit.call(state.copyWith(galleryImageListStatus: BlocStatus.loading));

      var entity = AdgImageDetailsEntity(
        atmId: state.atmId,
        status: state.adgFilterVars.selectedStatusList.join(','),
        ticketType: state.adgFilterVars.selectedTicketType,
        dateStr: state.adgFilterVars.isSelectedDateOrEmpty,
        startDate: state.adgFilterVars.selectedStartDate?.yyyyMMdd ?? '',
        endDate: state.adgFilterVars.selectedEndDate?.yyyyMMdd ?? '',
      );

      var response = await getADGalleryImageListUC.call(params: UseCaseRequestModel(body: entity.toRawJson()));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            galleryImageListStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          print("Image List = ${res.map((e) => e.thumbnailImage)}");
          List<ADGImageListModel>? result = List.from(res);
          if (event.search.isNotEmpty) {
            result = result.where((e) => e.ticketNumber.contains(event.search)).toList();
          }
          emit.call(state.copyWith(
              galleryImageListStatus: BlocStatus.success, imageModelList: res, searchImageModelList: result));
        },
      );
    } catch (e, st) {
      if (kDebugMode) {
        print("error $e");
        print(st);
      }
      state.copyWith(galleryImageListStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void getGalleryImageDetails(
    GetADGImageDetailsEvent event,
    Emitter<AtmDetailsState> emit,
  ) async {
    try {
      log("getGalleryImageDetails called");

      /// store previous selected if the api fails
      // var previousSelected = state.selectedRemarkDate;

      /// update the current selection while api is calling for smooth user experience
      emit.call(state.copyWith(galleryImageDetailsStatus: BlocStatus.loading, selectedRemarkDate: event.lastModified));

      var entity = AdgImageDetailsEntity(
        atmId: state.atmId,
        ticketNumber: event.ticketNumber,
        status: state.adgFilterVars.selectedStatusList.join(','),
        ticketType: state.adgFilterVars.selectedTicketType,
        lastModifiedDateStr: state.selectedRemarkDate,
        dateStr: state.adgFilterVars.isSelectedDateOrEmpty,
        startDate: state.adgFilterVars.selectedStartDate?.yyyyMMdd ?? '',
        endDate: state.adgFilterVars.selectedEndDate?.yyyyMMdd ?? '',
      );

      var response = await getADGalleryImageDetailsUC.call(params: UseCaseRequestModel(body: entity.toRawJson()));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            galleryImageDetailsStatus: BlocStatus.error,
            // selectedRemarkDate: previousSelected,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          emit.call(state.copyWith(galleryImageDetailsStatus: BlocStatus.success, imageDetailsModel: res));
        },
      );
    } catch (e, st) {
      if (kDebugMode) {
        print("error $e");
        print(st);
      }
      state.copyWith(galleryImageDetailsStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void getImageRemarksList(
    GetADGImageDetailsRemarkDateEvent event,
    Emitter<AtmDetailsState> emit,
  ) async {
    try {
      log("getImageRemarksList called");
      emit.call(state.copyWith(galleryRemarkDatesStatus: BlocStatus.loading));

      var entity = AdgImageRemarkEntity(atmId: event.atmId, ticketNumber: event.ticketNumber);

      var response =
          await getADGalleryImageDetailsRemarksDatesUC.call(params: UseCaseRequestModel(body: entity.toRawJson()));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            galleryRemarkDatesStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          emit.call(state.copyWith(
              galleryRemarkDatesStatus: BlocStatus.success,
              imageRemarkModelList: res,
              selectedRemarkDate: res.first.formattedEtaDateTime));
          add(GetADGImageDetailsEvent(
              atmId: event.atmId, ticketNumber: event.ticketNumber, lastModified: res.first.formattedEtaDateTime));
        },
      );
    } catch (e, st) {
      if (kDebugMode) {
        print("error $e");
        print(st);
      }
      state.copyWith(galleryRemarkDatesStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void getGalleryFilterData(
    GetADFilterDataEvent event,
    Emitter<AtmDetailsState> emit,
  ) async {
    try {
      log("getGalleryFilterData called");
      emit.call(state.copyWith(galleryFilterStatus: BlocStatus.loading));

      var entity = ADFilterDataEntity(atmId: event.atmId);

      var response = await getADGalleryFilterDataUC.call(params: UseCaseRequestModel(body: entity.toRawJson()));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            galleryFilterStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          emit.call(state.copyWith(galleryFilterStatus: BlocStatus.success, galleryFilterModel: res));
        },
      );
    } catch (e, st) {
      if (kDebugMode) {
        print("error $e");
        print(st);
      }
      state.copyWith(galleryFilterStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void getAtmDetails(
    GetAtmDetailsEvent event,
    Emitter<AtmDetailsState> emit,
  ) async {
    try {
      log("getMachinesData called");
      emit.call(state.copyWith(atmDetailsStatus: BlocStatus.loading));

      var response = await getAtmDetailsUC.call(params: UseCaseRequestModel(body: state.atmId));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            atmDetailsStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          emit.call(state.copyWith(atmDetailsStatus: BlocStatus.success, atmDetails: res));
        },
      );
    } catch (e, st) {
      if (kDebugMode) {
        print("error $e");
        print(st);
      }
      state.copyWith(atmDetailsStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void onTabChange(
    ChangeTabEvent event,
    Emitter<AtmDetailsState> emit,
  ) {
    emit(
      state.copyWith(
        tabIndex: event.tabIndex,
      ),
    );
  }

  void onTicketViewChange(
    ChangeTicketViewEvent event,
    Emitter<AtmDetailsState> emit,
  ) {
    emit(
      state.copyWith(
        ticketView: event.ticketView,
      ),
    );
  }

  void loadPhotoVideoEvent(
    LoadPhotoVideoEvent event,
    Emitter<AtmDetailsState> emit,
  ) async {
    try {
      emit(
        state.copyWith(photoVideoStatus: BlocStatus.loading),
      );
      var response = await imageVideoUseCaseOld.call(
          params: UseCaseRequestModel(body: photoVideoRequestModelToJson(PhotoVideoRequestModel(atmId: event.atmId))));
      response.fold(
          (fail) => emit(
                state.copyWith(
                  photoVideoStatus: BlocStatus.error,
                  errorMsg: fail.message,
                ),
              ), (res) {
        PhotoVideoResponseModel? photoVideoResponseModel;
        if (res.photoVideoList.isNotEmpty) {
          photoVideoResponseModel = res.photoVideoList[0];
        }
        emit(
          state.copyWith(
              photoVideoStatus: BlocStatus.success,
              photoVideoEntity: res,
              filterPhotoVideoEntity: res,
              photoVideoResponseModel: photoVideoResponseModel,
              selectedPhotoIndex: photoVideoResponseModel != null ? 0 : null),
        );
      });
    } catch (e) {
      state.copyWith(photoVideoStatus: BlocStatus.error, errorMsg: 'Error: $e');
    }
  }

  void updatePhotoIndexEvent(
    UpdatePhotoIndexEvent event,
    Emitter<AtmDetailsState> emit,
  ) async {
    print("state.selectedPhotoIndex ${event.selectedIndex}");
    try {
      emit(
        state.copyWith(photoVideoStatus: BlocStatus.loading),
      );
      emit(
        state.copyWith(
            selectedPhotoIndex: event.selectedIndex,
            photoVideoResponseModel: event.photoVideoResponseModel,
            photoVideoStatus: BlocStatus.success),
      );
    } catch (e) {
      state.copyWith(photoVideoStatus: BlocStatus.error, errorMsg: 'Error: $e');
    }
  }

  void searchPhotoVideoEvent(
    SearchPhotoVideoEvent event,
    Emitter<AtmDetailsState> emit,
  ) async {
    try {
      emit(
        state.copyWith(searchStatus: BlocStatus.loading),
      );

      List<PhotoVideoResponseModel> filterList =
          state.photoVideoEntity!.photoVideoList.where((item) => item.ticketNumber.contains(event.searchTerm)).toList();

      emit(
        state.copyWith(
            searchStatus: BlocStatus.success, filterPhotoVideoEntity: PhotoVideoEntity(photoVideoList: filterList)),
      );
    } catch (e) {
      state.copyWith(searchStatus: BlocStatus.error, errorMsg: 'Error: $e');
    }
  }

  void sortActionEvent(
    SortActionEvent event,
    Emitter<AtmDetailsState> emit,
  ) async {
    try {
      emit(
        state.copyWith(enableSort: event.enableSort),
      );
    } catch (e) {
      state.copyWith(searchStatus: BlocStatus.error, errorMsg: 'Error: $e');
    }
  }

  void sortListActionEvent(
    SortListActionEvent event,
    Emitter<AtmDetailsState> emit,
  ) async {
    try {
      emit(
        state.copyWith(searchStatus: BlocStatus.loading),
      );

      if (event.isNewest) {
        state.photoVideoEntity!.photoVideoList
            .sort((a, b) => customFormatDate(b.createdDate).compareTo(customFormatDate(a.createdDate)));
      } else {
        state.photoVideoEntity!.photoVideoList
            .sort((b, a) => customFormatDate(b.createdDate).compareTo(customFormatDate(a.createdDate)));
      }

      emit(
        state.copyWith(
            searchStatus: BlocStatus.success,
            filterPhotoVideoEntity: state.filterPhotoVideoEntity,
            isNewest: event.isNewest),
      );
    } catch (e) {
      state.copyWith(searchStatus: BlocStatus.error, errorMsg: 'Error: $e');
    }
  }
}

DateTime customFormatDate(String dateStr) {
  DateFormat inputFormat = DateFormat("dd MMMM yyyy");
  try {
    DateTime dateTime = inputFormat.parse(dateStr);
    return dateTime;
  } catch (e) {
    return DateTime.now();
  }
}

DateTime customFormatTime(String dateStr) {
  DateFormat inputFormat = DateFormat("hh:mm:ss a");
  try {
    DateTime dateTime = inputFormat.parse(dateStr);
    return dateTime;
  } catch (e) {
    return DateTime.now();
  }
}
