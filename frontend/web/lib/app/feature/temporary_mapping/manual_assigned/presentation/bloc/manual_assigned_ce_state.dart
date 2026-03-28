import 'package:equatable/equatable.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:ops360/app/feature/temporary_mapping/manual_assigned/domain/entities/ce_details_entity.dart';
import 'package:ops360/app/feature/temporary_mapping/manual_assigned/domain/entities/ce_mapping_details_entity.dart';
import 'package:ops360/app/feature/temporary_mapping/manual_assigned/domain/entities/ce_temp_mapping_filter_entity.dart';
import 'package:ops360/app/feature/temporary_mapping/manual_assigned/domain/entities/date_range_entity.dart';
import 'package:ops360/app/feature/temporary_mapping/manual_assigned/domain/entities/secondary_ce_details_entity.dart';

import '../../../../../core/models/mapping_preview_model.dart';
import '../../../../ce_permanent_mapping/data/models/ce_permanent_mapping_filter_response_model.dart';
import '../../data/models/ce_mapping_details_response.dart';

/**
 * perPageRecords: state.perPageRecords,
    onChange: (pageNumber) {
    // print("onChange pageNumber $pageNumber");
    // ceTempMappingBloc.add(FilterTableDataEvent(pageNumber: pageNumber));
    },
    tableRecordsHeight: 100.w > 1440 ? 480 : 230,
    onPerPageChange: (perPage) {},
    currentPage: state.pageNumber,
    totalRecords: state.filterRecordsCount,
 */
class ManualAssignedCeState extends Equatable {
  final BlocStatus? dateRangeStatus;
  final BlocStatus? secondaryCeDataStatus;
  final BlocStatus? ceMappingDetailsStatus;
  final BlocStatus? ceTempDetailsStatus;
  final CeMappingDetailsEntity? ceMappingDetailsEntity;
  final DateRangeEntity? dateRangeEntity;
  final SecondaryCeDetailsEntity? secondaryCeDetailsEntity;
  final BlocStatus filterCeStatus;
  final CeTempMappingFilterEntity? ceTempMappingFilterEntity;
  final List<CePermanentMappingFilterBank> bankList;
  final List<CePermanentMappingFilterCity> cityList;
  final List<CePermanentMappingFilterBank> tempBankList;
  final List<CePermanentMappingFilterCity> tempCityList;
  final CeTempDetailsEntity? ceTempDetailsEntity;
  final List<CeMappingDetailsList>? filterRecords;
  final List<CeMappingDetailsList>? displayRecords;
  final String selectedMappingAtm;
  final String? selectedItem;
  final BlocStatus mappingPreviewStatus;
  final BlocStatus mappingSubmitStatus;
  final CeMappingPreviewModel? ceMappingPreviewModel;
  final int perPageRecords;
  final int pageNumber;
  final int filterRecordsCount;
  final String? errorMsg;

  const ManualAssignedCeState(
      {this.dateRangeStatus = BlocStatus.initial,
      this.secondaryCeDataStatus = BlocStatus.initial,
      this.ceMappingDetailsStatus = BlocStatus.initial,
      this.filterCeStatus = BlocStatus.initial,
      this.ceTempDetailsStatus = BlocStatus.initial,
      this.mappingPreviewStatus = BlocStatus.initial,
      this.mappingSubmitStatus = BlocStatus.initial,
      this.ceTempMappingFilterEntity,
      this.ceMappingDetailsEntity,
      this.selectedMappingAtm = "",
      this.dateRangeEntity,
      this.secondaryCeDetailsEntity,
      this.ceTempDetailsEntity,
      this.selectedItem,
      this.ceMappingPreviewModel,
      this.perPageRecords = 10,
      this.pageNumber = 0,
      this.filterRecordsCount = 0,
      this.filterRecords = const [],
      this.displayRecords = const [],
      this.bankList = const [],
      this.cityList = const [],
      this.tempBankList = const [],
      this.tempCityList = const [],
      this.errorMsg});

  @override
  List<Object?> get props => [
        dateRangeStatus,
        secondaryCeDataStatus,
        secondaryCeDetailsEntity,
        filterCeStatus,
        ceTempMappingFilterEntity,
        ceMappingDetailsStatus,
        bankList,
        cityList,
        tempBankList,
        tempCityList,
        ceTempDetailsEntity,
        ceMappingDetailsEntity,
        perPageRecords,
        ceMappingPreviewModel,
        selectedMappingAtm,
        displayRecords,
        filterRecords,
    pageNumber,
    filterRecordsCount,
        selectedItem,
        mappingPreviewStatus,
        mappingSubmitStatus,
        ceTempDetailsStatus
      ];

  ManualAssignedCeState copyWith(
      {BlocStatus? dateRangeStatus,
      BlocStatus? secondaryCeDataStatus,
      BlocStatus? ceMappingDetailsStatus,
      BlocStatus? filterCeStatus,
      BlocStatus? ceTempDetailsStatus,
      CeMappingDetailsEntity? ceMappingDetailsEntity,
      int? perPageRecords,
      int?  pageNumber,
      int?  filterRecordsCount,
      CeMappingPreviewModel? ceMappingPreviewModel,
      String? selectedMappingAtm,
      CeTempMappingFilterEntity? ceTempMappingFilterEntity,
      DateRangeEntity? dateRangeEntity,
      SecondaryCeDetailsEntity? secondaryCeDetailsEntity,
      CeTempDetailsEntity? ceTempDetailsEntity,
      List<CePermanentMappingFilterBank>? bankList,
      List<CePermanentMappingFilterCity>? cityList,
      List<CePermanentMappingFilterBank>? tempBankList,
      List<CePermanentMappingFilterCity>? tempCityList,
      List<CeMappingDetailsList>? filterRecords,
      List<CeMappingDetailsList>? displayRecords,
      String? selectedItem,
      BlocStatus? mappingPreviewStatus,
      BlocStatus? mappingSubmitStatus,
      String? errorMsg}) {
    return ManualAssignedCeState(
        dateRangeStatus: dateRangeStatus ?? this.dateRangeStatus,
        secondaryCeDataStatus: secondaryCeDataStatus ?? this.secondaryCeDataStatus,
        ceMappingDetailsStatus: ceMappingDetailsStatus ?? this.ceMappingDetailsStatus,
        filterCeStatus: filterCeStatus ?? this.filterCeStatus,
        mappingPreviewStatus: mappingPreviewStatus ?? this.mappingPreviewStatus,
        mappingSubmitStatus: mappingSubmitStatus ?? this.mappingSubmitStatus,
        ceTempMappingFilterEntity: ceTempMappingFilterEntity ?? this.ceTempMappingFilterEntity,
        ceMappingDetailsEntity: ceMappingDetailsEntity ?? this.ceMappingDetailsEntity,
        perPageRecords: perPageRecords ?? this.perPageRecords,
        ceMappingPreviewModel: ceMappingPreviewModel ?? this.ceMappingPreviewModel,
        displayRecords: displayRecords ?? this.displayRecords,
        filterRecords: filterRecords ?? this.filterRecords,
        pageNumber : pageNumber ?? this.pageNumber,
        filterRecordsCount : filterRecordsCount ?? this.filterRecordsCount,
        secondaryCeDetailsEntity: secondaryCeDetailsEntity ?? this.secondaryCeDetailsEntity,
        dateRangeEntity: dateRangeEntity ?? this.dateRangeEntity,
        bankList: bankList ?? this.bankList,
        cityList: cityList ?? this.cityList,
        selectedMappingAtm: selectedMappingAtm ?? this.selectedMappingAtm,
        tempBankList: tempBankList ?? this.tempBankList,
        tempCityList: tempCityList ?? this.tempCityList,
        ceTempDetailsStatus: ceTempDetailsStatus ?? this.ceTempDetailsStatus,
        ceTempDetailsEntity: ceTempDetailsEntity ?? this.ceTempDetailsEntity,
        selectedItem: selectedItem ?? this.selectedItem,
        errorMsg: errorMsg ?? this.errorMsg);
  }
}
