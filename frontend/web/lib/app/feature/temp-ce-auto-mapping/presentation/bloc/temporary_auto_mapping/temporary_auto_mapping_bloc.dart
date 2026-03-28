import 'dart:math';

import 'package:collection/collection.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/models/dropdown_with_count_model.dart';
import 'package:ops360/app/feature/ce_wise_report/data/models/ce_wise_report_export_request_model.dart';

import '../../../../../../Data/Local/shared_preference.dart';
import '../../../domain/entities/temporary_auto_mapping_atm.dart';
import '../../../domain/entities/temporary_auto_mapping_ce.dart';
import '../../../domain/entities/temporary_auto_mapping_filters.dart';
import '../../../domain/entities/temporary_auto_mapping_on_leave_ce.dart';
import '../../../domain/usecases/get_atms_for_temporary_auto_mapping_uc.dart';
import '../../../domain/usecases/get_ces_for_temporary_auto_mapping_uc.dart';
import '../../../domain/usecases/get_filters_for_temporary_auto_mapping_uc.dart';
import '../../../domain/usecases/get_on_leave_ce_details_for_temporary_auto_mapping_uc.dart';
import '../../../domain/usecases/submit_ces_for_temporary_auto_mapping_uc.dart';
import '../../widgets/temporary_auto_mapping_ce_sort_widget.dart';
import '../model/temprary_auto_mapping_filter_selections.dart';

part 'temporary_auto_mapping_event.dart';
part 'temporary_auto_mapping_state.dart';

class TemporaryAutoMappingBloc extends Bloc<TemporaryAutoMappingEvent, TemporaryAutoMappingState> {
  final GetOnLeaveCEDetailsForTemporaryAutoMappingUc _getOnLeaveCEDetailsUc;
  final GetFiltersForTemporaryAutoMappingUc _getFiltersForTemporaryAutoMappingUc;
  final GetATMsForTemporaryAutoMappingUc _getATMsForTemporaryAutoMappingUc;
  final GetCEsForTemporaryAutoMappingUc _getCEsForTemporaryAutoMappingUc;
  final SubmitCEsForTemporaryAutoMappingUc _submitCEsForTemporaryAutoMappingUc;

  TemporaryAutoMappingBloc({
    required GetOnLeaveCEDetailsForTemporaryAutoMappingUc getOnLeaveCEDetailsUc,
    required GetFiltersForTemporaryAutoMappingUc getFiltersForTemporaryAutoMappingUc,
    required GetATMsForTemporaryAutoMappingUc getATMsForTemporaryAutoMappingUc,
    required GetCEsForTemporaryAutoMappingUc getCEsForTemporaryAutoMappingUc,
    required SubmitCEsForTemporaryAutoMappingUc submitCEsForTemporaryAutoMappingUc,
  })  : _getOnLeaveCEDetailsUc = getOnLeaveCEDetailsUc,
        _getFiltersForTemporaryAutoMappingUc = getFiltersForTemporaryAutoMappingUc,
        _getATMsForTemporaryAutoMappingUc = getATMsForTemporaryAutoMappingUc,
        _getCEsForTemporaryAutoMappingUc = getCEsForTemporaryAutoMappingUc,
        _submitCEsForTemporaryAutoMappingUc = submitCEsForTemporaryAutoMappingUc,
        super(const TemporaryAutoMappingState()) {
    on<GetOnLeaveCEDetailsEvent>(_onGetOnLeaveCEDetails);
    on<GetFiltersEvent>(_onGetFilters);
    on<GetATMsEvent>(_onGetATMs);
    on<GetCEsEvent>(_onGetCEs);
    on<SubmitCEMappingEvent>(_onSubmitCEMapping);
    on<UpdateSelectedFiltersEvent>(_onUpdateSelectedFilters);
    on<ResetMappingEvent>(_onResetMapping);
    on<GetFilteredAndPaginatedATMsEvent>(_onGetFilteredATMs);
    on<UpdateTemporaryAutoMappingCESortOption>(_onUpdateTemporaryAutoMappingCESortOption);
    on<UpdateTemporaryAutoMappingCEATMSelection>(_onUpdateTemporaryAutoMappingCEATMSelection);
    on<UpdateCEListAfterMappingEvent>(_onUpdateCEListAfterMapping);
  }

  Future<void> _onGetOnLeaveCEDetails(
    GetOnLeaveCEDetailsEvent event,
    Emitter<TemporaryAutoMappingState> emit,
  ) async {
    emit(state.copyWith(onLeaveCELoadingStatus: BlocStatus.loading));

    final result = await _getOnLeaveCEDetailsUc.call(params: event.requestModel);

    result.fold(
      (failure) => emit(state.copyWith(
        onLeaveCELoadingStatus: BlocStatus.error,
        errorMessage: failure.message,
      )),
      (onLeaveCE) => emit(state.copyWith(
        onLeaveCELoadingStatus: BlocStatus.success,
        onLeaveCE: onLeaveCE.copyWith(mappedAtm: onLeaveCE.totalAtms),
        errorMessage: null,
      )),
    );
  }

  Future<void> _onGetFilters(
    GetFiltersEvent event,
    Emitter<TemporaryAutoMappingState> emit,
  ) async {
    emit(state.copyWith(filtersLoadingStatus: BlocStatus.loading));

    final result = await _getFiltersForTemporaryAutoMappingUc.call(params: event.requestModel);

    result.fold(
      (failure) => emit(state.copyWith(
        filtersLoadingStatus: BlocStatus.error,
        errorMessage: failure.message,
      )),
      (filters) => emit(state.copyWith(
        filtersLoadingStatus: BlocStatus.success,
        filters: filters,
        errorMessage: null,
      )),
    );
  }

  Future<void> _onGetATMs(
    GetATMsEvent event,
    Emitter<TemporaryAutoMappingState> emit,
  ) async {
    emit(state.copyWith(atmsLoadingStatus: BlocStatus.loading));

    final result = await _getATMsForTemporaryAutoMappingUc.call(params: event.requestModel);

    result.fold(
        (failure) => emit(state.copyWith(
              atmsLoadingStatus: BlocStatus.error,
              errorMessage: failure.message,
            )), (atms) {
      emit(state.copyWith(
        atmsLoadingStatus: BlocStatus.success,
        atms: atms,
        errorMessage: null,
      ));
      add(const GetFilteredAndPaginatedATMsEvent());
    });
  }

  Future<void> _onGetCEs(
    GetCEsEvent event,
    Emitter<TemporaryAutoMappingState> emit,
  ) async {
    emit(state.copyWith(cesLoadingStatus: BlocStatus.loading));

    final ceUserName = await SharedPrefUtils.getString('userName');
    final result = await _getCEsForTemporaryAutoMappingUc.call(
        params: UseCaseRequestModel(body: {"cm_user_id": ceUserName, "excluded_ce_user_id": event.userId}));

    result.fold(
      (failure) => emit(state.copyWith(
        cesLoadingStatus: BlocStatus.error,
        errorMessage: failure.message,
      )),
      (ces) {
        print('RESPONSE getCEsForTemporaryCEAutoMapping: $ces');
        emit(state.copyWith(
          cesLoadingStatus: BlocStatus.success,
          availableCEs: ces,
          errorMessage: null,
        ));
      },
    );
  }

  Future<void> _onSubmitCEMapping(
    SubmitCEMappingEvent event,
    Emitter<TemporaryAutoMappingState> emit,
  ) async {
    emit(state.copyWith(submitStatus: BlocStatus.loading));

    final result = await _submitCEsForTemporaryAutoMappingUc.call(params: event.requestModel);

    result.fold(
      (failure) => emit(state.copyWith(
        submitStatus: BlocStatus.error,
        errorMessage: failure.message,
      )),
      (mappingId) => emit(state.copyWith(
        submitStatus: BlocStatus.success,
        mappingId: mappingId,
        errorMessage: null,
      )),
    );
  }

  void _onUpdateSelectedFilters(
    UpdateSelectedFiltersEvent event,
    Emitter<TemporaryAutoMappingState> emit,
  ) {
    emit(state.copyWith(
      filterSelections: event.filterSelections,
    ));
  }

  void _onResetMapping(
    ResetMappingEvent event,
    Emitter<TemporaryAutoMappingState> emit,
  ) {
    try {
      final currentATMs = state.atms;

      // Early return if no ATMs exist
      if (currentATMs == null || currentATMs.isEmpty) {
        print('No ATMs available to reset');
        return;
      }

      // Check if any ATMs actually need resetting (optimization)
      final needsReset = currentATMs.any((atm) => atm.status != true);
      if (!needsReset) {
        emit(state.copyWith(filterSelections: TemporaryAutoMappingFilterSelections.initial()));
        add(const GetFilteredAndPaginatedATMsEvent());
        print('All ATMs already have status = true, skipping reset');
        return;
      }

      // Create new ATM objects with status = true (immutable update)
      final updatedATMs = currentATMs.map((atm) {
        return atm.status == true ? atm : atm.copyWith(status: true);
      }).toList();

      // Emit updated state
      emit(state.copyWith(atms: updatedATMs, filteredATMs: updatedATMs, filterSelections: TemporaryAutoMappingFilterSelections.initial()));

      // Trigger refresh after state update
      add(const GetFilteredAndPaginatedATMsEvent());

      print('Successfully reset ${updatedATMs.length} ATMs mapping status');
    } catch (e, stackTrace) {
      print('Error resetting mapping: $e');
      print('Stack trace: $stackTrace');
    }
  }

  void _onGetFilteredATMs(
    GetFilteredAndPaginatedATMsEvent event,
    Emitter<TemporaryAutoMappingState> emit,
  ) {
    if (state.atms == null || state.filters == null || state.atms!.isEmpty) {
      emit(state.copyWith(
        errorMessage: "ATMs or Filters are not loaded yet.",
      ));
      return;
    }

    final atms = state.atms!;
    final filterSelections = state.filterSelections;
    List<TemporaryAutoMappingATM> filteredATMs = List.from(atms);

    if (filterSelections.selectedBankFilters.isNotEmpty) {
      final selectedBankNames = filterSelections.selectedBankFilters.map((bank) => bank.label).toList();

      filteredATMs = filteredATMs.where((atm) {
        return selectedBankNames.contains(atm.bankName);
      }).toList();
    }

    if (filterSelections.selectedCityFilters.isNotEmpty) {
      final selectedCityNames = filterSelections.selectedCityFilters.map((city) => city.label).toList();

      if (!selectedCityNames.contains("All Cities")) {
        filteredATMs = filteredATMs.where((atm) {
          return atm.city != null && selectedCityNames.contains(atm.city);
        }).toList();
      }
    }

    if (filterSelections.searchQuery != null && filterSelections.searchQuery!.isNotEmpty) {
      final query = filterSelections.searchQuery!.toLowerCase();

      filteredATMs = filteredATMs.where((atm) {
        return atm.atmCode.toLowerCase().contains(query);
      }).toList();
    }

    if (filterSelections.selectedCE != null && filterSelections.selectedCE!.id != "All") {
      filteredATMs = filteredATMs.where((atm) => atm.newCeUserName == filterSelections.selectedCE!.id).toList();
    }

    final totalRecords = state.filteredATMs?.length;
    final updatedFilterSelections = state.filterSelections.copyWith(
      totalRecords: totalRecords,
    );
    print('Filtered ATMs count: ${filteredATMs.length}, Total Records: ${totalRecords}');

    emit(state.copyWith(
      filteredATMs: filteredATMs,
      filterSelections: updatedFilterSelections,
      errorMessage: null,
    ));
  }

  List<TemporaryAutoMappingCESortOption> get getCESortList {
    if (state.atms?.isEmpty ?? true) {
      return [];
    }
    List<TemporaryAutoMappingCESortOption> ces = <TemporaryAutoMappingCESortOption>[];

    ces = groupBy(state.atms!, (item) => item.newCeUserName)
        .entries
        .map((entry) => TemporaryAutoMappingCESortOption(
              userName: entry.key,
              fullName: entry.value.first.fullName,
              mappedCount: entry.value.length,
              assignedATMs: entry.value.map((e) => e.atmCode).toList(),
              assignedColor: ColorWrapper.chartColors[Random().nextInt(ColorWrapper.chartColors.length)],
            ))
        .toList();
    ces.insert(
      0,
      TemporaryAutoMappingCESortOption(
          userName: "All",
          fullName: 'All',
          mappedCount: state.atms?.length ?? 0,
          assignedATMs: state.atms?.map((e) => e.atmCode).toList() ?? [],
          assignedColor: ColorWrapper.activeBackgroundColor),
    );
    return ces;
  }

  List<TemporaryAutoMappingCESortOption> get getCEsForPreview {
    if (state.atms?.isEmpty ?? true) {
      return [];
    }
    List<TemporaryAutoMappingCESortOption> ces = <TemporaryAutoMappingCESortOption>[];
    ces = groupBy(state.atms!.where((atm) => atm.status), (item) => item.newCeUserName)
        .entries
        .map((entry) => TemporaryAutoMappingCESortOption(
              userName: entry.key,
              fullName: entry.value.first.fullName,
              mappedCount: entry.value.length,
              assignedATMs: entry.value.map((e) => e.atmCode).toList(),
              assignedColor: ColorWrapper.chartColors[Random().nextInt(ColorWrapper.chartColors.length)],
            ))
        .toList();
    return ces;
  }

  List<Color> get getChartColorsForCE {
    final colors = ColorWrapper.getChartColorsForLength(getCEsForPreview.length);
    return colors;
  }

  void _onUpdateTemporaryAutoMappingCESortOption(
    UpdateTemporaryAutoMappingCESortOption event,
    Emitter<TemporaryAutoMappingState> emit,
  ) {
    print('onupdate selction bloc : ${event.value}');
    final updatedFilterSelections = state.filterSelections.copyWith(
      selectedCE: event.value,
      pageNumber: 1,
      pageSize: 10,
    );

    emit(state.copyWith(
      filterSelections: updatedFilterSelections,
    ));
    add(const GetFilteredAndPaginatedATMsEvent());
  }

  void _onUpdateTemporaryAutoMappingCEATMSelection(
    UpdateTemporaryAutoMappingCEATMSelection event,
    Emitter<TemporaryAutoMappingState> emit,
  ) {
    try {
      final currentATMs = state.atms;

      if (currentATMs == null || currentATMs.isEmpty) {
        return;
      }

      final atmMap = {for (var atm in currentATMs) atm.atmCode: atm};

      if (!atmMap.containsKey(event.value.atmCode)) {
        print('ATM with ID ${event.value.atmCode} not found');
        return;
      }

      if (atmMap[event.value.atmCode] == event.value) {
        return;
      }

      atmMap[event.value.atmCode] = event.value;
      final updatedATMs = atmMap.values.toList();

      emit(state.copyWith(
        atms: updatedATMs,
      ));
      add(const GetFilteredAndPaginatedATMsEvent());
    } catch (e, stackTrace) {
      print('Error updating ATM selection: $e');
      print('Stack trace: $stackTrace');
    }
  }

  void _onUpdateCEListAfterMapping(
    UpdateCEListAfterMappingEvent event,
    Emitter<TemporaryAutoMappingState> emit,
  ) {
    try {
      final currentCEList = state.availableCEs ?? [];

      if (currentCEList.isEmpty) {
        print('No CE available to update');
        return;
      }

      final updatedCEList = currentCEList.map((ce) {
        if (ce.ceUserId != event.userName) {
          return ce;
        }

        if (event.status) {
          if (ce.remaining <= 0) {
            print('CE ${event.userName} has no remaining capacity');
            return ce;
          }
          return ce.copyWith(
            mappedAtm: ce.mappedAtm + 1,
            remaining: ce.remaining - 1,
          );
        } else {
          if (ce.mappedAtm <= 0) {
            print('CE ${event.userName} has no ATMs to unassign');
            return ce;
          }
          return ce.copyWith(
            mappedAtm: ce.mappedAtm - 1,
            remaining: ce.remaining + 1,
          );
        }
      }).toList();

      final onleaveCe = state.onLeaveCE;
      if (onleaveCe != null) {
        final updatedOnLeaveCE =
            event.status ? onleaveCe.copyWith(mappedAtm: onleaveCe.mappedAtm + 1) : onleaveCe.copyWith(mappedAtm: onleaveCe.mappedAtm - 1);
        emit(state.copyWith(availableCEs: updatedCEList, onLeaveCE: updatedOnLeaveCE));
      } else {
        emit(state.copyWith(availableCEs: updatedCEList));
      }
    } catch (e, stackTrace) {
      print('Error updating CE list after mapping: $e');
      print('Stack trace: $stackTrace');
    }
  }
}
