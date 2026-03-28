import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/bloc_helpers/bloc_builder_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/enums/toast_type_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/button_wrapper/button_wrapper.dart';
import 'package:flutter_framework/app/feature/button_wrapper/outline_button_wrapper.dart';
import 'package:flutter_framework/app/feature/date_picker_wrapper/date_picker_wrapper.dart';
import 'package:flutter_framework/app/feature/date_range_picker_wrapper/date_range_picker_wrapper.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/web_dropdown_wrapper.dart';
import 'package:flutter_framework/app/feature/loaders.dart';
import 'package:flutter_framework/app/feature/toast_message_wrapper/toast_message_wrapper.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:ops360/app/feature/atm_details/presentation/widgets/card_wrapper.dart';
import 'package:ops360/app/feature/atm_wise_report/presentation/bloc/atm_wise_report/atm_wise_report_bloc.dart';

class AtmWiseReportFilterWidget extends StatelessWidget {
  final AtmWiseReportBloc atmWiseReportBloc;
  AtmWiseReportFilterWidget({super.key, required this.atmWiseReportBloc});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 100.w,
      child: BlocBuilderWrapper<AtmWiseReportBloc, AtmWiseReportState>(
        buildWhen: (previous, current) => previous.isAdvanceSearch != current.isAdvanceSearch || previous.status != current.status,
        overrideBuild: (context, state) {
          print("build called AtmWiseReportBloc ${state.status}");
          return Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (state.isAdvanceSearch) ...[
                Text("Base Options", style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary)),
                const Gap(8),
              ],
              AppCardWrapper(
                children: [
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
                              valueListenable: atmWiseReportBloc.dateRange,
                              builder: (context, selectedAtmLocalValue, child) {
                                return DateRangePickerWrapper(
                                  width: (100.w / 4) - 48,
                                  controller: atmWiseReportBloc.dateRangePickerController,
                                  onChange: (value) {
                                    print("on changed called $value");
                                    // atmWiseReportBloc.dateRangePickerController.selectedRange = value;
                                    atmWiseReportBloc.dateRange.value = value;
                                    atmWiseReportBloc.add(const LoadATMWiseFilterDataEvent());
                                  },
                                  initialSelectedRanges: null,
                                );
                              }),
                        ],
                      ),
                      ValueListenableBuilder(
                          valueListenable: atmWiseReportBloc.selectedMTDUptimeRange,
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
                              items: state.atmReportFilterModel?.uptimeRanges
                                  .map<DropdownMenuItem>((e) => DropdownMenuItem(
                                        value: e.name,
                                        child: Text(e.range, style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary)),
                                      ))
                                  .toList(),
                              onChanged: (value) {
                                atmWiseReportBloc.selectedMTDUptimeRange.value = value;
                                atmWiseReportBloc.add(const LoadATMWiseFilterDataEvent());
                              },
                            );
                          }),
                      ValueListenableBuilder(
                          valueListenable: atmWiseReportBloc.selectedAtmStatus,
                          builder: (context, selectedCeLocalValue, child) {
                            return WebDropdown2Wrapper(
                              width: (100.w / 4) - 48,
                              value: selectedCeLocalValue,
                              label: "ATM Status",
                              hintText: "Select",
                              boxConstraints: BoxConstraints(minWidth: (100.w / 4) - 48, maxWidth: (100.w / 4) - 48),
                              items: state.atmReportFilterModel?.status
                                  .map<DropdownMenuItem>((e) => DropdownMenuItem(
                                        value: e.status,
                                        child: Text(e.status, style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary)),
                                      ))
                                  .toList(),
                              onChanged: (value) {
                                atmWiseReportBloc.selectedAtmStatus.value = value;
                                atmWiseReportBloc.add(const LoadATMWiseFilterDataEvent());
                              },
                            );
                          }),
                      ValueListenableBuilder(
                          valueListenable: atmWiseReportBloc.selectedAtmId,
                          builder: (context, selectedCeLocalValue, child) {
                            return WebDropdown2Wrapper(
                              width: (100.w / 4) - 48,
                              value: selectedCeLocalValue,
                              label: "ATM ID",
                              hintText: "Select",
                              boxConstraints: BoxConstraints(minWidth: (100.w / 4) - 48, maxWidth: (100.w / 4) - 48),
                              items: state.atmReportFilterModel?.atmid
                                  .map<DropdownMenuItem>((e) => DropdownMenuItem(
                                        value: e.atmid,
                                        child: Text(e.atmid, style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary)),
                                      ))
                                  .toList(),
                              onChanged: (value) {
                                atmWiseReportBloc.selectedAtmId.value = value;
                                atmWiseReportBloc.add(const LoadATMWiseFilterDataEvent());
                              },
                            );
                          }),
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
                              ValueListenableBuilder(
                                  valueListenable: atmWiseReportBloc.dateRange,
                                  builder: (context, selectedDateRange, child) {
                                    return OutlineButtonWrapper(
                                      text: "Bulk Download",
                                      hoverColor: Colors.white,
                                      isDisable:
                                          state.reportGenerateStatus.isSuccess || state.bulkGenerateStatus.isSuccess || selectedDateRange == null
                                              ? true
                                              : false,
                                      onTap: () {
                                        atmWiseReportBloc.add(GetBulkDataATMWiseReport(context: context, format: "excel"));
                                      },
                                      iconColor: ColorWrapper.onLayerInteractive,
                                      textColor: ColorWrapper.onLayerPrimary,
                                      leadingIcon: "assets/images/download.svg",
                                    );
                                  }),
                              const Gap(16),
                              BlocBuilder<AtmWiseReportBloc, AtmWiseReportState>(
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
                                onTap: state.bulkGenerateStatus.isSuccess
                                    ? null
                                    : () {
                                        atmWiseReportBloc.add(const AdvanceSearchATMWiseClickEvent());
                                      },
                                child: Text(
                                  "Advance Search",
                                  style: TextStyleWrapper.textStyle600(
                                      fontSize: 16,
                                      color: state.bulkGenerateStatus.isSuccess ? ColorWrapper.onLayerDisabled : ColorWrapper.onLayerInteractive),
                                ),
                              ),
                              const Gap(16),
                              OutlineButtonWrapper(
                                  text: "Reset",
                                  onTap: () {
                                    atmWiseReportBloc.add(const ResetATMWiseReportFormEvent());
                                  }),
                              const Gap(16),
                              BlocBuilder<AtmWiseReportBloc, AtmWiseReportState>(
                                builder: (context, state) {
                                  return ButtonWrapper(
                                      text: "Generate",
                                      isDisable: state.bulkGenerateStatus.isSuccess ? true : false,
                                      isLoading: state.reportGenerateStatus == BlocStatus.loading,
                                      onTap: () {
                                        if (atmWiseReportBloc.dateRange.value == null) {
                                          ToastMessage.toastMessage(
                                            context: context,
                                            toastWrapperType: ToastWrapperType.danger,
                                            toastPosition: ToastPosition.top,
                                            title: "Alert",
                                            subTitle: "Please Select Date Range",
                                            action: () {},
                                          );
                                          return;
                                        }
                                        atmWiseReportBloc
                                            .add(GenerateATMWiseReport(context: context, pageNumber: state.pageNumber + 1, searchTerms: ""));
                                        atmWiseReportBloc.add(LoadATMWiseSearchDataReport(pageNumber: state.pageNumber + 1, searchTerms: ""));
                                        // atmWiseReportBloc.add(const LoadATMWiseReportSearchDateEvent());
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
              const Gap(16),
              if (state.isAdvanceSearch) ...[
                Text("More Options", style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary)),
                const Gap(8),
                AppCardWrapper(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      spacing: 16,
                      children: [
                        ValueListenableBuilder(
                            valueListenable: atmWiseReportBloc.selectedBankName,
                            builder: (context, selectedCeLocalValue, child) {
                              return WebDropdown2Wrapper(
                                width: (100.w / 4) - 48,
                                value: selectedCeLocalValue,
                                label: "Bank",
                                hintText: "Select",
                                boxConstraints: BoxConstraints(minWidth: (100.w / 4) - 48, maxWidth: (100.w / 4) - 48),
                                items: state.atmReportFilterModel?.bank
                                    .map<DropdownMenuItem>((e) => DropdownMenuItem(
                                          value: e.bank,
                                          child: Text(e.bank, style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary)),
                                        ))
                                    .toList(),
                                onChanged: (value) {
                                  atmWiseReportBloc.selectedBankName.value = value;
                                  atmWiseReportBloc.add(const LoadATMWiseFilterDataEvent());
                                },
                              );
                            }),
                        ValueListenableBuilder(
                            valueListenable: atmWiseReportBloc.selectedPsId,
                            builder: (context, selectedCeLocalValue, child) {
                              return WebDropdown2Wrapper(
                                width: (100.w / 4) - 48,
                                value: selectedCeLocalValue,
                                label: "PS ID",
                                hintText: "Select",
                                boxConstraints: BoxConstraints(minWidth: (100.w / 4) - 48, maxWidth: (100.w / 4) - 48),
                                items: state.atmReportFilterModel?.psid
                                    .map<DropdownMenuItem>((e) => DropdownMenuItem(
                                          value: e.atmid,
                                          child:
                                              Text(e.atmid, style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary)),
                                        ))
                                    .toList(),
                                onChanged: (value) {
                                  atmWiseReportBloc.selectedPsId.value = value;
                                  atmWiseReportBloc.add(const LoadATMWiseFilterDataEvent());
                                },
                              );
                            }),
                        ValueListenableBuilder(
                            valueListenable: atmWiseReportBloc.selectedSiteType,
                            builder: (context, selectedCeLocalValue, child) {
                              return WebDropdown2Wrapper(
                                width: (100.w / 4) - 48,
                                value: selectedCeLocalValue,
                                label: "Site Type",
                                hintText: "Select",
                                boxConstraints: BoxConstraints(minWidth: (100.w / 4) - 48, maxWidth: (100.w / 4) - 48),
                                items: state.atmReportFilterModel?.sitetype
                                    .map<DropdownMenuItem>((e) => DropdownMenuItem(
                                          value: e.sitetype,
                                          child: Text(e.sitetype,
                                              style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary)),
                                        ))
                                    .toList(),
                                onChanged: (value) {
                                  atmWiseReportBloc.selectedSiteType.value = value;
                                  atmWiseReportBloc.add(const LoadATMWiseFilterDataEvent());
                                },
                              );
                            }),
                      ],
                    ),
                    const Gap(16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      spacing: 16,
                      children: [
                        ValueListenableBuilder(
                            valueListenable: atmWiseReportBloc.selectedCity,
                            builder: (context, selectedCeLocalValue, child) {
                              return WebDropdown2Wrapper(
                                width: (100.w / 4) - 48,
                                value: selectedCeLocalValue,
                                label: "City",
                                hintText: "Select",
                                boxConstraints: BoxConstraints(minWidth: (100.w / 4) - 48, maxWidth: (100.w / 4) - 48),
                                items: state.atmReportFilterModel?.city
                                    .map<DropdownMenuItem>((e) => DropdownMenuItem(
                                          value: e.city,
                                          child: Text(e.city, style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary)),
                                        ))
                                    .toList(),
                                onChanged: (value) {
                                  atmWiseReportBloc.selectedCity.value = value;
                                  atmWiseReportBloc.add(const LoadATMWiseFilterDataEvent());
                                },
                              );
                            }),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Live Date", style: TextStyleWrapper.textStyle400(fontSize: 14, color: ColorWrapper.onLayerSecondary)),
                            ValueListenableBuilder(
                                valueListenable: atmWiseReportBloc.selectedLiveDate,
                                builder: (context, selectedCeLocalValue, child) {
                                  return DatePickerWrapper(
                                    width: (100.w / 4) - 48,
                                    onChange: (value) {
                                      print(atmWiseReportBloc.datePickerController.selectedDate);
                                      atmWiseReportBloc.selectedLiveDate.value = value;
                                      // atmWiseReportBloc.add(const LoadATMWiseFilterDataEvent());
                                    },
                                    controller: atmWiseReportBloc.datePickerController,
                                    initialSelectedRanges: null,
                                    // PickerDateRange(atmWiseReportBloc.selectedLiveDate.value, atmWiseReportBloc.selectedLiveDate.value),
                                  );
                                }),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 24),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      OutlineButtonWrapper(
                          text: "Reset",
                          onTap: () {
                            atmWiseReportBloc.add(const ResetATMWiseReportFormEvent());
                          }),
                      const Gap(16),
                      BlocBuilder<AtmWiseReportBloc, AtmWiseReportState>(
                        builder: (context, state) {
                          return ButtonWrapper(
                              text: "Search",
                              isLoading: state.reportGenerateStatus == BlocStatus.loading,
                              onTap: () {
                                atmWiseReportBloc.add(GenerateATMWiseReport(context: context, pageNumber: state.pageNumber + 1, searchTerms: ""));
                                // atmWiseReportBloc.add(const LoadATMWiseReportSearchDateEvent());
                                atmWiseReportBloc.add(const LoadATMWiseSearchDataReport(pageNumber: 1, searchTerms: ""));
                              });
                        },
                      )
                    ],
                  ),
                )
              ],
            ],
          );
        },
      ),
    );
  }
}
