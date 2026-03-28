part of 'bulk_mapping_bloc.dart';

class BulkMappingState extends StateWrapper {
  final BlocStatus exitedCeDetailsStatus;
  final BlocStatus bulkUserListStatus;
  final BlocStatus unMappedAtmListStatus;
  final BlocStatus bulkAtmAssignStatus;
  final BlocStatus selectCeStatus;
  final BlocStatus bmFilterModelStatus;
  final BlocStatus ceMappingPreviewStatus;
  final BMFilterVars filterVars;
  final List<BulkCeUserDetailsModel> bulkUserList;
  final List<UnMappedAtmModel> filteredUnMappedAtmList;
  final List<UnMappedAtmModel> unMappedAtmList;
  final bool isAssignSuccess;
  final ExitedCeDetailsModel? exitedCeDetailsModel;
  final String userName;
  final BulkCeUserDetailsModel? selectedCe;
  final BmFilterModel? bmFilterModel;
  final CeMappingPreviewModel? ceMappingPreviewModel;
  final String search;

  int get totalMappedAtmCount =>
      exitedCeDetailsModel!.mappedAtm +
      filteredUnMappedAtmList.fold(
        0,
        (previousValue, element) => element.isSelected!.value ? previousValue + 1 : previousValue,
      );

  double get totalAtmCountPercent => totalMappedAtmCount / exitedCeDetailsModel!.totalAtms;
  int get totalCeMappedCount => bulkUserList.fold(
        0,
        (previousValue, element) => element.atmList!.value.isNotEmpty ? previousValue + 1 : previousValue,
      );
  bool get hasNoRemainingAtmsInList =>
      (filteredUnMappedAtmList.any((e) => (e.isSelected?.value ?? false))) && (selectedCe?.atmList?.value.isNotEmpty ?? false);

  bool get noMoreAtmsCanBeAssigned => (selectedCe?.noRemainingAtmLeft ?? false) && (selectedCe?.atmList?.value.isNotEmpty ?? false);

  bool get isClearAll => hasNoRemainingAtmsInList || noMoreAtmsCanBeAssigned;

  const BulkMappingState({
    super.status = BlocStatus.initial,
    this.exitedCeDetailsStatus = BlocStatus.initial,
    this.bulkUserListStatus = BlocStatus.initial,
    this.unMappedAtmListStatus = BlocStatus.initial,
    this.bulkAtmAssignStatus = BlocStatus.initial,
    this.selectCeStatus = BlocStatus.initial,
    this.bmFilterModelStatus = BlocStatus.initial,
    this.ceMappingPreviewStatus = BlocStatus.initial,
    super.errorMsg = '',
    required this.filterVars,
    this.bulkUserList = const [],
    this.filteredUnMappedAtmList = const [],
    this.unMappedAtmList = const [],
    this.isAssignSuccess = false,
    this.exitedCeDetailsModel,
    this.userName = '',
    this.selectedCe,
    this.bmFilterModel,
    this.ceMappingPreviewModel,
    this.search = '',
  });

  @override
  List<Object?> get props => [
        status,
        exitedCeDetailsStatus,
        bulkUserListStatus,
        unMappedAtmListStatus,
        bulkAtmAssignStatus,
        selectCeStatus,
        bmFilterModelStatus,
        ceMappingPreviewStatus,
        errorMsg,
        filterVars,
        bulkUserList,
        filteredUnMappedAtmList,
        unMappedAtmList,
        isAssignSuccess,
        exitedCeDetailsModel,
        userName,
        selectedCe,
        bmFilterModel,
        ceMappingPreviewModel,
        search,
      ];

  BulkMappingState copyWith({
    BlocStatus? status,
    BlocStatus? bulkUserListStatus,
    BlocStatus? exitedCeDetailsStatus,
    BlocStatus? unMappedAtmListStatus,
    BlocStatus? bulkAtmAssignStatus,
    BlocStatus? selectCeStatus,
    BlocStatus? bmFilterModelStatus,
    BlocStatus? ceMappingPreviewStatus,
    String? errorMsg,
    BMFilterVars? filterVars,
    List<BulkCeUserDetailsModel>? bulkUserList,
    List<UnMappedAtmModel>? unMappedAtmList,
    List<UnMappedAtmModel>? filteredUnMappedAtmList,
    bool? isAssignSuccess,
    ExitedCeDetailsModel? exitedCeDetailsModel,
    String? userName,
    BulkCeUserDetailsModel? selectedCe,
    BmFilterModel? bmFilterModel,
    CeMappingPreviewModel? ceMappingPreviewModel,
    String? search,
  }) {
    return BulkMappingState(
      status: status ?? super.status,
      exitedCeDetailsStatus: exitedCeDetailsStatus ?? this.exitedCeDetailsStatus,
      bulkUserListStatus: bulkUserListStatus ?? this.bulkUserListStatus,
      unMappedAtmListStatus: unMappedAtmListStatus ?? this.unMappedAtmListStatus,
      bulkAtmAssignStatus: bulkAtmAssignStatus ?? this.bulkAtmAssignStatus,
      selectCeStatus: selectCeStatus ?? this.selectCeStatus,
      bmFilterModelStatus: bmFilterModelStatus ?? this.bmFilterModelStatus,
      ceMappingPreviewStatus: ceMappingPreviewStatus ?? this.ceMappingPreviewStatus,
      errorMsg: errorMsg ?? '',
      filterVars: filterVars ?? this.filterVars,
      bulkUserList: bulkUserList ?? this.bulkUserList,
      filteredUnMappedAtmList: filteredUnMappedAtmList ?? this.filteredUnMappedAtmList,
      unMappedAtmList: unMappedAtmList ?? this.unMappedAtmList,
      isAssignSuccess: isAssignSuccess ?? this.isAssignSuccess,
      exitedCeDetailsModel: exitedCeDetailsModel ?? this.exitedCeDetailsModel,
      userName: userName ?? this.userName,
      selectedCe: selectedCe ?? this.selectedCe,
      bmFilterModel: bmFilterModel ?? this.bmFilterModel,
      ceMappingPreviewModel: ceMappingPreviewModel ?? this.ceMappingPreviewModel,
      search: search ?? this.search,
    );
  }
}
