part of 'ce_permanent_mapping_bloc.dart';

class CePermanentMappingState extends StateWrapper {
  final BlocStatus exitedCeStatus;
  final BlocStatus primaryCeStatus;
  final BlocStatus secondaryCeStatus;
  final BlocStatus filterCeStatus;
  final BlocStatus submitCeStatus;
  final BlocStatus mappingPreviewStatus;
  final BlocStatus mappingSubmitStatus;
  final CePermanentMappingExitedCeListResponseModel? selectedPrimaryCE;
  final CePermanentMappingPrimaryCeEntity? cePermanentMappingPrimaryCeEntity;
  final CePermanentMappingExitedListEntity? cePermanentMappingExitedListEntity;
  final CePermanentMappingSecondaryCeEntity? cePermanentMappingSecondaryCeEntity;
  final CePermanentMappingDataEntity? cePermanentMappingDataEntity;
  final CePermanentMappingFilterEntity? cePermanentMappingFilterEntity;
  final List<CePermanentMappingDataResponseModel> filterRecords;
  final List<CePermanentMappingDataResponseModel> displayRecords;
  final int perPageRecords;
  final int pageNumber;
  final int filterRecordsCount;
  final String primaryCeUserId;
  final String selectedMappingAtm;
  final int selectedFilterTab;
  final List<CePermanentMappingFilterBank> bankList;
  final List<CePermanentMappingFilterCity> cityList;
  final List<CePermanentMappingFilterBank> tempBankList;
  final List<CePermanentMappingFilterCity> tempCityList;
  final List<String> searchList;
  final List<GroupByCeModel> groupByCes;
  final CePermanentMappingSubmitMappingRequestModel? submitMappingRequestModel;
  final CeMappingPreviewModel? ceMappingPreviewModel;
  final CePermanentMappingSubmitEntity? cePermanentMappingSubmitEntity;

  const CePermanentMappingState({
    super.status = BlocStatus.initial,
    this.exitedCeStatus = BlocStatus.initial,
    this.primaryCeStatus = BlocStatus.initial,
    this.secondaryCeStatus = BlocStatus.initial,
    this.filterCeStatus = BlocStatus.initial,
    this.submitCeStatus = BlocStatus.initial,
    this.mappingPreviewStatus = BlocStatus.initial,
    this.mappingSubmitStatus = BlocStatus.initial,
    super.errorMsg = "",
    this.cePermanentMappingDataEntity,
    this.cePermanentMappingExitedListEntity,
    this.cePermanentMappingPrimaryCeEntity,
    this.cePermanentMappingSecondaryCeEntity,
    this.cePermanentMappingFilterEntity,
    this.selectedPrimaryCE,
    this.primaryCeUserId = "",
    this.perPageRecords = 10,
    this.pageNumber = 0,
    this.selectedFilterTab = 0,
    this.filterRecordsCount = 0,
    this.filterRecords = const [],
    this.displayRecords = const [],
    this.bankList = const [],
    this.cityList = const [],
    this.tempBankList = const [],
    this.tempCityList = const [],
    this.searchList = const [],
    this.groupByCes = const [],
    this.selectedMappingAtm = "",
    this.submitMappingRequestModel,
    this.ceMappingPreviewModel,
    this.cePermanentMappingSubmitEntity,
  });

  @override
  List<Object?> get props => [
        status,
        cePermanentMappingExitedListEntity,
        cePermanentMappingPrimaryCeEntity,
        cePermanentMappingSecondaryCeEntity,
        selectedPrimaryCE,
        cePermanentMappingDataEntity,
        errorMsg,
        secondaryCeStatus,
        exitedCeStatus,
        primaryCeStatus,
        perPageRecords,
        pageNumber,
        filterRecords,
        primaryCeUserId,
        cePermanentMappingFilterEntity,
        filterCeStatus,
        submitCeStatus,
        bankList,
        cityList,
        selectedFilterTab,
        filterRecordsCount,
        displayRecords,
        searchList,
        tempBankList,
        tempCityList,
        selectedMappingAtm,
        submitMappingRequestModel,
        mappingPreviewStatus,
        ceMappingPreviewModel,
        mappingSubmitStatus,
        cePermanentMappingSubmitEntity,
        groupByCes
      ];

  CePermanentMappingState copyWith({
    BlocStatus? status,
    BlocStatus? exitedCeStatus,
    BlocStatus? primaryCeStatus,
    BlocStatus? secondaryCeStatus,
    BlocStatus? filterCeStatus,
    BlocStatus? submitCeStatus,
    BlocStatus? mappingPreviewStatus,
    BlocStatus? mappingSubmitStatus,
    String? errorMsg,
    CePermanentMappingSecondaryCeEntity? cePermanentMappingSecondaryCeEntity,
    CePermanentMappingExitedListEntity? cePermanentMappingExitedListEntity,
    CePermanentMappingPrimaryCeEntity? cePermanentMappingPrimaryCeEntity,
    CePermanentMappingExitedCeListResponseModel? selectedPrimaryCE,
    CePermanentMappingDataEntity? cePermanentMappingDataEntity,
    CePermanentMappingFilterEntity? cePermanentMappingFilterEntity,
    List<CePermanentMappingDataResponseModel>? filterRecords,
    List<CePermanentMappingDataResponseModel>? displayRecords,
    int? perPageRecords,
    int? filterRecordsCount,
    List<CePermanentMappingFilterBank>? bankList,
    List<CePermanentMappingFilterCity>? cityList,
    List<CePermanentMappingFilterBank>? tempBankList,
    List<CePermanentMappingFilterCity>? tempCityList,
    List<String>? searchList,
    List<GroupByCeModel>? groupByCes,
    CePermanentMappingSubmitMappingRequestModel? submitMappingRequestModel,
    int? pageNumber,
    String? primaryCeUserId,
    String? selectedMappingAtm,
    int? selectedFilterTab,
    CeMappingPreviewModel? ceMappingPreviewModel,
    CePermanentMappingSubmitEntity? cePermanentMappingSubmitEntity,
  }) {
    return CePermanentMappingState(
      status: status ?? super.status,
      selectedPrimaryCE: selectedPrimaryCE ?? this.selectedPrimaryCE,
      primaryCeStatus: primaryCeStatus ?? this.primaryCeStatus,
      secondaryCeStatus: secondaryCeStatus ?? this.secondaryCeStatus,
      filterCeStatus: filterCeStatus ?? this.filterCeStatus,
      submitCeStatus: submitCeStatus ?? this.submitCeStatus,
      mappingSubmitStatus: mappingSubmitStatus ?? this.mappingSubmitStatus,
      mappingPreviewStatus: mappingPreviewStatus ?? this.mappingPreviewStatus,
      cePermanentMappingExitedListEntity: cePermanentMappingExitedListEntity ?? this.cePermanentMappingExitedListEntity,
      cePermanentMappingPrimaryCeEntity: cePermanentMappingPrimaryCeEntity ?? this.cePermanentMappingPrimaryCeEntity,
      cePermanentMappingSecondaryCeEntity: cePermanentMappingSecondaryCeEntity ?? this.cePermanentMappingSecondaryCeEntity,
      cePermanentMappingDataEntity: cePermanentMappingDataEntity ?? this.cePermanentMappingDataEntity,
      cePermanentMappingFilterEntity: cePermanentMappingFilterEntity ?? this.cePermanentMappingFilterEntity,
      exitedCeStatus: exitedCeStatus ?? this.exitedCeStatus,
      errorMsg: errorMsg ?? this.errorMsg,
      perPageRecords: perPageRecords ?? this.perPageRecords,
      pageNumber: pageNumber ?? this.pageNumber,
      filterRecords: filterRecords ?? this.filterRecords,
      primaryCeUserId: primaryCeUserId ?? this.primaryCeUserId,
      bankList: bankList ?? this.bankList,
      cityList: cityList ?? this.cityList,
      tempBankList: tempBankList ?? this.tempBankList,
      tempCityList: tempCityList ?? this.tempCityList,
      filterRecordsCount: filterRecordsCount ?? this.filterRecordsCount,
      selectedFilterTab: selectedFilterTab ?? this.selectedFilterTab,
      displayRecords: displayRecords ?? this.displayRecords,
      searchList: searchList ?? this.searchList,
      selectedMappingAtm: selectedMappingAtm ?? this.selectedMappingAtm,
      submitMappingRequestModel: submitMappingRequestModel ?? this.submitMappingRequestModel,
      ceMappingPreviewModel: ceMappingPreviewModel ?? this.ceMappingPreviewModel,
      cePermanentMappingSubmitEntity: cePermanentMappingSubmitEntity ?? this.cePermanentMappingSubmitEntity,
      groupByCes: groupByCes ?? this.groupByCes,
    );
  }
}
