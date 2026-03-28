import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/bloc_helpers/bloc_builder_wrapper.dart';
import 'package:flutter_framework/app/core/enums/loader_size_enum.dart';
import 'package:flutter_framework/app/feature/title_value_wrapper/title_value_wrapper.dart';
import 'package:ops360/app/feature/my_scorecard/presentation/bloc/team_size/team_size_bloc.dart';
import 'package:ops360/commons/extensions/string_extensions.dart';

class TeamSizeWidget extends StatelessWidget {
  const TeamSizeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilderWrapper<TeamSizeBloc, TeamSizeState>(
        loaderSize: LoaderSize.small,
        onSuccess: (context, state) {
          return Row(
            spacing: 16,
            children: [
              TitleValueWrapper(
                  title: "Total CMs (Team) under SCM : ",
                  value: "${state.totalTeamMembers?.teamCount.nullOrEmptyToNA}"),
              TitleValueWrapper(
                  title: "Total CMs (All India) : ", value: "${state.totalTeamMembers?.totalCount.nullOrEmptyToNA}")
            ],
          );
        });
  }
}
