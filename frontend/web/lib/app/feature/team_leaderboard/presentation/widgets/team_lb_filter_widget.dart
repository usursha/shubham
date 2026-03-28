import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/feature/autocomplete_text_field_wrapper/autocomplete_text_field_wrapper.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/models/dropdown_model.dart';
import 'package:ops360/Common_Widgets/filter_widgets/filter_button.dart';
import 'package:ops360/app/feature/team_leaderboard/presentation/bloc/team_lb_filter/team_lb_filter_bloc.dart';
import 'package:ops360/app/feature/team_leaderboard/presentation/bloc/team_lb_list/team_lblist_bloc.dart';
import 'package:ops360/app/feature/team_leaderboard/presentation/widgets/team_lb_filter_dialog_widget.dart';

class TeamLbFilterWidget extends StatelessWidget {
  const TeamLbFilterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final teamLBListBloc = context.read<TeamLBListBloc>();

    return BlocBuilder<TeamLBListBloc, TeamLBListState>(
      bloc: teamLBListBloc,
      builder: (context, state) {
        var searchController = context.watch<TeamLBListBloc>().searchController;

        return Row(
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          spacing: 8,
          children: [
            FilterButtonWidget(
              filterCount: teamLBListBloc.filterVars.selectedFilterCount.value,
              onTap: () {
                showDialog(
                  context: context,
                  builder: (ctx) {
                    return AlertDialog(
                      contentPadding: EdgeInsets.zero,
                      backgroundColor: ColorWrapper.whiteColor,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      content: MultiBlocProvider(
                        providers: [
                          BlocProvider.value(
                            value: context.read<TeamLBListBloc>(),
                          ),
                          BlocProvider.value(
                            value: context.read<TeamLbFilterBloc>(),
                          ),
                        ],
                        child: TeamLbFilterDialogWidget(
                          filterVarsTemp: context.read<TeamLBListBloc>().filterVars.copyWith(),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
            AutocompleteTextFieldWrapper(
              items: state.teamLBList
                  .map((e) => DropdownModel(
                        value: e.userDisplayName,
                        title: e.userDisplayName,
                      ))
                  .toList(),
              controller: searchController,
              onFieldSubmitted: (String value) {
                context.read<TeamLBListBloc>().add(OnSearchEvent(search: value));
              },
              onChanged: (DropdownModel val) {
                searchController.text = val.value;
                context.read<TeamLBListBloc>().add(OnSearchEvent(search: val.value));
              },
            ),
          ],
        );
      },
    );
  }
}
