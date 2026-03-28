import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/app_theme_enum.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/data_table_wrapper/data_table_wrapper.dart';
import 'package:flutter_framework/app/feature/tooltip_wrapper/tooltip_wrapper.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/Common_Widgets/no_data_found_widget.dart';
import 'package:ops360/Data/Local/shared_preference.dart';
import 'package:ops360/Utils/Constants/colors.dart';
import 'package:ops360/Utils/Constants/constants.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';
import 'package:ops360/app/feature/index_of_ce/presentation/bloc/ce_details/ce_details/ce_details_bloc.dart';
import 'package:ops360/app/feature/index_of_ce/presentation/bloc/index-of-ce-index/index_of_ce_index_bloc.dart';

class IndexOfCeDataTable extends StatelessWidget {
  const IndexOfCeDataTable({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<IndexOfCEIndexBloc, IndexOfCEIndexState>(
      builder: (context, state) {
        if (state.status.isLoading && state.filterSelection.pageNumber == 1) {
          return const Center(
            child: SmallCircularLoader(),
          );
        }
        const noData = Center(child: NoDataFoundWidget());
        final data = state.data;
        if (data == null) {
          return noData;
        }

        if (data.record.isEmpty) return noData;
        return SingleChildScrollView(
          child: DataTableWrapper(
            context: context,
            currentPage: state.filterSelection.pageNumber ?? 1,
            totalRecords: data.totalCount,
            leftFrozenColumnCount: 1,
            rightFrozenColumnCount: 0,
            perPageRecords: state.filterSelection.pageSize ?? 10,
            onPerPageChange: (perPage) {
              final update = context.read<IndexOfCEIndexBloc>().state.filterSelection.copyWith(pageSize: perPage);
              context.read<IndexOfCEIndexBloc>()
                ..add(UpdateFilterSelection(update))
                ..add(const GetCES());
            },
            onChange: (pageIndex) {
              final update = context.read<IndexOfCEIndexBloc>().state.filterSelection.copyWith(pageNumber: pageIndex);
              context.read<IndexOfCEIndexBloc>()
                ..add(UpdateFilterSelection(update))
                ..add(const GetCES());
            },
            width: MediaQuery.of(context).size.width,
            columns: [
              DataColumnWrapper(child: const Text("Name of Channel Executive"), width: 180.px),
              DataColumnWrapper(child: const Text("Employee Code"), width: 96.px),
              DataColumnWrapper(child: const Text("Circle/Area"), width: 180.px),
              DataColumnWrapper(child: const Text("City"), width: 180.px),
              // DataColumnWrapper(child: const Text("Availability")),
              DataColumnWrapper(child: const Text("Assigned No. of ATM"), width: 108.px),
              DataColumnWrapper(child: const Text("ATM Assigned IDs"), width: 266.px, colSpan: 2),
              DataColumnWrapper(child: const Text("Down Machines"), width: 108.px),
              DataColumnWrapper(child: const Text("Uptime Status"), width: 108.px),
              DataColumnWrapper(child: const Text("MTD Uptime"), width: 108.px),
              DataColumnWrapper(child: const Text("Sampatti Txn Vs Target")),
            ],
            rows: List.generate(
              data.record.length,
              (index) {
                final ce = data.record[index];
                return DataRowWrapper(rows: [
                  DataCellWrapper(
                      child: InkWell(
                          onTap: () async {
                            final userId = await SharedPrefUtils.getString(UserDetails.userName);
                            print(userId);
                            if (userId == null) return;
                            if (!context.mounted) return;
                            context.read<IndexOfCEDetailsBloc>().add(const ResetState());
                            context.router.navigate(IndexOfCeCeDetailsRoute(name: ce.channelExecutiveName, userId: userId));
                          },
                          child: Text(ce.channelExecutiveName)),
                      width: 180.px),
                  DataCellWrapper(child: Text(ce.employeeCode), width: 96.px),
                  DataCellWrapper(child: Text(ce.circleArea), width: 180.px),
                  DataCellWrapper(child: Text(ce.city), width: 180.px),
                  // DataCellWrapper(
                  //     child: Text(_dashIfEmpty(ce.availabilityStatus))),
                  DataCellWrapper(child: Text(ce.assignedNumberOfATMs), width: 108.px),
                  DataCellWrapper(
                    width: 266.px,
                    child: TooltipWrapper(
                      appThemeEnum: AppThemeEnum.light,
                      subTitle: ce.atmAssignedIDs.join(", "),
                      child: Text(_truncateList(ce.atmAssignedIDs, maxCount: 2)),
                    ),
                  ),
                  DataCellWrapper(child: Text(ce.downMachines), width: 108.px),
                  DataCellWrapper(
                      width: 108.px,
                      child: getSubHeaderColor(SizedBox(
                        width: 108.px,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            InkWell(
                              onTap: () {
                                // onCeClicked(index);
                              },
                              child: uptimeStatusWidget(ce.uptimeStatus),
                            ),
                          ],
                        ),
                      ))),
                  // DataCellWrapper(child: Text(ce.mtdUptime)),
                  // DataCellWrapper(
                  //     child: Text(_txnVsTarget(ce.transaction, ce.target))),
                  DataCellWrapper(
                      width: 108.px,
                      child: SizedBox(
                        width: 108.px,
                        child: getSubHeaderText(ce.mtdUptime, index, color: getColor(dataValue: ce.mtdUptime)),
                      )),
                  DataCellWrapper(
                      child: SizedBox(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          textAlign: TextAlign.start,
                          "${ce.transaction == "" ? 'NA' : ce.transaction ?? "NA"}/${ce.target == '' ? 'NA' : ce.target ?? "NA"}",
                          style: GoogleFonts.lato(
                              textStyle: TextStyle(
                            color: getTransactionColor(target: ce.target ?? "", txnTrend: ce.transaction ?? ""),
                          )),
                        ),
                        const Gap(8),
                        samppattiIndicator(
                          txn: double.tryParse(ce.transaction) ?? 0,
                          target: double.tryParse(ce.target) ?? 1,
                        )
                      ],
                    ),
                  )),
                ]);
              },
            ),
          ),
        );
      },
    );
  }

  Widget uptimeStatusWidget(String dataValue) {
    switch (dataValue) {
      case 'red':
        return SvgPicture.asset(
          "assets/images/fire_image.svg",
          color: ColorWrapper.primaryColor,
        );
      case 'green':
        return SvgPicture.asset(
          "assets/images/fire_image.svg",
          color: AppColor.greenFlagColor,
        );
      default:
        return const Text(' - ');
    }
  }

  String _dashIfEmpty(String? v) => (v == null || v.trim().isEmpty) ? '-' : v;

  String _truncateList(List<String> ids, {int maxCount = 3}) {
    if (ids.isEmpty) return '-';
    if (ids.length <= maxCount) return ids.join(", ");
    final shown = ids.take(maxCount).join(", ");
    final more = ids.length - maxCount;
    return '$shown +$more more';
  }

  String _txnVsTarget(String txn, String target) {
    // txn and target are strings in your model; keep as-is and format "txn/target"
    final t = txn.trim().isEmpty ? '0' : txn;
    final g = target.trim().isEmpty ? '0' : target;
    return '$t / $g';
  }

  Widget getSubHeaderColor(Widget icon) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: 12.px,
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [icon],
          ),
        ],
      ),
    );
  }

  Widget getSubHeaderText(String title, int index, {Color color = AppColor.blackColor}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Flexible(
          child: InkWell(
            onTap: () {
              // onCeClicked(index);
            },
            onDoubleTap: () {
              // Clipboard.setData(ClipboardData(text: title));
              // ScaffoldMessenger.of(context).showSnackBar(
              //   SnackBar(content: Text('Copied to clipboard')),
              // );
            },
            child: Text(title, textAlign: TextAlign.start, maxLines: 2, style: TextStyleWrapper.textStyle400(fontSize: 15.px, color: color)),
          ),
        ),
      ],
    );
  }

  getColor({required String dataValue}) {
    if (dataValue.isNotEmpty) {
      String dummy = dataValue.replaceAll("%", "").trim();
      double value = double.parse(dummy);
      if (value < 92.00) {
        return ColorWrapper.primaryColor;
      } else if (value >= 92.00 && value < 95.00) {
        return AppColor.orangeFlagColor;
      } else if (value >= 95.00) {
        return AppColor.greenFlagColor;
      }
    } else {
      return ColorWrapper.primaryColor;
    }
  }

  getTransactionColor({required String target, required String txnTrend}) {
    if (target.isNotEmpty && txnTrend.isNotEmpty) {
      double? txnTrendValue = double.tryParse(txnTrend);
      double? targetValue = double.tryParse(target);

      double value = ((txnTrendValue ?? 0) / (targetValue ?? 0)) * 100;
      if (value < 92.00) {
        return ColorWrapper.primaryColor;

        /// FF0026
      } else if (value >= 92.00 && value < 95.00) {
        return AppColor.orangeFlagColor;

        /// FF7A00
      } else if (value >= 95.00) {
        return AppColor.greenFlagColor;

        /// 23A36D
      }
    } else {
      return ColorWrapper.primaryColor;
    }
  }

  Widget samppattiIndicator({required double? txn, required double? target}) {
    if (txn == null || target == null) {
      return Text(
        '-',
        style: TextStyleWrapper.textStyle600(
          fontSize: 11.px,
        ),
      );
    }
    // Fallback to 0 if either is null
    final double safeTxn = txn ?? 0;
    final double safeTarget = target ?? 1; // avoid division by zero

    final double differencePercent = ((safeTxn - safeTarget).abs() / safeTarget) * 100;
    final bool isOverTarget = safeTxn > safeTarget;

    final Color indicatorColor = isOverTarget ? ColorWrapper.onLayerSuccess : ColorWrapper.onLayerDanger;

    final String assetPath = isOverTarget ? "assets/images/up_arrow_green_icon.svg" : "assets/images/down_arrow_red_icon.svg";

    final String label = isOverTarget ? '+${differencePercent.toStringAsFixed(1)}%' : '-${differencePercent.toStringAsFixed(1)}%';

    return Container(
      // width: 61,
      height: 24,
      padding: const EdgeInsets.symmetric(horizontal: 2),
      decoration: BoxDecoration(
        color: indicatorColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(4.0),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(assetPath, height: 6.75, width: 6.75),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyleWrapper.textStyle600(
              fontSize: 11.px,
              color: indicatorColor,
            ),
          ),
        ],
      ),
    );
  }
}
