import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';

import 'package:flutter_framework/app/feature/card_wrapper/card_wrapper.dart';
import 'package:flutter_framework/app/feature/loaders.dart';

import 'package:flutter_svg/svg.dart';

import 'package:gap/gap.dart';
import 'package:ops360/app/feature/down_tickets_report/presentation/widgets/down_report_bulk_download_report.dart';
import 'package:ops360/app/feature/down_tickets_report/presentation/widgets/down_report_controls.dart';
import '../../../../core/boot_up/injection_container.dart';
import '../../../../core/routing/auto_route.gr.dart';
import '../bloc/bloc/down_tickets_report_bloc.dart';

import '../widgets/down_ticket_form_fields.dart';
import '../widgets/down_tickets_report_table.dart';

@RoutePage()
class DownTicketsActionableReportPage extends StatelessWidget {
  const DownTicketsActionableReportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DownTicketsReportBloc(
        downTicketsReportFilter: serviceLocator(),
        downTicketsReports: serviceLocator(),
        downTicketsReportUc: serviceLocator(),
        reportSearchDataUc: serviceLocator(),
      ),
      child: const __Body(),
    );
  }
}

class __Body extends StatelessWidget {
  const __Body();

  @override
  Widget build(BuildContext context) {
    return ResponsiveSizer(
      builder: (context, ori, sty) {
        return Scaffold(
          backgroundColor: ColorWrapper.controlBGColor,
          body:
              BlocSelector<DownTicketsReportBloc, DownTicketsReportState, bool>(
            selector: (state) {
              return state.filterStatus.isLoading;
            },
            builder: (context, isLoading) {
              return Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(
                        right: 44, bottom: 16, top: 24, left: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            InkWell(
                              onTap: () {
                                context.router.navigate(
                                    const DownTicketsActionableReportRoute());
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    "Reports",
                                    style: TextStyleWrapper.textStyle600(
                                        fontSize: 14,
                                        color: const Color(0xFF8E8E8E)),
                                  ),
                                  const Gap(8),
                                  SvgPicture.asset(
                                      "assets/images/caret_right.svg"),
                                ],
                              ),
                            ),
                            const Gap(8),
                            BlocSelector<DownTicketsReportBloc,
                                DownTicketsReportState, bool>(
                              selector: (state) => state.isAdvanceSearchEnabled,
                              builder: (context, isAdvanceSearchEnabled) {
                                if (isAdvanceSearchEnabled) {
                                  return InkWell(
                                    onTap: () {
                                      context.read<DownTicketsReportBloc>().add(
                                          const DownTicketsReportEvent
                                              .toggleAdvanceSearch(false));
                                    },
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          "Down Tickets Actionable Report",
                                          style: TextStyleWrapper.textStyle600(
                                              fontSize: 14,
                                              color: const Color(0xFF8E8E8E)),
                                        ),
                                        const Gap(8),
                                        SvgPicture.asset(
                                            "assets/images/caret_right.svg"),
                                      ],
                                    ),
                                  );
                                }
                                return const Gap(0);
                              },
                            ),
                          ],
                        ),
                        const Gap(16),
                        BlocSelector<DownTicketsReportBloc,
                            DownTicketsReportState, bool>(
                          selector: (state) {
                            return state.isAdvanceSearchEnabled;
                          },
                          builder: (context, enabled) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  enabled
                                      ? "Advance Search"
                                      : "Down Tickets Actionable Report",
                                  style: TextStyleWrapper.textStyle600(
                                    color: ColorWrapper.blackColor1,
                                    fontSize: 20,
                                  ),
                                ),
                                Text(
                                  "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Vivamus aliquet diam eu tincidunt ultrices.",
                                  style: TextStyleWrapper.textStyle400(
                                    color: ColorWrapper.greyColorLight,
                                    fontSize: 15,
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                        const Gap(16),
                        Expanded(
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                BlocSelector<DownTicketsReportBloc,
                                    DownTicketsReportState, bool>(
                                  selector: (state) {
                                    return state.isAdvanceSearchEnabled;
                                  },
                                  builder: (context, isAdvanceSearchEnabled) {
                                    return Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Base Options',
                                          style: TextStyleWrapper.textStyle600(
                                              fontSize: 15.px),
                                        ),
                                        Gap(4.px),
                                        CardWrapper(
                                          width: 100.w,
                                          child: Column(
                                            children: [
                                              Row(
                                                spacing: 16.px,
                                                children: [
                                                  Builder(builder: (context) {
                                                    return const DateRangeFormField();
                                                  }),
                                                  const AtmIdFormField(),
                                                  const BankFormField(),
                                                  const StatusFormField(),
                                                ],
                                              ),
                                              Gap(16.px),
                                              Row(
                                                spacing: 16.px,
                                                children: const [
                                                  TicketNumberFormField(),
                                                  OwnerFormField(),
                                                  SubCallTypeFormField(),
                                                  ChannelExecutiveFormField(),
                                                ],
                                              ),
                                              Gap(16.px),
                                              if (!isAdvanceSearchEnabled) ...[
                                                const DownReportControls(),
                                                Gap(16.px),
                                              ]
                                            ],
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                ),
                                BlocSelector<DownTicketsReportBloc,
                                    DownTicketsReportState, bool>(
                                  selector: (state) {
                                    return state.isAdvanceSearchEnabled;
                                  },
                                  builder: (context, isAdvanceSearchEnabled) {
                                    if (!isAdvanceSearchEnabled) {
                                      return const SizedBox.shrink();
                                    }
                                    return Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Gap(16.px),
                                        Text(
                                          'More Options',
                                          style: TextStyleWrapper.textStyle600(
                                              fontSize: 15.px),
                                        ),
                                        Gap(4.px),
                                        CardWrapper(
                                          width: 100.w,
                                          child: Column(
                                            children: [
                                              Row(
                                                spacing: 16.px,
                                                children: const [
                                                  BusinessModelFormField(),
                                                  SiteTypeFormField(),
                                                  DowntimeFormField(),
                                                ],
                                              ),
                                              Gap(16.px),
                                            ],
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                ),
                                BlocSelector<DownTicketsReportBloc,
                                    DownTicketsReportState, bool>(
                                  selector: (state) {
                                    return state.isAdvanceSearchEnabled;
                                  },
                                  builder: (context, isAdvanceSearchEnabled) {
                                    if (!isAdvanceSearchEnabled) {
                                      return const SizedBox.shrink();
                                    }
                                    return Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Gap(16.px),
                                        Text(
                                          'Sort By',
                                          style: TextStyleWrapper.textStyle600(
                                              fontSize: 15.px),
                                        ),
                                        Gap(4.px),
                                        CardWrapper(
                                          width: 100.w,
                                          child: Column(
                                            children: [
                                              const SortDateFormField(),
                                              Gap(16.px),
                                            ],
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                ),
                                BlocSelector<
                                    DownTicketsReportBloc,
                                    DownTicketsReportState,
                                    bool>(selector: (state) {
                                  return state.isAdvanceSearchEnabled;
                                }, builder: (context, enabled) {
                                  if (enabled) {
                                    return Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Gap(16.px),
                                        const DownReportControls(),
                                      ],
                                    );
                                  }
                                  return const SizedBox.shrink();
                                }),
                                BlocSelector<DownTicketsReportBloc,
                                    DownTicketsReportState, bool>(
                                  selector: (state) {
                                    return state.exportStatus.isSuccess;
                                  },
                                  builder: (context, state) {
                                    if (state) {
                                      return Column(
                                        children: [
                                          Gap(16.px),
                                          const DownReportBulkDownloadReport(),
                                        ],
                                      );
                                    }
                                    return const DownTicketsReportTable();
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (isLoading)
                    const Positioned.fill(
                      child: ModalBarrier(
                        dismissible: false,
                        color: Colors.black12,
                      ),
                    ),
                  if (isLoading)
                    const Center(
                      child: SmallCircularLoader(),
                    ),
                ],
              );
            },
          ),
        );
      },
      context: context,
    );
  }
}
