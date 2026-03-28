import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/button_wrapper/button_wrapper.dart';
import 'package:flutter_framework/app/feature/button_wrapper/outline_button_wrapper.dart';
import 'package:flutter_framework/app/feature/loaders.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

import '../bloc/bloc/down_tickets_report_bloc.dart';

class DownReportControls extends StatelessWidget {
  const DownReportControls({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Bulk Download Section with loading and status indicators
        BlocBuilder<DownTicketsReportBloc, DownTicketsReportState>(
          buildWhen: (previous, current) =>
              previous.reportStatus != current.reportStatus ||
              previous.downTicketFiltersSelection.isDateRangeSelected !=
                  current.downTicketFiltersSelection.isDateRangeSelected ||
              current.isAdvanceSearchEnabled !=
                  previous.isAdvanceSearchEnabled ||
              current.exportStatus != previous.exportStatus,
          builder: (context, state) {
            if (!state.isAdvanceSearchEnabled) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  OutlineButtonWrapper(
                    text: "Bulk Download",
                    // isLoading: state.exportStatus.isLoading,
                    isDisable:
                        !state.downTicketFiltersSelection.isDateRangeSelected ||
                            state.exportStatus.isLoading,
                    onTap: !state.downTicketFiltersSelection.isDateRangeSelected
                        ? () {}
                        : () {
                            context.read<DownTicketsReportBloc>().add(
                                const DownTicketsReportEvent.exportReport(
                                    ReportType.excel));
                          },
                    iconColor: ColorWrapper.onLayerInteractive,
                    textColor: ColorWrapper.onLayerPrimary,
                    leadingIcon: "assets/images/download.svg",
                  ),
                  const Gap(16),
                  if (state.exportStatus.isLoading)
                    const _LoadingStatusIndicator()
                  else if (state.exportStatus.isSuccess)
                    const _SuccessStatusIndicator()
                  else
                    const SizedBox.shrink(),
                ],
              );
            }
            return const Spacer();
          },
        ),

        // Right side buttons: Advance Search toggle, Reset, Search
        Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            BlocSelector<DownTicketsReportBloc, DownTicketsReportState, bool>(
              selector: (state) => state.isAdvanceSearchEnabled,
              builder: (context, isAdvanceSearchEnabled) {
                // if (isAdvanceSearchEnabled) {
                //   return const SizedBox.shrink();
                // }
                return BlocSelector<DownTicketsReportBloc,
                    DownTicketsReportState, bool>(
                  selector: (state) =>
                      state.downTicketFiltersSelection.isDateRangeSelected,
                  builder: (context, isDateRangeSelected) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 16.0),
                      child: InkWell(
                        onTap: isDateRangeSelected
                            ? () {
                                context.read<DownTicketsReportBloc>().add(
                                    const DownTicketsReportEvent
                                        .toggleAdvanceSearch(true));
                              }
                            : null,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Advance Search',
                              style: TextStyleWrapper.textStyle600(
                                fontSize: 14.px,
                                color: isDateRangeSelected
                                    ? ColorWrapper.activeBackgroundColor
                                    : ColorWrapper.disableControlColor,
                              ),
                            ),
                            const Gap(8),
                            BlocSelector<DownTicketsReportBloc,
                                DownTicketsReportState, int>(
                              selector: (state) => state
                                  .downTicketFiltersSelection
                                  .getAdvanceSearchCount,
                              builder: (context, count) {
                                if (count == 0) {
                                  return const SizedBox.shrink();
                                }

                                return Container(
                                  decoration: BoxDecoration(
                                    color: ColorWrapper.activeBackgroundColor,
                                    borderRadius: BorderRadius.circular(2),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 5, vertical: 5),
                                  child: Text(
                                    count.toString(),
                                    style: TextStyleWrapper.textStyle400(
                                        fontSize: 11.px,
                                        color: ColorWrapper.whiteColor),
                                  ),
                                );
                              },
                            )
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
            BlocSelector<DownTicketsReportBloc, DownTicketsReportState, bool>(
              selector: (state) =>
                  state.downTicketFiltersSelection.isDateRangeSelected,
              builder: (context, isDateRangeSelected) {
                return OutlineButtonWrapper(
                  text: 'Reset',
                  onTap: isDateRangeSelected
                      ? () {
                          context
                              .read<DownTicketsReportBloc>()
                              .add(const DownTicketsReportEvent.resetFilters());
                        }
                      : () {},
                  isDisable: !isDateRangeSelected,
                );
              },
            ),
            const Gap(16),
            BlocBuilder<DownTicketsReportBloc, DownTicketsReportState>(
              buildWhen: (previous, current) =>
                  previous.reportStatus != current.reportStatus ||
                  previous.downTicketFiltersSelection.isDateRangeSelected !=
                      current.downTicketFiltersSelection.isDateRangeSelected,
              builder: (context, state) {
                final isDateRangeSelected =
                    state.downTicketFiltersSelection.isDateRangeSelected;
                return ButtonWrapper(
                  text: 'Search',
                  onTap: isDateRangeSelected
                      ? () {
                          context.read<DownTicketsReportBloc>().add(
                              const DownTicketsReportEvent.toggleAdvanceSearch(
                                  false));
                          print(
                              'initial ${context.read<DownTicketsReportBloc>().state.downTicketFiltersSelection}');
                          final updated = context
                              .read<DownTicketsReportBloc>()
                              .state
                              .downTicketFiltersSelection
                              .copyWith(
                                pageSize: 10,
                                pageIndex: 1,
                                searchKey: "",
                              );

                          print(updated);
                          context.read<DownTicketsReportBloc>()
                            ..add(DownTicketsReportEvent.updateFilterSelection(
                                updated,
                                callEvent: false))
                            ..add(const DownTicketsReportEvent.getReports());
                        }
                      : () {},
                  isLoading: state.reportStatus.isLoading,
                  isDisable: !isDateRangeSelected,
                );
              },
            ),
          ],
        ),
      ],
    );
  }
}

// Loading Status Indicator Widget
class _LoadingStatusIndicator extends StatelessWidget {
  const _LoadingStatusIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const SmallCircularLoader(),
        const Gap(8),
        Text(
          "Your report is being generated",
          style: TextStyleWrapper.textStyle600(
              fontSize: 14, color: ColorWrapper.onLayerTertiary),
        ),
      ],
    );
  }
}

// Success Status Indicator Widget
class _SuccessStatusIndicator extends StatelessWidget {
  const _SuccessStatusIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SvgPicture.asset("assets/images/download_complete_icon.svg"),
        const Gap(8),
        Text(
          "Your Report has been generated",
          style: TextStyleWrapper.textStyle600(
              fontSize: 14, color: ColorWrapper.onLayerTertiary),
        ),
      ],
    );
  }
}
