part of 'modify_ce_mapping_bloc.dart';

class ModifyCeMappingState extends StateWrapper {
  final BlocStatus tableDataStatus;
  final BlocStatus primaryCeStatus;
  final BlocStatus mappingPreviewStatus;
  final BlocStatus mappingSubmitStatus;
  final BlocStatus secondaryCeStatus;
  final ModifyCeMappingDataEntity? modifyCeMappingDataEntity;
  final ModifyCeMappingPrimaryCeEntity? modifyCeMappingPrimaryCeEntity;
  final ModifyCeMappingSecondaryCeEntity? modifyCeMappingSecondaryCeEntity;
  final List<ModifyCeMappingDataResponseModel> filterRecords;
  final List<ModifyCeMappingDataResponseModel> displayRecords;
  final int perPageRecords;
  final int pageNumber;
  final int filterRecordsCount;
  final String primaryCeUserId;
  final String selectedMappingAtm;
  final int selectedFilterTab;
  final CeMappingPreviewModel? ceMappingPreviewModel;
  final List<CePermanentMappingFilterBank> bankList;
  final List<CePermanentMappingFilterCity> cityList;
  final List<CePermanentMappingFilterBank> tempBankList;
  final List<CePermanentMappingFilterCity> tempCityList;
  final List<String> searchList;
  final List<GroupByCeModel> groupByCes;

  const ModifyCeMappingState({
    super.status = BlocStatus.initial,
    this.tableDataStatus = BlocStatus.initial,
    this.primaryCeStatus = BlocStatus.initial,
    this.mappingPreviewStatus = BlocStatus.initial,
    this.mappingSubmitStatus = BlocStatus.initial,
    this.secondaryCeStatus = BlocStatus.initial,
    super.errorMsg = "",
    this.modifyCeMappingDataEntity,
    this.modifyCeMappingPrimaryCeEntity,
    this.modifyCeMappingSecondaryCeEntity,
    this.primaryCeUserId = "",
    this.perPageRecords = 10,
    this.pageNumber = 0,
    this.selectedFilterTab = 0,
    this.filterRecordsCount = 0,
    this.selectedMappingAtm = "",
    this.filterRecords = const [],
    this.displayRecords = const [],
    this.ceMappingPreviewModel,
    this.bankList = const [],
    this.cityList = const [],
    this.tempBankList = const [],
    this.tempCityList = const [],
    this.searchList = const [],
    this.groupByCes = const [],
  });

  @override
  List<Object?> get props => [
        status,
        errorMsg,
        perPageRecords,
        pageNumber,
        primaryCeUserId,
        selectedFilterTab,
        filterRecordsCount,
        selectedMappingAtm,
        tableDataStatus,
        primaryCeStatus,
        mappingPreviewStatus,
        mappingSubmitStatus,
        modifyCeMappingDataEntity,
        modifyCeMappingPrimaryCeEntity,
        filterRecords,
        displayRecords,
        ceMappingPreviewModel,
        secondaryCeStatus,
        modifyCeMappingSecondaryCeEntity,
        bankList,
        cityList,
        tempBankList,
        tempCityList,
        groupByCes,
        searchList,
      ];

  ModifyCeMappingState copyWith({
    BlocStatus? status,
    BlocStatus? tableDataStatus,
    BlocStatus? primaryCeStatus,
    BlocStatus? mappingPreviewStatus,
    BlocStatus? mappingSubmitStatus,
    BlocStatus? secondaryCeStatus,
    int? perPageRecords,
    int? filterRecordsCount,
    int? pageNumber,
    String? primaryCeUserId,
    String? selectedMappingAtm,
    String? errorMsg,
    int? selectedFilterTab,
    ModifyCeMappingDataEntity? modifyCeMappingDataEntity,
    ModifyCeMappingPrimaryCeEntity? modifyCeMappingPrimaryCeEntity,
    List<ModifyCeMappingDataResponseModel>? filterRecords,
    List<ModifyCeMappingDataResponseModel>? displayRecords,
    CeMappingPreviewModel? ceMappingPreviewModel,
    ModifyCeMappingSecondaryCeEntity? modifyCeMappingSecondaryCeEntity,
    List<CePermanentMappingFilterBank>? bankList,
    List<CePermanentMappingFilterCity>? cityList,
    List<CePermanentMappingFilterBank>? tempBankList,
    List<CePermanentMappingFilterCity>? tempCityList,
    List<String>? searchList,
    List<GroupByCeModel>? groupByCes,
  }) {
    return ModifyCeMappingState(
      status: status ?? super.status,
      tableDataStatus: tableDataStatus ?? this.tableDataStatus,
      primaryCeStatus: primaryCeStatus ?? this.primaryCeStatus,
      mappingPreviewStatus: mappingPreviewStatus ?? this.mappingPreviewStatus,
      mappingSubmitStatus: mappingSubmitStatus ?? this.mappingSubmitStatus,
      secondaryCeStatus: secondaryCeStatus ?? this.secondaryCeStatus,
      errorMsg: errorMsg ?? this.errorMsg,
      perPageRecords: perPageRecords ?? this.perPageRecords,
      pageNumber: pageNumber ?? this.pageNumber,
      primaryCeUserId: primaryCeUserId ?? this.primaryCeUserId,
      filterRecordsCount: filterRecordsCount ?? this.filterRecordsCount,
      selectedFilterTab: selectedFilterTab ?? this.selectedFilterTab,
      selectedMappingAtm: selectedMappingAtm ?? this.selectedMappingAtm,
      modifyCeMappingDataEntity: modifyCeMappingDataEntity ?? this.modifyCeMappingDataEntity,
      modifyCeMappingPrimaryCeEntity: modifyCeMappingPrimaryCeEntity ?? this.modifyCeMappingPrimaryCeEntity,
      displayRecords: displayRecords ?? this.displayRecords,
      filterRecords: filterRecords ?? this.filterRecords,
      ceMappingPreviewModel: ceMappingPreviewModel ?? this.ceMappingPreviewModel,
      modifyCeMappingSecondaryCeEntity: modifyCeMappingSecondaryCeEntity ?? this.modifyCeMappingSecondaryCeEntity,
      bankList: bankList ?? this.bankList,
      cityList: cityList ?? this.cityList,
      tempBankList: tempBankList ?? this.tempBankList,
      tempCityList: tempCityList ?? this.tempCityList,
      groupByCes: groupByCes ?? this.groupByCes,
      searchList: searchList ?? this.searchList,
    );
  }
}
