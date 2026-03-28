import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/bloc_helpers/bloc_builder_wrapper.dart';
import 'package:flutter_framework/app/feature/data_table_wrapper/data_table_wrapper.dart';
import 'package:ops360/Common_Widgets/data_table_widgets/data_table_column_item.dart';
import 'package:ops360/Common_Widgets/data_table_widgets/data_table_row_items.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';
import 'package:ops360/app/feature/index_of_atm/presentation/bloc/index_of_atm/index_of_atm_bloc.dart';
import 'package:ops360/app/feature/index_of_atm/presentation/widgets/data_table_child_widget.dart';
import 'package:ops360/app/feature/index_of_atm/presentation/widgets/data_table_header_widget.dart';
import 'package:ops360/app/feature/leader_board/presentation/widgets/no_results_widget.dart';
import 'package:ops360/commons/extensions/int_extension.dart';
import 'package:ops360/commons/extensions/string_extensions.dart';
import 'package:sized_context/sized_context.dart';

class IndexOfAtmTable extends StatefulWidget {
  const IndexOfAtmTable({super.key});

  @override
  State<IndexOfAtmTable> createState() => _IndexOfAtmTableState();
}

class _IndexOfAtmTableState extends State<IndexOfAtmTable> {
  final ScrollController horizontalScrollController = ScrollController(initialScrollOffset: -1, keepScrollOffset: true);

  final ScrollController verticalScrollController = ScrollController(initialScrollOffset: -1, keepScrollOffset: true);

  @override
  Widget build(BuildContext context) {
    print("Screen size ${context.mq.size.width} : ${MediaQuery.of(context).size.width}");
    return BlocBuilderWrapper<IndexOfAtmBloc, IndexOfAtmState>(
      onSuccess: (context, state) {
        print("perPage Records = ${state.perPageRecords} ");
        if (state.IOAPaginatedList!.data.isEmpty) {
          return Center(child: ConstrainedBox(constraints: const BoxConstraints(minHeight: 465), child: const NoResultsWidget()));
        }

        return DataTableWrapper(
          context: context,
          currentPage: state.currentPage,
          totalRecords: state.IOAPaginatedList!.pagination.totalRecords,
          perPageRecords: state.perPageRecords,
          onPerPageChange: (perPage) {
            context.read<IndexOfAtmBloc>().add(UpdatePageSizeEvent(perPage));
            context.read<IndexOfAtmBloc>().add(const GetIndexOfATMListEvent());
          },
          onChange: (int pageIndex) {
            print("pageIndex $pageIndex");
            context.read<IndexOfAtmBloc>().add(PageChangeEvent(pageIndex));
            context.read<IndexOfAtmBloc>().add(const GetIndexOfATMListEvent());
          },
          width: context.mq.size.width,
          columns: [
            DataColumnWrapper(
                child: const DataTableColumnItem(
              "ATM ID",
            )),
            DataColumnWrapper(child: const DataTableColumnItem("Bank")),
            DataColumnWrapper(child: const DataTableColumnItem("Grade"), colSpan: 1),
            DataColumnWrapper(
                child: const DataTableColumnItem(
                  "Address",
                  maxLines: 2,
                ),
                colSpan: 3),
            DataColumnWrapper(
                child: const DataTableColumnItem(
              "Machine\nStatus",
            )),
            DataColumnWrapper(child: const DataTableColumnItem("Open Tickets")),
            DataColumnWrapper(
                child: const DataTableColumnItem(
              "Uptime\nStatus",
            )),
            DataColumnWrapper(
                child: const DataTableColumnItem(
              "MTD\nUptime",
            )),
            DataColumnWrapper(
                child: const DataTableColumnItem(
              "MTD Txn.\nPerformance",
            )),
            DataColumnWrapper(
                child: const DataTableColumnItem(
              "Uptime\nTrend",
            )),
            DataColumnWrapper(
                child: const DataTableColumnItem(
                  "Transaction\nTrend",
                  maxLines: 2,
                ),
                colSpan: 2),
            DataColumnWrapper(
                child: const DataTableColumnItem(
                  "Name of\nChannel Executive",
                  maxLines: 2,
                ),
                colSpan: 2),
            DataColumnWrapper(
                child: const DataTableColumnItem(
                  "Name of Secondary\nChannel Executive",
                  maxLines: 2,
                ),
                colSpan: 2),
            DataColumnWrapper(child: const DataTableColumnItem("Last Visited On"), colSpan: 2),
          ],
          rows: state.IOAPaginatedList!.data
              .map((e) => DataRowWrapper(rows: [
                    DataCellWrapper(
                      child: InkWell(
                        onTap: () {
                          context.router.push(AtmDetailsRouteNew(atmId: e.atmId, nameOfCE: e.channelExecutive));
                        },
                        child: DTRowStringItem(
                          title: e.atmId,
                        ),
                      ),
                    ),
                    DataCellWrapper(
                      child: DTRowStringItem(
                        title: e.bankName,
                      ),
                    ),
                    DataCellWrapper(
                      child: DTRowGradeItem(
                        grade: e.grade,
                      ),
                    ),

                    DataCellWrapper(
                      child: DTRowStringItem(
                        title: e.address,
                        maxLines: 2,
                      ),
                    ),

                    DataCellWrapper(
                      child: DTRowStringItem(
                        title: e.machineStatus,
                      ),
                    ),
                    DataCellWrapper(
                      child: DTRowStringItem(
                        title: e.openTickets.toNaIfEmptyOrNull,
                      ),
                    ),

                    /// uptime status
                    DataCellWrapper(
                      child: DTRowUptimeStatus(
                        value: e.mtdUptime,
                      ),
                    ),

                    /// mtd Uptime
                    DataCellWrapper(
                        child: DTRowStringItem(
                      title: "${e.mtdUptime}%",
                      color: getStatusColor(e.mtdUptime),
                    )),

                    /// mtd txn performance
                    DataCellWrapper(
                      child: DTRowMtdTxnItem(
                        mtdPerformance: e.mtdPerformance,
                      ),
                    ),

                    /// uptime Trend
                    DataCellWrapper(
                        child: DTRowUptimeTrend(
                      title: e.uptimeTrend,
                    )),

                    /// Transaction Trend
                    DataCellWrapper(
                        child: DTRowUptimeTrend(
                      title: e.transactionTrend,
                    )),
                    DataCellWrapper(
                      child: DTRowStringItem(
                        title: e.channelExecutive,
                      ),
                    ),
                    DataCellWrapper(
                      child: DTRowStringItem(
                        title: e.secondaryChannelExecutive,
                      ),
                    ),
                    DataCellWrapper(
                      child: DTRowStringItem(
                        title: e.lastVisitedOn.nullOrEmptyToNA,
                      ),
                    ),
                  ]))
              .toList(),
        );
      },
    );
  }
}
