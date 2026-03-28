import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/feature/autocomplete_text_field_wrapper/autocomplete_text_field_wrapper.dart';
import 'package:flutter_framework/app/feature/data_table_wrapper/data_table_wrapper.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/models/dropdown_model.dart';
import 'package:flutter_framework/app/feature/loader_wrapper/loader_wrapper.dart';
import 'package:gap/gap.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/Common_Widgets/no_data_found_widget.dart';

import 'package:ops360/app/feature/down_tickets_report/presentation/bloc/bloc/down_tickets_report_bloc.dart';

class DownTicketsReportTable extends StatelessWidget {
  const DownTicketsReportTable({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DownTicketsReportBloc, DownTicketsReportState>(
      builder: (context, state) {
        if (state.isAdvanceSearchEnabled || state.reportStatus.isInitial) {
          return const SizedBox.shrink();
        }

        if (state.reportStatus.isLoading) {
          return const Center(child: SmallCircularLoader());
        }

        if (state.reports.isEmpty) {
          return const Center(child: NoDataFoundWidget());
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(16.px),
            AutocompleteTextFieldWrapper(
              suffixWidget: state.searchStatus.isLoading
                  ? LoaderWrapper.circularLoader(
                      loaderColor: ColorWrapper.activeBackgroundColor)
                  : null,
              inputFormatters: const [],
              items: state.searchList
                  .map((e) => DropdownModel(title: e, value: e))
                  .toList(),
              onChanged: (value) {
                final updated = state.downTicketFiltersSelection.copyWith(
                    pageSize: 10, pageIndex: 1, searchKey: value.value);
                context.read<DownTicketsReportBloc>()
                  ..add(DownTicketsReportEvent.updateFilterSelection(updated))
                  ..add(const DownTicketsReportEvent.getReports());
              },
              onFieldSubmitted: (value) {
                final updated = state.downTicketFiltersSelection
                    .copyWith(pageSize: 10, pageIndex: 1, searchKey: value);
                context.read<DownTicketsReportBloc>()
                  ..add(DownTicketsReportEvent.updateFilterSelection(updated))
                  ..add(const DownTicketsReportEvent.getReports());
              },
              controller: TextEditingController(),
            ),
            Gap(16.px),
            DataTableWrapper(
              context: context,
              currentPage: state.downTicketFiltersSelection.pageIndex,
              totalRecords: state.totalReportCount ?? 0,
              leftFrozenColumnCount: 0,
              rightFrozenColumnCount: 0,
              perPageRecords: state.downTicketFiltersSelection.pageSize,
              onPerPageChange: (perPage) {
                final updated = state.downTicketFiltersSelection
                    .copyWith(pageSize: perPage);
                context.read<DownTicketsReportBloc>()
                  ..add(DownTicketsReportEvent.updateFilterSelection(updated))
                  ..add(const DownTicketsReportEvent.getReports());
              },
              onChange: (pageIndex) {
                final updated = state.downTicketFiltersSelection
                    .copyWith(pageIndex: pageIndex);
                context.read<DownTicketsReportBloc>()
                  ..add(DownTicketsReportEvent.updateFilterSelection(updated))
                  ..add(const DownTicketsReportEvent.getReports());
              },
              width: MediaQuery.of(context).size.width - 200,
              columns: [
                DataColumnWrapper(child: const Text("ATM ID")),
                DataColumnWrapper(child: const Text("Bank")),
                DataColumnWrapper(child: const Text("Business Category")),
                DataColumnWrapper(child: const Text("Site Type")),
                DataColumnWrapper(child: const Text("Ticket Number")),
                DataColumnWrapper(child: const Text("Ticket Status")),
                DataColumnWrapper(child: const Text("Sub Call Type")),
                DataColumnWrapper(child: const Text("Downtime (Hours/Min)")),
                DataColumnWrapper(child: const Text("Downtime (Bucket)")),
                DataColumnWrapper(child: const Text("Vendor")),
                DataColumnWrapper(child: const Text("Owner")),
                DataColumnWrapper(child: const Text("Customer Remark")),
                DataColumnWrapper(child: const Text("CE Full Name")),
                DataColumnWrapper(child: const Text("CM Full Name")),
                DataColumnWrapper(child: const Text("Created DateTime")),
                DataColumnWrapper(child: const Text("CE ETA DateTime")),
                DataColumnWrapper(child: const Text("CE Action DateTime")),
              ],
              rows: List.generate(
                state.reports.length,
                (index) {
                  final report = state.reports[index];
                  return DataRowWrapper(rows: [
                    DataCellWrapper(child: Text(report.atmid)),
                    DataCellWrapper(child: Text(report.bank)),
                    DataCellWrapper(child: Text(report.businesscategory)),
                    DataCellWrapper(child: Text(report.sitetype ?? "-")),
                    DataCellWrapper(child: Text(report.ticketnumber)),
                    DataCellWrapper(child: Text(report.status)),
                    DataCellWrapper(child: Text(report.subcalltype ?? '-')),
                    DataCellWrapper(
                        child: Text(report.downtimeinhrs?.isNotEmpty == true
                            ? report.downtimeinhrs!
                            : "-")),
                    DataCellWrapper(
                        child: Text(report.downtimebucket?.isNotEmpty == true
                            ? report.downtimebucket!
                            : "-")),
                    DataCellWrapper(child: Text(report.vendor)),
                    DataCellWrapper(child: Text(report.owner)),
                    DataCellWrapper(
                        child: Text(report.customerremark?.isNotEmpty == true
                            ? report.customerremark!
                            : "-")),
                    DataCellWrapper(child: Text(report.cefullname)),
                    DataCellWrapper(child: Text(report.cmfullname)),
                    DataCellWrapper(child: Text(report.createddatetime)),
                    DataCellWrapper(
                        child: Text(report.ceetadatetime?.isNotEmpty == true
                            ? report.ceetadatetime!
                            : "-")),
                    DataCellWrapper(child: Text(report.ceactiondatetime)),
                  ]);
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
