import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/button_wrapper/button_wrapper.dart';
import 'package:flutter_framework/app/feature/button_wrapper/outline_button_wrapper.dart';
import 'package:flutter_framework/app/feature/date_range_picker_wrapper/date_range_picker_wrapper.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/web_dropdown_wrapper.dart';
import 'package:flutter_framework/app/feature/loaders.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:ops360/app/feature/ce_wise_report/presentation/bloc/ticket_archive/ce_wise_report_bloc.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

class CeWiseReportFilterWidget extends StatelessWidget {
  final CeWiseReportBloc ceWiseReportBloc;
  CeWiseReportFilterWidget({super.key, required this.ceWiseReportBloc});

  DateRangePickerController dateRangePickerController = DateRangePickerController();
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 100.w,
      child: BlocBuilder<CeWiseReportBloc, CeWiseReportState>(
        builder: (context, state) {
          if (state.status.isLoading || state.status.isInitial) {
            return Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
                height: 200,
                child: const Center(child: SmallCircularLoader()));
          }

          if (state.status.isError) {
            return SizedBox(
                height: 100,
                child: Center(
                    child: Text(
                  state.errorMsg,
                  maxLines: 10,
                )));
          }

          if (state.status.isSuccess) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Base Options", style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerSecondary)),
                      const Gap(8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        spacing: 16,
                        children: [
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Date Range*", style: TextStyleWrapper.textStyle400(fontSize: 14, color: ColorWrapper.onLayerSecondary)),
                              // const Gap(4),
                              ValueListenableBuilder(
                                  valueListenable: ceWiseReportBloc.dateRange,
                                  builder: (context, selectedCeLocalValue, child) {
                                    return DateRangePickerWrapper(
                                      width: (100.w / 4) - 48,
                                      controller: dateRangePickerController,
                                      onChange: (value) {
                                        ceWiseReportBloc.dateRange.value = value;
                                      },
                                      initialSelectedRanges: null,
                                    );
                                  }),
                            ],
                          ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ValueListenableBuilder(
                                  valueListenable: ceWiseReportBloc.selectedMTDUptimeRange,
                                  builder: (context, selectedCeLocalValue, child) {
                                    return WebDropdown2Wrapper(
                                      width: (100.w / 4) - 48,
                                      boxConstraints: BoxConstraints(
                                        minWidth: (100.w / 4) - 48,
                                        maxWidth: (100.w / 4) - 48,
                                      ),
                                      value: selectedCeLocalValue,
                                      label: "MTD Uptime Range",
                                      hintText: "Select",
                                      items: state.ceWiseReportFilterEntity!.uptimeRanges
                                          .map<DropdownMenuItem>((e) => DropdownMenuItem(
                                                value: e.name,
                                                child: Text(e.range),
                                              ))
                                          .toList(),
                                      onChanged: (value) {
                                        ceWiseReportBloc.selectedMTDUptimeRange.value = value;
                                      },
                                    );
                                  }),
                            ],
                          ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ValueListenableBuilder(
                                  valueListenable: ceWiseReportBloc.selectedCE,
                                  builder: (context, selectedCeLocalValue, child) {
                                    return WebDropdown2Wrapper(
                                      width: (100.w / 4) - 48,
                                      value: selectedCeLocalValue,
                                      label: "Channel Executive",
                                      hintText: "Select",
                                      boxConstraints: BoxConstraints(minWidth: (100.w / 4) - 48, maxWidth: (100.w / 4) - 48),
                                      items: state.ceWiseReportFilterEntity!.userDetails
                                          .map<DropdownMenuItem>((e) => DropdownMenuItem(
                                                value: e.ceName,
                                                child: Text(e.ceName),
                                              ))
                                          .toList(),
                                      onChanged: (value) {
                                        ceWiseReportBloc.selectedCE.value = value;
                                      },
                                    );
                                  }),
                            ],
                          ),
                        ],
                      ),
                      const Gap(16),
                      if (!state.isAdvanceSearch)
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  OutlineButtonWrapper(
                                    text: "Bulk Download",
                                    hoverColor: Colors.white,
                                    isDisable: state.reportGenerateStatus.isSuccess ? true : false,
                                    onTap: () {
                                      ceWiseReportBloc.add(ExportCeWiseReport(context: context, format: "excel"));
                                    },
                                    iconColor: ColorWrapper.onLayerInteractive,
                                    textColor: ColorWrapper.onLayerPrimary,
                                    leadingIcon: "assets/images/download.svg",
                                  ),
                                  const Gap(16),
                                  BlocBuilder<CeWiseReportBloc, CeWiseReportState>(
                                    builder: (context, state) {
                                      if (state.bulkGenerateStatus.isSuccess || state.bulkGenerateStatus.isLoading) {
                                        return Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            state.bulkGenerateStatus == BlocStatus.loading
                                                ? const SmallCircularLoader()
                                                : SvgPicture.asset("assets/images/download_complete_icon.svg"),
                                            const Gap(8),
                                            Text(
                                              "Your archived data has been generated",
                                              style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerTertiary),
                                            ),
                                          ],
                                        );
                                      }
                                      return const Gap(0);
                                    },
                                  ),
                                ],
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  InkWell(
                                    onTap: () {
                                      ceWiseReportBloc.add(const AdvanceSearchClickEvent());
                                    },
                                    child: Text(
                                      "Advance Search",
                                      style: TextStyleWrapper.textStyle600(fontSize: 16, color: ColorWrapper.onLayerInteractive),
                                    ),
                                  ),
                                  const Gap(16),
                                  OutlineButtonWrapper(
                                      text: "Reset",
                                      onTap: () {
                                        ceWiseReportBloc.add(const ResetCeWiseReportFormEvent());
                                      }),
                                  const Gap(16),
                                  BlocBuilder<CeWiseReportBloc, CeWiseReportState>(
                                    builder: (context, state) {
                                      return ButtonWrapper(
                                          text: "Generate",
                                          isDisable: state.bulkGenerateStatus.isSuccess ? true : false,
                                          isLoading: state.reportGenerateStatus == BlocStatus.loading,
                                          onTap: () {
                                            ceWiseReportBloc
                                                .add(GenerateCeWiseReport(context: context, pageNumber: state.pageNumber + 1, searchTerms: ""));
                                            ceWiseReportBloc.add(LoadSearchDataReport(pageNumber: state.pageNumber + 1, searchTerms: ""));
                                            ceWiseReportBloc.add(const LoadCeWiseReportSearchDateEvent());
                                          });
                                    },
                                  )
                                ],
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
                const Gap(16),
                if (state.isAdvanceSearch)
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("More Options", style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerSecondary)),
                        const Gap(8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          spacing: 16,
                          children: [
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ValueListenableBuilder(
                                    valueListenable: ceWiseReportBloc.selectedUptimeTarget,
                                    builder: (context, selectedCeLocalValue, child) {
                                      return WebDropdown2Wrapper(
                                        width: (100.w / 4) - 48,
                                        value: selectedCeLocalValue,
                                        label: "Uptime Target",
                                        hintText: "Select",
                                        boxConstraints: BoxConstraints(minWidth: (100.w / 4) - 48, maxWidth: (100.w / 4) - 48),
                                        items: state.ceWiseReportFilterEntity!.uptimeachievedRanges
                                            .map<DropdownMenuItem>((e) => DropdownMenuItem(
                                                  value: e.name,
                                                  child: Text(e.range),
                                                ))
                                            .toList(),
                                        onChanged: (value) {
                                          ceWiseReportBloc.selectedUptimeTarget.value = value;
                                        },
                                      );
                                    }),
                              ],
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ValueListenableBuilder(
                                    valueListenable: ceWiseReportBloc.selectedMTDTnxTarget,
                                    builder: (context, selectedCeLocalValue, child) {
                                      return WebDropdown2Wrapper(
                                        width: (100.w / 4) - 48,
                                        value: selectedCeLocalValue,
                                        label: "MTD Txn. Target",
                                        hintText: "Select",
                                        boxConstraints: BoxConstraints(minWidth: (100.w / 4) - 48, maxWidth: (100.w / 4) - 48),
                                        items: state.ceWiseReportFilterEntity!.txnRanges
                                            .map<DropdownMenuItem>((e) => DropdownMenuItem(
                                                  value: e.name,
                                                  child: Text(e.range),
                                                ))
                                            .toList(),
                                        onChanged: (value) {
                                          ceWiseReportBloc.selectedMTDTnxTarget.value = value;
                                        },
                                      );
                                    }),
                              ],
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ValueListenableBuilder(
                                    valueListenable: ceWiseReportBloc.selectedMTDTnxTargetArchive,
                                    builder: (context, selectedCeLocalValue, child) {
                                      return WebDropdown2Wrapper(
                                        width: (100.w / 4) - 48,
                                        value: selectedCeLocalValue,
                                        label: "MTD Txn. Target Achieved",
                                        hintText: "Select",
                                        boxConstraints: BoxConstraints(minWidth: (100.w / 4) - 48, maxWidth: (100.w / 4) - 48),
                                        items: state.ceWiseReportFilterEntity!.uptimeachievedRanges
                                            .map<DropdownMenuItem>((e) => DropdownMenuItem(
                                                  value: e.name,
                                                  child: Text(e.range),
                                                ))
                                            .toList(),
                                        onChanged: (value) {
                                          ceWiseReportBloc.selectedMTDTnxTargetArchive.value = value;
                                        },
                                      );
                                    }),
                              ],
                            ),
                          ],
                        ),
                        const Gap(16),
                      ],
                    ),
                  ),
                if (state.isAdvanceSearch)
                  Padding(
                    padding: const EdgeInsets.only(top: 24),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        OutlineButtonWrapper(
                            text: "Reset",
                            onTap: () {
                              ceWiseReportBloc.add(const ResetCeWiseReportFormEvent());
                            }),
                        const Gap(16),
                        BlocBuilder<CeWiseReportBloc, CeWiseReportState>(
                          builder: (context, state) {
                            return ButtonWrapper(
                                text: "Generate",
                                isLoading: state.reportGenerateStatus == BlocStatus.loading,
                                onTap: () {
                                  ceWiseReportBloc.add(GenerateCeWiseReport(context: context, pageNumber: state.pageNumber + 1, searchTerms: ""));
                                  ceWiseReportBloc.add(const LoadCeWiseReportSearchDateEvent());
                                  ceWiseReportBloc.add(const LoadSearchDataReport(pageNumber: 1, searchTerms: ""));
                                });
                          },
                        )
                      ],
                    ),
                  )
              ],
            );
          }
          return const Gap(0);
        },
      ),
    );
  }
}
