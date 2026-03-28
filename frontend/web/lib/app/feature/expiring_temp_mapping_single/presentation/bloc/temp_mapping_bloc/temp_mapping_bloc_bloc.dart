import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_framework/app/config/network/exception_handler.dart';
import 'package:flutter_framework/app/core/bloc_helpers/state_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:meta/meta.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/data/models/active_leaves_model.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/data/models/selected_filter_model.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/data/models/upcomming_leave_model.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/entities/active_leave_entity.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/entities/atm_mapped_entity.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/entities/filter_entity.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/entities/upcomming_leave_entity.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/usecases/active_leaves_usecase.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/usecases/get_filters_usecase.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/usecases/get_mapped_atm_usecase.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/usecases/upcomming_leaves_usecase.dart';

part 'temp_mapping_bloc_event.dart';
part 'temp_mapping_bloc_state.dart';

class TempMappingBloc extends Bloc<TempMappingBlocEvent, TempMappingState> {
  final UpcommingLeavesUsecase upcommingLeavesUsecase;
  final ActiveLeavesUsecase activeLeavesUsecase;
  final GetFiltersUsecase getFiltersUsecase;
  final GetMappedAtmUsecase getMappedAtmUsecase;

  TempMappingBloc({
    required this.upcommingLeavesUsecase,
    required this.activeLeavesUsecase,
    required this.getFiltersUsecase,
    required this.getMappedAtmUsecase,
  }) : super(const TempMappingState()) {
    on<GetFiltersEvent>(_onGetFiltersEvent);
    on<GetActiveLeavesEvent>(_onGetActiveLeavesEvent);
    on<GetUpcommingLeavesEvent>(_onGetUpcommingLeavesEvent);
    on<GetAtmMappingEvent>(_onGetAtmMappingEvent);
    on<ApplyFilterEvent>(_onApplyFilterEvent);
    on<SearchEvent>(_onSearchEvent);
  }

  FutureOr<void> _onGetFiltersEvent(GetFiltersEvent event, Emitter<TempMappingState> emit) async {
    try {
      emit.call(state.copyWith(filtersStatus: BlocStatus.loading));

      var response = await getFiltersUsecase.call(params: UseCaseRequestModel<String>(body: ''));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            filtersStatus: BlocStatus.error,
            filterEntity: null,
          ),
        ),
        (res) {
          emit.call(state.copyWith(
            filtersStatus: BlocStatus.success,
            filterEntity: res,
          ));
        },
      );
    } catch (e, st) {
      if (kDebugMode) {
        print(st);
      }
      state.copyWith(filtersStatus: BlocStatus.error, filterEntity: null);
    }
  }

  FutureOr<void> _onGetActiveLeavesEvent(GetActiveLeavesEvent event, Emitter<TempMappingState> emit) async {
    try {
      emit.call(state.copyWith(activeLeavesStatus: BlocStatus.loading));

      var response = await activeLeavesUsecase.call(params: UseCaseRequestModel<String>(body: ''));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            activeLeavesStatus: BlocStatus.error,
            activeLeaveEntity: null,
            filteredActiveLeaves: [],
          ),
        ),
        (res) {
          emit.call(state.copyWith(
            activeLeavesStatus: BlocStatus.success,
            activeLeaveEntity: res,
            filteredActiveLeaves: res.activeLeaves,
          ));
        },
      );
    } catch (e, st) {
      if (kDebugMode) {
        print(st);
      }
      state.copyWith(activeLeavesStatus: BlocStatus.error, activeLeaveEntity: null);
    }
  }

  FutureOr<void> _onGetUpcommingLeavesEvent(GetUpcommingLeavesEvent event, Emitter<TempMappingState> emit) async {
    try {
      emit.call(state.copyWith(upcommingLeavesStatus: BlocStatus.loading));

      var response = await upcommingLeavesUsecase.call(params: UseCaseRequestModel<String>(body: ''));

      response.fold(
        (fail) => emit.call(
          state.copyWith(upcommingLeavesStatus: BlocStatus.error, upcommingLeaveEntity: null, filteredUpcommingLeaves: []),
        ),
        (res) {
          emit.call(state.copyWith(
            upcommingLeavesStatus: BlocStatus.success,
            upcommingLeaveEntity: res,
            filteredUpcommingLeaves: res.ucommingLeaveModel,
          ));
        },
      );
    } catch (e, st) {
      if (kDebugMode) {
        print(st);
      }
      state.copyWith(upcommingLeavesStatus: BlocStatus.error, upcommingLeaveEntity: null);
    }
  }

  FutureOr<void> _onGetAtmMappingEvent(GetAtmMappingEvent event, Emitter<TempMappingState> emit) async {
    try {
      emit.call(state.copyWith(mappedAtmStatus: BlocStatus.loading));

      var response = await getMappedAtmUsecase.call(params: UseCaseRequestModel<String>(body: ''));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            mappedAtmStatus: BlocStatus.error,
            atmMappedEntity: null,
          ),
        ),
        (res) {
          emit.call(state.copyWith(
            mappedAtmStatus: BlocStatus.success,
            atmMappedEntity: res,
          ));
        },
      );
    } catch (e, st) {
      if (kDebugMode) {
        print(st);
      }
      state.copyWith(mappedAtmStatus: BlocStatus.error, atmMappedEntity: null);
    }
  }

  FutureOr<void> _onApplyFilterEvent(ApplyFilterEvent event, Emitter<TempMappingState> emit) {
    final now = DateTime.now();
    final todayStart = DateTime(now.year, now.month, now.day);
    final todayEnd = todayStart.add(const Duration(days: 1)).subtract(const Duration(seconds: 1));
    final weekStart = todayStart.subtract(Duration(days: now.weekday - 1));
    final weekEnd = weekStart.add(const Duration(days: 7)).subtract(const Duration(seconds: 1));

    if (event.isUpcomming) {
      emit(state.copyWith(
        upcommingLeavesStatus: BlocStatus.loading,
      ));

      final allLeaves = state.upcommingLeaveEntity?.ucommingLeaveModel ?? [];

      final filteredList = allLeaves.where((leave) {
        final filters = event.filters;

        // City filter
        final cityMatch = filters.selectedCity.contains('All Cities') ||
            filters.selectedCity.isEmpty ||
            filters.selectedCity.any((city) => leave.city.toLowerCase() == city.toLowerCase());

        // Area filter
        final areaMatch = filters.selectedArea.contains('All Areas') ||
            filters.selectedArea.isEmpty ||
            filters.selectedArea.any((area) => leave.area.toLowerCase() == area.toLowerCase());

        // Date filter
        final leaveStart = DateTime.parse(leave.leavePeriod.from);
        final leaveEnd = DateTime.parse(leave.leavePeriod.to);

        bool dateMatch = true;
        switch (filters.selectedLeaveDateRange) {
          case 1: // Today
            dateMatch = leaveStart.isBefore(todayEnd) && leaveEnd.isAfter(todayStart);
            break;
          case 2: // This Week
            dateMatch = leaveStart.isBefore(weekEnd) && leaveEnd.isAfter(weekStart);
            break;
          case 3: // Custom Date Range
            if (filters.startDate != null && filters.endDate != null) {
              final rangeStart = filters.startDate!;
              final rangeEnd = filters.endDate!;
              dateMatch = leaveStart.isBefore(rangeEnd) && leaveEnd.isAfter(rangeStart);
            }
            break;
          default: // 0 = All
            dateMatch = true;
        }

        return cityMatch && areaMatch && dateMatch;
      }).toList();

      emit(state.copyWith(
        filteredUpcommingLeaves: filteredList,
        upcommingLeavesStatus: BlocStatus.success,
        selectedFilterModelUpcoming: event.filters,
      ));
    } else {
      emit(state.copyWith(
        activeLeavesStatus: BlocStatus.loading,
      ));

      final allLeaves = state.activeLeaveEntity?.activeLeaves ?? [];

      final filteredList = allLeaves.where((leave) {
        final filters = event.filters;

        // City filter
        final cityMatch = filters.selectedCity.contains('All Cities') ||
            filters.selectedCity.isEmpty ||
            filters.selectedCity.any((city) => leave.city.toLowerCase() == city.toLowerCase());

        // Area filter
        final areaMatch = filters.selectedArea.contains('All Areas') ||
            filters.selectedArea.isEmpty ||
            filters.selectedArea.any((area) => leave.area.toLowerCase() == area.toLowerCase());

        // Date filter
        final leaveStart = DateTime.parse(leave.startDate);
        final leaveEnd = DateTime.parse(leave.endDate);

        bool dateMatch = true;
        switch (filters.selectedLeaveDateRange) {
          case 1: // Today
            dateMatch = leaveStart.isBefore(todayEnd) && leaveEnd.isAfter(todayStart);
            break;
          case 2: // This Week
            dateMatch = leaveStart.isBefore(weekEnd) && leaveEnd.isAfter(weekStart);
            break;
          case 3: // Custom Date Range
            if (filters.startDate != null && filters.endDate != null) {
              final rangeStart = filters.startDate!;
              final rangeEnd = filters.endDate!;
              dateMatch = leaveStart.isBefore(rangeEnd) && leaveEnd.isAfter(rangeStart);
            }
            break;
          default: // 0 = All
            dateMatch = true;
        }

        return cityMatch && areaMatch && dateMatch;
      }).toList();

      emit(state.copyWith(
        filteredActiveLeaves: filteredList,
        activeLeavesStatus: BlocStatus.success,
        selectedFilterModelActive: event.filters,
      ));
    }
  }

  void _onSearchEvent(SearchEvent event, Emitter<TempMappingState> emit) {
    if (event.isUpcomming) {
      emit(state.copyWith(
        upcommingLeavesStatus: BlocStatus.loading,
      ));
      if (event.query.trim().isEmpty) {
        emit(state.copyWith(
          filteredUpcommingLeaves: state.upcommingLeaveEntity?.ucommingLeaveModel ?? [],
          upcommingLeavesStatus: BlocStatus.success,
        ));
        return;
      } else {
        final lowerQuery = event.query.toLowerCase();
        final filteredUpcommingList = state.upcommingLeaveEntity?.ucommingLeaveModel.where((item) {
          return item.name.toLowerCase().contains(lowerQuery);
        }).toList();

        emit(state.copyWith(
          filteredUpcommingLeaves: filteredUpcommingList ?? [],
          upcommingLeavesStatus: BlocStatus.success,
        ));
      }
    } else {
      emit(state.copyWith(
        activeLeavesStatus: BlocStatus.loading,
      ));
      if (event.query.trim().isEmpty) {
        emit(state.copyWith(
          filteredActiveLeaves: state.activeLeaveEntity?.activeLeaves ?? [],
          activeLeavesStatus: BlocStatus.success,
        ));
        return;
      } else {
        final lowerQuery = event.query.toLowerCase();

        final filteredActiveList = state.activeLeaveEntity?.activeLeaves.where((item) {
          return item.name.toLowerCase().contains(lowerQuery);
        }).toList();

        emit(state.copyWith(
          filteredActiveLeaves: filteredActiveList ?? [],
          activeLeavesStatus: BlocStatus.success,
        ));
      }
    }
  }
}
