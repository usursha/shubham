import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/bloc_helpers/bloc_builder_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/feature/web_charts/mtd_uptime_chart/mtd_uptime_chart.dart';
import 'package:flutter_framework/app/feature/web_charts/ticket_raised_chart/ticket_raised_graph.dart';
import 'package:ops360/Common_Widgets/bar_chart_main_page.dart';
import 'package:ops360/Common_Widgets/machines_chart.dart';
import 'package:ops360/app/feature/index_of_atm/presentation/bloc/index_of_atm_charts/index_of_atm_charts_bloc.dart';
import 'package:ops360/commons/extensions/num_extensions.dart';
import 'package:ops360/commons/extensions/string_extensions.dart';

class IndexOfAtmChartsWidget extends StatelessWidget {
  const IndexOfAtmChartsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 210,
      child: Row(
        spacing: 16,
        children: [
          BlocBuilderWrapper<IndexOfAtmChartsBloc, IndexOfAtmChartsState>(
            customStatusExtractor: (state) => state.mtdUptimeStatus,
            buildWhen: (previous, current) => previous.mtdUptimeStatus != current.mtdUptimeStatus || previous.selectedBank != current.selectedBank,
            overrideBuild: (context, state) {
              print("onsucces called");
              return MtdUptimeGraphWidget(
                  isLoading: state.mtdUptimeStatus.isLoading || state.mtdUptimeStatus.isInitial,
                  lastUpdated: state.selectedBankModel?.dateTime ?? '',
                  showSlider: true,
                  dropdownItems: state.mtdUptime?.cmWiseBankList.map((e) => e.bankName).toList() ?? [],
                  selectedValue: state.selectedBank,
                  onDropdownChanged: (value) {
                    var selected = state.mtdUptime!.cmWiseBankList.firstWhere((e) => e.bankName == value);
                    context.read<IndexOfAtmChartsBloc>().add(OnUptimeBankSelectEvent(selected));
                    if (kDebugMode) {
                      print("selected ${selected.toJson()}");
                      print("selected Value $value");
                    }
                  },
                  sliderValue: state.selectedBankModel?.mtdUptime.toDouble() ?? 0,
                  mtdUptimeResponse: state.mtdUptime?.cmWiseBankList
                      .map((e) => MtdModel(bankName: e.bankName, mtdData: e.mtdUptime.toDouble(), lastUpdatedAt: e.dateTime))
                      .toList());
            },
          ),
          BlocBuilderWrapper<IndexOfAtmChartsBloc, IndexOfAtmChartsState>(
            customStatusExtractor: (state) => state.machineStatus,
            buildWhen: (previous, current) => previous.machineStatus != current.machineStatus,
            overrideBuild: (context, state) {
              return MachinesChartWidget(
                  isLoading: state.machineStatus.isLoading || state.machineStatus.isInitial,
                  isExpanded: true,
                  title: "Machines",
                  assignedCount: state.machines?.totalAtm ?? 0,
                  operationalCount: state.machines?.upAtm ?? 0,
                  downCount: state.machines?.downAtm ?? 0);
            },
          ),
          BlocBuilderWrapper<IndexOfAtmChartsBloc, IndexOfAtmChartsState>(
            buildWhen: (previous, current) => previous.ticketRaisedStatus != current.ticketRaisedStatus,
            customStatusExtractor: (state) => state.ticketRaisedStatus,
            overrideBuild: (context, state) {
              print("on success called indexOfAtmChartsBloc");
              return TicketRaisedGraph(
                  isLoading: state.ticketRaisedStatus.isLoading || state.ticketRaisedStatus.isInitial,
                  ticketList:
                      state.ticketRaisedList.map((e) => TicketDataModel(ticketType: e.title, ticketColor: e.color, ticketData: e.value)).toList());
            },
          ),
          BlocBuilderWrapper<IndexOfAtmChartsBloc, IndexOfAtmChartsState>(
            customStatusExtractor: (state) => state.targetMtdStatus,
            onSuccess: (context, state) {
              return BarChartMainPage1(
                monthSummary: state.targetMtdModel!.monthSummary,
                weeklySummaries: state.targetMtdModel!.weeklySummaries,
              );
            },
          ),
        ],
      ),
    );
  }
}
