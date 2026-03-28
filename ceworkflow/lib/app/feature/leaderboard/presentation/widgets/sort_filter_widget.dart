import 'package:ceworkflow/app/data/exception_handler.dart';
import 'package:ceworkflow/app/feature/leaderboard/presentation/bloc/leaderboard_bloc.dart';
import 'package:ceworkflow/app/feature/leaderboard/presentation/bloc/leaderboard_event.dart';
import 'package:ceworkflow/app/feature/leaderboard/presentation/bloc/leaderboard_state.dart';
import 'package:ceworkflow/app/view/shared/loaders.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/feature/radio_button_wrapper/radio_button_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';

class SortFilterWidget extends StatelessWidget {
  SortFilterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return  BlocBuilder<LeaderBoardBloc, LeaderBoardState>(
        builder: (context, state) {
        if(state.filterStatus.isLoading)
        {
          return const SizedBox(height: 300,child: Center(child: SmallCircularLoader()));
        }
        return SizedBox(
          width: 100.w - (32 + 120),
          child: Column(
            children: state.loadFilterDataEntity!.sortDataList.map((item){
              return RadioButtonWrapper(
                title: item.sortData ?? "",
                  value: item.sortData,
                  groupValue: state.selectedSortFilter,
                  onTap: (value)
                  {
                    ExceptionHandler().exceptionLog(msg: "RadioButtonWrapper $value");
                    context.read<LeaderBoardBloc>().add(FilterSortChangeEvent(selectedSortFilter: value));
                  }
              );
            }).toList(),
          ),
        );
      }
    );
  }
}
