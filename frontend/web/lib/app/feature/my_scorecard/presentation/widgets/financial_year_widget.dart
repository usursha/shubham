import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/bloc_helpers/bloc_builder_wrapper.dart';
import 'package:gap/gap.dart';
import 'package:ops360/app/feature/my_scorecard/presentation/bloc/scorecard_filter/scorecard_filter_bloc.dart';
import 'package:ops360/app/feature/my_scorecard/presentation/bloc/scorecard_list/scorecard_list_bloc.dart';
import 'package:ops360/app/feature/my_scorecard/presentation/widgets/financial_year_widget_item.dart';

class FinancialYearWidget extends StatelessWidget {
  const FinancialYearWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilderWrapper<ScorecardFilterBloc, ScorecardFilterState>(
      onSuccess: (context, state) {
        var selectedYearId = context.read<ScorecardListBloc>().selectedYearId;
        return SizedBox(
          height: 71,
          child: ValueListenableBuilder(
              valueListenable: selectedYearId,
              builder: (context, value, child) {
                return ListView.separated(
                  separatorBuilder: (context, index) => const Gap(16),
                  scrollDirection: Axis.horizontal,
                  itemCount: state.scoreCardFilter!.financialYearSummaries.length,
                  itemBuilder: (context, index) {
                    var financialYearSummary = state.scoreCardFilter!.financialYearSummaries[index];

                    return FinancialYearWidgetItem(
                      isSelected: value == financialYearSummary.yearId,
                      totalReward: financialYearSummary.totalIncentiveAmount.toString(),
                      year: financialYearSummary.financialYear,
                      onTap: () {
                        if (selectedYearId.value != financialYearSummary.yearId) {
                          selectedYearId.value = financialYearSummary.yearId.toInt();

                          context.read<ScorecardListBloc>().add(const GetListEvent());
                        }
                      },
                    );
                  },
                );
              }),
        );
      },
    );
  }
}
