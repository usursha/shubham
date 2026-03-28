// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'down_tickets_report_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DownTicketsReportEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is DownTicketsReportEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'DownTicketsReportEvent()';
  }
}

/// @nodoc
class $DownTicketsReportEventCopyWith<$Res> {
  $DownTicketsReportEventCopyWith(
      DownTicketsReportEvent _, $Res Function(DownTicketsReportEvent) __);
}

/// @nodoc

class _GetFilters implements DownTicketsReportEvent {
  const _GetFilters();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _GetFilters);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'DownTicketsReportEvent.getFilters()';
  }
}

/// @nodoc

class _GetReports implements DownTicketsReportEvent {
  const _GetReports();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _GetReports);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'DownTicketsReportEvent.getReports()';
  }
}

/// @nodoc

class _UpdateFilterSelection implements DownTicketsReportEvent {
  const _UpdateFilterSelection(this.selections, {this.callEvent = true});

  final DownTicketFiltersSelection selections;
  @JsonKey()
  final bool callEvent;

  /// Create a copy of DownTicketsReportEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UpdateFilterSelectionCopyWith<_UpdateFilterSelection> get copyWith =>
      __$UpdateFilterSelectionCopyWithImpl<_UpdateFilterSelection>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _UpdateFilterSelection &&
            (identical(other.selections, selections) ||
                other.selections == selections) &&
            (identical(other.callEvent, callEvent) ||
                other.callEvent == callEvent));
  }

  @override
  int get hashCode => Object.hash(runtimeType, selections, callEvent);

  @override
  String toString() {
    return 'DownTicketsReportEvent.updateFilterSelection(selections: $selections, callEvent: $callEvent)';
  }
}

/// @nodoc
abstract mixin class _$UpdateFilterSelectionCopyWith<$Res>
    implements $DownTicketsReportEventCopyWith<$Res> {
  factory _$UpdateFilterSelectionCopyWith(_UpdateFilterSelection value,
          $Res Function(_UpdateFilterSelection) _then) =
      __$UpdateFilterSelectionCopyWithImpl;
  @useResult
  $Res call({DownTicketFiltersSelection selections, bool callEvent});
}

/// @nodoc
class __$UpdateFilterSelectionCopyWithImpl<$Res>
    implements _$UpdateFilterSelectionCopyWith<$Res> {
  __$UpdateFilterSelectionCopyWithImpl(this._self, this._then);

  final _UpdateFilterSelection _self;
  final $Res Function(_UpdateFilterSelection) _then;

  /// Create a copy of DownTicketsReportEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? selections = null,
    Object? callEvent = null,
  }) {
    return _then(_UpdateFilterSelection(
      null == selections
          ? _self.selections
          : selections // ignore: cast_nullable_to_non_nullable
              as DownTicketFiltersSelection,
      callEvent: null == callEvent
          ? _self.callEvent
          : callEvent // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _ResetFilters implements DownTicketsReportEvent {
  const _ResetFilters();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _ResetFilters);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'DownTicketsReportEvent.resetFilters()';
  }
}

/// @nodoc

class _ResetPagination implements DownTicketsReportEvent {
  const _ResetPagination();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _ResetPagination);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'DownTicketsReportEvent.resetPagination()';
  }
}

/// @nodoc

class _ToggleAdvanceSearch implements DownTicketsReportEvent {
  const _ToggleAdvanceSearch(this.value);

  final bool value;

  /// Create a copy of DownTicketsReportEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ToggleAdvanceSearchCopyWith<_ToggleAdvanceSearch> get copyWith =>
      __$ToggleAdvanceSearchCopyWithImpl<_ToggleAdvanceSearch>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ToggleAdvanceSearch &&
            (identical(other.value, value) || other.value == value));
  }

  @override
  int get hashCode => Object.hash(runtimeType, value);

  @override
  String toString() {
    return 'DownTicketsReportEvent.toggleAdvanceSearch(value: $value)';
  }
}

/// @nodoc
abstract mixin class _$ToggleAdvanceSearchCopyWith<$Res>
    implements $DownTicketsReportEventCopyWith<$Res> {
  factory _$ToggleAdvanceSearchCopyWith(_ToggleAdvanceSearch value,
          $Res Function(_ToggleAdvanceSearch) _then) =
      __$ToggleAdvanceSearchCopyWithImpl;
  @useResult
  $Res call({bool value});
}

/// @nodoc
class __$ToggleAdvanceSearchCopyWithImpl<$Res>
    implements _$ToggleAdvanceSearchCopyWith<$Res> {
  __$ToggleAdvanceSearchCopyWithImpl(this._self, this._then);

  final _ToggleAdvanceSearch _self;
  final $Res Function(_ToggleAdvanceSearch) _then;

  /// Create a copy of DownTicketsReportEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? value = null,
  }) {
    return _then(_ToggleAdvanceSearch(
      null == value
          ? _self.value
          : value // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _SearchData implements DownTicketsReportEvent {
  const _SearchData();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _SearchData);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'DownTicketsReportEvent.searchData()';
  }
}

/// @nodoc

class _ExportReport implements DownTicketsReportEvent {
  const _ExportReport(this.reportFormat);

  final ReportType reportFormat;

  /// Create a copy of DownTicketsReportEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ExportReportCopyWith<_ExportReport> get copyWith =>
      __$ExportReportCopyWithImpl<_ExportReport>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ExportReport &&
            (identical(other.reportFormat, reportFormat) ||
                other.reportFormat == reportFormat));
  }

  @override
  int get hashCode => Object.hash(runtimeType, reportFormat);

  @override
  String toString() {
    return 'DownTicketsReportEvent.exportReport(reportFormat: $reportFormat)';
  }
}

/// @nodoc
abstract mixin class _$ExportReportCopyWith<$Res>
    implements $DownTicketsReportEventCopyWith<$Res> {
  factory _$ExportReportCopyWith(
          _ExportReport value, $Res Function(_ExportReport) _then) =
      __$ExportReportCopyWithImpl;
  @useResult
  $Res call({ReportType reportFormat});
}

/// @nodoc
class __$ExportReportCopyWithImpl<$Res>
    implements _$ExportReportCopyWith<$Res> {
  __$ExportReportCopyWithImpl(this._self, this._then);

  final _ExportReport _self;
  final $Res Function(_ExportReport) _then;

  /// Create a copy of DownTicketsReportEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? reportFormat = null,
  }) {
    return _then(_ExportReport(
      null == reportFormat
          ? _self.reportFormat
          : reportFormat // ignore: cast_nullable_to_non_nullable
              as ReportType,
    ));
  }
}

/// @nodoc
mixin _$DownTicketsReportState {
  DownTicketFiltersSelection get downTicketFiltersSelection;
  DownTicketsFilter get filters;
  BlocStatus get filterStatus;
  BlocStatus get reportStatus;
  List<DownTicketReport> get reports;
  int? get totalReportCount;
  bool get isAdvanceSearchEnabled;
  BlocStatus get searchStatus;
  List<String> get searchList;
  BlocStatus get exportStatus;
  String? get exportFile;
  ReportType get reportType;

  /// Create a copy of DownTicketsReportState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DownTicketsReportStateCopyWith<DownTicketsReportState> get copyWith =>
      _$DownTicketsReportStateCopyWithImpl<DownTicketsReportState>(
          this as DownTicketsReportState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DownTicketsReportState &&
            (identical(other.downTicketFiltersSelection,
                    downTicketFiltersSelection) ||
                other.downTicketFiltersSelection ==
                    downTicketFiltersSelection) &&
            (identical(other.filters, filters) || other.filters == filters) &&
            (identical(other.filterStatus, filterStatus) ||
                other.filterStatus == filterStatus) &&
            (identical(other.reportStatus, reportStatus) ||
                other.reportStatus == reportStatus) &&
            const DeepCollectionEquality().equals(other.reports, reports) &&
            (identical(other.totalReportCount, totalReportCount) ||
                other.totalReportCount == totalReportCount) &&
            (identical(other.isAdvanceSearchEnabled, isAdvanceSearchEnabled) ||
                other.isAdvanceSearchEnabled == isAdvanceSearchEnabled) &&
            (identical(other.searchStatus, searchStatus) ||
                other.searchStatus == searchStatus) &&
            const DeepCollectionEquality()
                .equals(other.searchList, searchList) &&
            (identical(other.exportStatus, exportStatus) ||
                other.exportStatus == exportStatus) &&
            (identical(other.exportFile, exportFile) ||
                other.exportFile == exportFile) &&
            (identical(other.reportType, reportType) ||
                other.reportType == reportType));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      downTicketFiltersSelection,
      filters,
      filterStatus,
      reportStatus,
      const DeepCollectionEquality().hash(reports),
      totalReportCount,
      isAdvanceSearchEnabled,
      searchStatus,
      const DeepCollectionEquality().hash(searchList),
      exportStatus,
      exportFile,
      reportType);

  @override
  String toString() {
    return 'DownTicketsReportState(downTicketFiltersSelection: $downTicketFiltersSelection, filters: $filters, filterStatus: $filterStatus, reportStatus: $reportStatus, reports: $reports, totalReportCount: $totalReportCount, isAdvanceSearchEnabled: $isAdvanceSearchEnabled, searchStatus: $searchStatus, searchList: $searchList, exportStatus: $exportStatus, exportFile: $exportFile, reportType: $reportType)';
  }
}

/// @nodoc
abstract mixin class $DownTicketsReportStateCopyWith<$Res> {
  factory $DownTicketsReportStateCopyWith(DownTicketsReportState value,
          $Res Function(DownTicketsReportState) _then) =
      _$DownTicketsReportStateCopyWithImpl;
  @useResult
  $Res call(
      {DownTicketFiltersSelection downTicketFiltersSelection,
      DownTicketsFilter filters,
      BlocStatus filterStatus,
      BlocStatus reportStatus,
      List<DownTicketReport> reports,
      int? totalReportCount,
      bool isAdvanceSearchEnabled,
      BlocStatus searchStatus,
      List<String> searchList,
      BlocStatus exportStatus,
      String? exportFile,
      ReportType reportType});
}

/// @nodoc
class _$DownTicketsReportStateCopyWithImpl<$Res>
    implements $DownTicketsReportStateCopyWith<$Res> {
  _$DownTicketsReportStateCopyWithImpl(this._self, this._then);

  final DownTicketsReportState _self;
  final $Res Function(DownTicketsReportState) _then;

  /// Create a copy of DownTicketsReportState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? downTicketFiltersSelection = null,
    Object? filters = null,
    Object? filterStatus = null,
    Object? reportStatus = null,
    Object? reports = null,
    Object? totalReportCount = freezed,
    Object? isAdvanceSearchEnabled = null,
    Object? searchStatus = null,
    Object? searchList = null,
    Object? exportStatus = null,
    Object? exportFile = freezed,
    Object? reportType = null,
  }) {
    return _then(_self.copyWith(
      downTicketFiltersSelection: null == downTicketFiltersSelection
          ? _self.downTicketFiltersSelection
          : downTicketFiltersSelection // ignore: cast_nullable_to_non_nullable
              as DownTicketFiltersSelection,
      filters: null == filters
          ? _self.filters
          : filters // ignore: cast_nullable_to_non_nullable
              as DownTicketsFilter,
      filterStatus: null == filterStatus
          ? _self.filterStatus
          : filterStatus // ignore: cast_nullable_to_non_nullable
              as BlocStatus,
      reportStatus: null == reportStatus
          ? _self.reportStatus
          : reportStatus // ignore: cast_nullable_to_non_nullable
              as BlocStatus,
      reports: null == reports
          ? _self.reports
          : reports // ignore: cast_nullable_to_non_nullable
              as List<DownTicketReport>,
      totalReportCount: freezed == totalReportCount
          ? _self.totalReportCount
          : totalReportCount // ignore: cast_nullable_to_non_nullable
              as int?,
      isAdvanceSearchEnabled: null == isAdvanceSearchEnabled
          ? _self.isAdvanceSearchEnabled
          : isAdvanceSearchEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      searchStatus: null == searchStatus
          ? _self.searchStatus
          : searchStatus // ignore: cast_nullable_to_non_nullable
              as BlocStatus,
      searchList: null == searchList
          ? _self.searchList
          : searchList // ignore: cast_nullable_to_non_nullable
              as List<String>,
      exportStatus: null == exportStatus
          ? _self.exportStatus
          : exportStatus // ignore: cast_nullable_to_non_nullable
              as BlocStatus,
      exportFile: freezed == exportFile
          ? _self.exportFile
          : exportFile // ignore: cast_nullable_to_non_nullable
              as String?,
      reportType: null == reportType
          ? _self.reportType
          : reportType // ignore: cast_nullable_to_non_nullable
              as ReportType,
    ));
  }
}

/// @nodoc

class _DownTicketsReportState implements DownTicketsReportState {
  const _DownTicketsReportState(
      {this.downTicketFiltersSelection = const DownTicketFiltersSelection(),
      this.filters = const DownTicketsFilter(),
      this.filterStatus = BlocStatus.initial,
      this.reportStatus = BlocStatus.initial,
      final List<DownTicketReport> reports = const [],
      this.totalReportCount = null,
      this.isAdvanceSearchEnabled = false,
      this.searchStatus = BlocStatus.initial,
      final List<String> searchList = const [],
      this.exportStatus = BlocStatus.initial,
      this.exportFile = null,
      this.reportType = ReportType.excel})
      : _reports = reports,
        _searchList = searchList;

  @override
  @JsonKey()
  final DownTicketFiltersSelection downTicketFiltersSelection;
  @override
  @JsonKey()
  final DownTicketsFilter filters;
  @override
  @JsonKey()
  final BlocStatus filterStatus;
  @override
  @JsonKey()
  final BlocStatus reportStatus;
  final List<DownTicketReport> _reports;
  @override
  @JsonKey()
  List<DownTicketReport> get reports {
    if (_reports is EqualUnmodifiableListView) return _reports;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_reports);
  }

  @override
  @JsonKey()
  final int? totalReportCount;
  @override
  @JsonKey()
  final bool isAdvanceSearchEnabled;
  @override
  @JsonKey()
  final BlocStatus searchStatus;
  final List<String> _searchList;
  @override
  @JsonKey()
  List<String> get searchList {
    if (_searchList is EqualUnmodifiableListView) return _searchList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_searchList);
  }

  @override
  @JsonKey()
  final BlocStatus exportStatus;
  @override
  @JsonKey()
  final String? exportFile;
  @override
  @JsonKey()
  final ReportType reportType;

  /// Create a copy of DownTicketsReportState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DownTicketsReportStateCopyWith<_DownTicketsReportState> get copyWith =>
      __$DownTicketsReportStateCopyWithImpl<_DownTicketsReportState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _DownTicketsReportState &&
            (identical(other.downTicketFiltersSelection,
                    downTicketFiltersSelection) ||
                other.downTicketFiltersSelection ==
                    downTicketFiltersSelection) &&
            (identical(other.filters, filters) || other.filters == filters) &&
            (identical(other.filterStatus, filterStatus) ||
                other.filterStatus == filterStatus) &&
            (identical(other.reportStatus, reportStatus) ||
                other.reportStatus == reportStatus) &&
            const DeepCollectionEquality().equals(other._reports, _reports) &&
            (identical(other.totalReportCount, totalReportCount) ||
                other.totalReportCount == totalReportCount) &&
            (identical(other.isAdvanceSearchEnabled, isAdvanceSearchEnabled) ||
                other.isAdvanceSearchEnabled == isAdvanceSearchEnabled) &&
            (identical(other.searchStatus, searchStatus) ||
                other.searchStatus == searchStatus) &&
            const DeepCollectionEquality()
                .equals(other._searchList, _searchList) &&
            (identical(other.exportStatus, exportStatus) ||
                other.exportStatus == exportStatus) &&
            (identical(other.exportFile, exportFile) ||
                other.exportFile == exportFile) &&
            (identical(other.reportType, reportType) ||
                other.reportType == reportType));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      downTicketFiltersSelection,
      filters,
      filterStatus,
      reportStatus,
      const DeepCollectionEquality().hash(_reports),
      totalReportCount,
      isAdvanceSearchEnabled,
      searchStatus,
      const DeepCollectionEquality().hash(_searchList),
      exportStatus,
      exportFile,
      reportType);

  @override
  String toString() {
    return 'DownTicketsReportState(downTicketFiltersSelection: $downTicketFiltersSelection, filters: $filters, filterStatus: $filterStatus, reportStatus: $reportStatus, reports: $reports, totalReportCount: $totalReportCount, isAdvanceSearchEnabled: $isAdvanceSearchEnabled, searchStatus: $searchStatus, searchList: $searchList, exportStatus: $exportStatus, exportFile: $exportFile, reportType: $reportType)';
  }
}

/// @nodoc
abstract mixin class _$DownTicketsReportStateCopyWith<$Res>
    implements $DownTicketsReportStateCopyWith<$Res> {
  factory _$DownTicketsReportStateCopyWith(_DownTicketsReportState value,
          $Res Function(_DownTicketsReportState) _then) =
      __$DownTicketsReportStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {DownTicketFiltersSelection downTicketFiltersSelection,
      DownTicketsFilter filters,
      BlocStatus filterStatus,
      BlocStatus reportStatus,
      List<DownTicketReport> reports,
      int? totalReportCount,
      bool isAdvanceSearchEnabled,
      BlocStatus searchStatus,
      List<String> searchList,
      BlocStatus exportStatus,
      String? exportFile,
      ReportType reportType});
}

/// @nodoc
class __$DownTicketsReportStateCopyWithImpl<$Res>
    implements _$DownTicketsReportStateCopyWith<$Res> {
  __$DownTicketsReportStateCopyWithImpl(this._self, this._then);

  final _DownTicketsReportState _self;
  final $Res Function(_DownTicketsReportState) _then;

  /// Create a copy of DownTicketsReportState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? downTicketFiltersSelection = null,
    Object? filters = null,
    Object? filterStatus = null,
    Object? reportStatus = null,
    Object? reports = null,
    Object? totalReportCount = freezed,
    Object? isAdvanceSearchEnabled = null,
    Object? searchStatus = null,
    Object? searchList = null,
    Object? exportStatus = null,
    Object? exportFile = freezed,
    Object? reportType = null,
  }) {
    return _then(_DownTicketsReportState(
      downTicketFiltersSelection: null == downTicketFiltersSelection
          ? _self.downTicketFiltersSelection
          : downTicketFiltersSelection // ignore: cast_nullable_to_non_nullable
              as DownTicketFiltersSelection,
      filters: null == filters
          ? _self.filters
          : filters // ignore: cast_nullable_to_non_nullable
              as DownTicketsFilter,
      filterStatus: null == filterStatus
          ? _self.filterStatus
          : filterStatus // ignore: cast_nullable_to_non_nullable
              as BlocStatus,
      reportStatus: null == reportStatus
          ? _self.reportStatus
          : reportStatus // ignore: cast_nullable_to_non_nullable
              as BlocStatus,
      reports: null == reports
          ? _self._reports
          : reports // ignore: cast_nullable_to_non_nullable
              as List<DownTicketReport>,
      totalReportCount: freezed == totalReportCount
          ? _self.totalReportCount
          : totalReportCount // ignore: cast_nullable_to_non_nullable
              as int?,
      isAdvanceSearchEnabled: null == isAdvanceSearchEnabled
          ? _self.isAdvanceSearchEnabled
          : isAdvanceSearchEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      searchStatus: null == searchStatus
          ? _self.searchStatus
          : searchStatus // ignore: cast_nullable_to_non_nullable
              as BlocStatus,
      searchList: null == searchList
          ? _self._searchList
          : searchList // ignore: cast_nullable_to_non_nullable
              as List<String>,
      exportStatus: null == exportStatus
          ? _self.exportStatus
          : exportStatus // ignore: cast_nullable_to_non_nullable
              as BlocStatus,
      exportFile: freezed == exportFile
          ? _self.exportFile
          : exportFile // ignore: cast_nullable_to_non_nullable
              as String?,
      reportType: null == reportType
          ? _self.reportType
          : reportType // ignore: cast_nullable_to_non_nullable
              as ReportType,
    ));
  }
}

// dart format on
