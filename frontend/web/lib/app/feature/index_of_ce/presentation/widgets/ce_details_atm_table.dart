import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/bloc_helpers/bloc_builder_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/feature/data_table_wrapper/data_table_wrapper.dart';
import 'package:ops360/Common_Widgets/data_table_widgets/data_table_column_item.dart';
import 'package:ops360/Common_Widgets/data_table_widgets/data_table_row_items.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';

import 'package:ops360/app/feature/index_of_ce/presentation/bloc/ce_details/ce_details/ce_details_bloc.dart';
import 'package:ops360/app/feature/leader_board/presentation/widgets/no_results_widget.dart';
import 'package:ops360/commons/extensions/int_extension.dart';
import 'package:ops360/commons/extensions/string_extensions.dart';

class CEDetailsATMTable extends StatefulWidget {
  const CEDetailsATMTable({super.key});

  @override
  State<CEDetailsATMTable> createState() => _CEDetailsATMTableState();
}

class _CEDetailsATMTableState extends State<CEDetailsATMTable> {
  final ScrollController horizontalScrollController = ScrollController(initialScrollOffset: -1, keepScrollOffset: true);

  final ScrollController verticalScrollController = ScrollController(initialScrollOffset: -1, keepScrollOffset: true);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<IndexOfCEDetailsBloc, IndexOfCEDetailsState>(
      builder: (context, state) {
        if (state.status.isLoading) {
          return Center(child: ConstrainedBox(constraints: const BoxConstraints(minHeight: 465), child: const SmallCircularLoader()));
        }
        if (state.atmList == null || state.atmList!.data.isEmpty) {
          return Center(child: ConstrainedBox(constraints: const BoxConstraints(minHeight: 465), child: const NoResultsWidget()));
        }
        final atmList = state.atmList!.data;
        print('REBUILDING TABLE FOR UPDATE TABLE LENGTH ${atmList.length}');
        return DataTableWrapper(
          context: context,
          currentPage: state.filterSelection.pageNumber,
          totalRecords: state.atmList?.totalRecords ?? 0,
          perPageRecords: state.filterSelection.pageSize,
          onPerPageChange: (perPage) {
            final updatedFilters = context.read<IndexOfCEDetailsBloc>().state.filterSelection.copyWith(pageSize: perPage);
            context.read<IndexOfCEDetailsBloc>().add(UpdateCEATMFilterSelection(updatedFilters));
            context.read<IndexOfCEDetailsBloc>().add(const GetCEATMs());
          },
          onChange: (int pageIndex) {
            final updatedFilters = context.read<IndexOfCEDetailsBloc>().state.filterSelection.copyWith(pageNumber: pageIndex);
            context.read<IndexOfCEDetailsBloc>().add(UpdateCEATMFilterSelection(updatedFilters));
            context.read<IndexOfCEDetailsBloc>().add(const GetCEATMs());
          },
          width: MediaQuery.of(context).size.width,
          columns: [
            DataColumnWrapper(
              child: const DataTableColumnItem("ATM ID"),
            ),
            DataColumnWrapper(
              child: const DataTableColumnItem("Bank"),
            ),
            DataColumnWrapper(
              child: const DataTableColumnItem("Grade"),
            ),
            DataColumnWrapper(
              child: const DataTableColumnItem(
                "Address",
                maxLines: 2,
              ),
              colSpan: 2,
            ),
            DataColumnWrapper(
              child: const DataTableColumnItem(
                "Machine\nStatus",
                maxLines: 2,
              ),
            ),
            DataColumnWrapper(
              child: const DataTableColumnItem("Open Tickets"),
            ),
            DataColumnWrapper(
              child: const DataTableColumnItem(
                "Uptime\nStatus",
                maxLines: 2,
              ),
            ),
            DataColumnWrapper(
              child: const DataTableColumnItem(
                "MTD\nUptime",
                maxLines: 2,
              ),
            ),
            DataColumnWrapper(
              child: const DataTableColumnItem(
                "MTD Txn.\nPerformance",
                maxLines: 2,
              ),
            ),
            DataColumnWrapper(
              child: const DataTableColumnItem(
                "Uptime\nTrend",
                maxLines: 2,
              ),
            ),
            DataColumnWrapper(
              child: const DataTableColumnItem(
                "Transaction\nTrend",
                maxLines: 2,
              ),
            ),
            DataColumnWrapper(
              child: const DataTableColumnItem(
                "Name of\nChannel Executive",
                maxLines: 2,
              ),
            ),
            DataColumnWrapper(
              child: const DataTableColumnItem(
                "Name of Secondary\nChannel Executive",
                maxLines: 2,
              ),
            ),
            DataColumnWrapper(child: const DataTableColumnItem("Last Visited On"), colSpan: 2),
          ],
          rows: atmList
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
                        title: e.channelExecutive.nullOrEmptyToNA,
                      ),
                    ),
                    DataCellWrapper(
                      child: DTRowStringItem(
                        title: e.secondaryChannelExecutive.nullOrEmptyToNA,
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
