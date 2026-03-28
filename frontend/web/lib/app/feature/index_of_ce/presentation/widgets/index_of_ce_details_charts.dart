import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/bloc_helpers/bloc_builder_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/feature/web_charts/mtd_uptime_chart/mtd_uptime_chart.dart';
import 'package:ops360/Common_Widgets/machines_chart.dart';
import 'package:ops360/app/feature/index_of_ce/presentation/bloc/ce_details/ce_details_chart/ce_details_chart_bloc.dart';

import 'ce_details_txn_summary_chart.dart';

class IndexOfCEChartsWidget extends StatelessWidget {
  const IndexOfCEChartsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 210,
      child: Row(
        spacing: 16,
        children: [
          BlocBuilderWrapper<CEDetailsChartBloc, CEDetailsChartState>(
            customStatusExtractor: (state) => state.bankWiseMTDUptimeStatus,
            buildWhen: (previous, current) =>
                previous.bankWiseMTDUptimeStatus != current.bankWiseMTDUptimeStatus || previous.selectedBank != current.selectedBank,
            overrideBuild: (context, state) {
              print("onsucces called");
              return MtdUptimeGraphWidget(
                  isLoading: state.bankWiseMTDUptimeStatus.isLoading || state.bankWiseMTDUptimeStatus.isInitial,
                  lastUpdated: state.selectedBank?.dateTime ?? '',
                  showSlider: true,
                  dropdownItems: state.ceMtdUptime?.ceWiseBankList.map((e) => e.bankName).toList() ?? [],
                  selectedValue: state.selectedBank?.bankName,
                  onDropdownChanged: (value) {
                    var selected = state.ceMtdUptime?.ceWiseBankList.firstWhere((e) => e.bankName == value);
                    if (selected == null) return;
                    context.read<CEDetailsChartBloc>().add(SelectBank(selected));
                    // if (kDebugMode) {
                    //   print("selected ${selected.toJson()}");
                    //   print("selected Value $value");
                    // }
                  },
                  sliderValue: state.selectedBank?.mtdUptime.toDouble() ?? 0,
                  mtdUptimeResponse: state.ceMtdUptime?.ceWiseBankList
                      .map((e) => MtdModel(bankName: e.bankName, mtdData: e.mtdUptime.toDouble(), lastUpdatedAt: e.dateTime))
                      .toList());
            },
          ),
          BlocBuilderWrapper<CEDetailsChartBloc, CEDetailsChartState>(
            customStatusExtractor: (state) => state.machineDownUpCountStatus,
            buildWhen: (previous, current) => previous.machineDownUpCountStatus != current.machineDownUpCountStatus,
            overrideBuild: (context, state) {
              return MachinesChartWidget(
                  isLoading: state.machineDownUpCountStatus.isLoading || state.machineDownUpCountStatus.isInitial,
                  isExpanded: true,
                  title: "Machines",
                  assignedCount: state.ceUpDownCount?.totalAtm ?? 0,
                  operationalCount: state.ceUpDownCount?.upAtm ?? 0,
                  downCount: state.ceUpDownCount?.downAtm ?? 0);
            },
          ),
          BlocBuilderWrapper<CEDetailsChartBloc, CEDetailsChartState>(
            buildWhen: (previous, current) => previous.txnSummaryStatus != current.txnSummaryStatus,
            customStatusExtractor: (state) => state.txnSummaryStatus,
            overrideBuild: (context, state) {
              return CEDetailsBarChartMainPage(
                monthSummary: state.ceatmTransactionSummary?.monthSummary,
                weeklySummaries: state.ceatmTransactionSummary?.weeklySummaries,
              );
            },
          ),
        ],
      ),
    );
  }
}
