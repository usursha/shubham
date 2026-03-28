import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'dart:developer';
import 'package:flutter_framework/app/core/bloc_helpers/state_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/Utils/Constants/constants.dart';
import 'package:ops360/app/feature/team_leaderboard/data/models/seach_filter_model.dart';
import 'package:ops360/app/feature/team_leaderboard/domain/use_cases/team_lb_search_filter_uc.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'search_filter_event.dart';
part 'search_filter_state.dart';

class SearchFilterBloc extends Bloc<SearchFilterEvent, SearchFilterState> {
  final TeamLBSearchFilterUc teamLBSearchFilterUc;
  SearchFilterBloc({required this.teamLBSearchFilterUc}) : super(const SearchFilterState()) {
    on<GetSearchFilterItemsEvent>(_getSearchFilter);
  }

  final ValueNotifier<String?> selectedDateLocal = ValueNotifier(null);
  final ValueNotifier<String?> selectedCeLocal = ValueNotifier(null);
  void _getSearchFilter(
    GetSearchFilterItemsEvent event,
    Emitter<SearchFilterState> emit,
  ) async {
    log("getSearchFilterItems in cubit Called");
    try {
      emit.call(state.copyWith(status: BlocStatus.loading));
      var prefs = await SharedPreferences.getInstance();
      var userName = prefs.getString(UserDetails.userName) ?? '';

      var response = await teamLBSearchFilterUc.call(params: UseCaseRequestModel());

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            status: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) async {
          var all = CeList(srNo: 0, ceUserId: userName, fullName: 'All');
          res.ceList.insert(0, all);

          emit.call(state.copyWith(
            status: BlocStatus.success,
            searchFilter: res,
          ));
        },
      );
    } catch (e, st) {
      log("$st");
      log("Error getSearchFilterItems bloc: $e");
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }
}
