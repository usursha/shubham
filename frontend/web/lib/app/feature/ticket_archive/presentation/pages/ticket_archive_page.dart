import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/enums/toast_type_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/button_wrapper/button_wrapper.dart';
import 'package:flutter_framework/app/feature/button_wrapper/outline_button_wrapper.dart';
import 'package:flutter_framework/app/feature/date_range_picker_wrapper/date_range_picker_wrapper.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/web_dropdown_wrapper.dart';
import 'package:flutter_framework/app/feature/toast_message_wrapper/toast_message_wrapper.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/app/core/boot_up/injection_container.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';
import 'package:ops360/app/feature/ticket_archive/presentation/bloc/ticket_archive/ticket_archive_bloc.dart';
import 'package:ops360/commons/download_file/download_file.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

@RoutePage(name: "TicketArchiveRoute")
class TicketArchivePage extends StatefulWidget {
  const TicketArchivePage({super.key});

  @override
  State<TicketArchivePage> createState() => _TicketArchivePageState();
}

class _TicketArchivePageState extends State<TicketArchivePage> {
  late TicketArchiveBloc ticketArchiveBloc;
  int selectedFileType = 0;
  DateRangePickerController dateRangePickerController =
      DateRangePickerController();
  @override
  void initState() {
    ticketArchiveBloc = TicketArchiveBloc(
        ticketArchiveUc: serviceLocator(),
        ticketArchiveDownloadDataUc: serviceLocator())
      // ..add(const ResetFormEvent())
      ..add(const LoadDropdownDataEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => ticketArchiveBloc,
        ),
      ],
      child: ResponsiveSizer(
        context: context,
        builder: (p0, p1, p2) {
          return Scaffold(
            backgroundColor: ColorWrapper.backgroundColor,
            body: Padding(
              padding: const EdgeInsets.only(
                  left: 16, right: 44, top: 24, bottom: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      InkWell(
                        onTap: () {
                          context.router.navigate(const IndexOfTicketsRoute());
                        },
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "Index of Tickets",
                              style: TextStyleWrapper.textStyle600(
                                  fontSize: 14, color: const Color(0xFF8E8E8E)),
                            ),
                            const Gap(8),
                            SvgPicture.asset("assets/images/caret_right.svg"),
                          ],
                        ),
                      ),
                      const Gap(8),
                      InkWell(
                        onTap: () {
                          context.router
                              .navigate(const TicketHistoryPageRoute());
                        },
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "Ticket History",
                              style: TextStyleWrapper.textStyle600(
                                  fontSize: 14, color: const Color(0xFF8E8E8E)),
                            ),
                            const Gap(8),
                            SvgPicture.asset("assets/images/caret_right.svg"),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const Gap(16),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Ticket Archive",
                        style: TextStyleWrapper.textStyle600(
                            fontSize: 20, color: ColorWrapper.onLayerPrimary),
                      ),
                    ],
                  ),
                  const Gap(4),
                  Text(
                    "View and manage all the closed tickets in one place for easy reference and record-keeping.",
                    style: TextStyleWrapper.textStyle400(
                        fontSize: 15, color: ColorWrapper.onLayerSecondary),
                  ),
                  const Gap(16),
                  Container(
                    width: 100.w,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8)),
                    child: BlocBuilder<TicketArchiveBloc, TicketArchiveState>(
                      builder: (context, state) {
                        if (state.status.isLoading || state.status.isInitial) {
                          return const SizedBox(
                              height: 200,
                              child: Center(child: SmallCircularLoader()));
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
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                spacing: 16,
                                children: [
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text("Date Range*",
                                          style: TextStyleWrapper.textStyle400(
                                              fontSize: 14,
                                              color: ColorWrapper
                                                  .onLayerSecondary)),
                                      // const Gap(4),
                                      ValueListenableBuilder(
                                          valueListenable:
                                              ticketArchiveBloc.dateRange,
                                          builder: (context,
                                              selectedCeLocalValue, child) {
                                            return DateRangePickerWrapper(
                                              width: (100.w / 4) - 48,
                                              controller:
                                                  dateRangePickerController,
                                              onChange: (value) {
                                                setState(() {
                                                  ticketArchiveBloc
                                                      .dateRange.value = value;
                                                });
                                              },
                                              initialSelectedRanges: null,
                                            );
                                          }),
                                    ],
                                  ),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      ValueListenableBuilder(
                                          valueListenable:
                                              ticketArchiveBloc.selectedBank,
                                          builder: (context,
                                              selectedCeLocalValue, child) {
                                            return WebDropdownWrapper(
                                              boxConstraints: BoxConstraints(
                                                minWidth: (100.w / 4) - 48,
                                                maxWidth: (100.w / 4) - 48,
                                              ),
                                              value: selectedCeLocalValue,
                                              label: "Bank",
                                              items: state
                                                  .ticketArchiveEntity!.bankName
                                                  .map<DropdownMenuItem>(
                                                      (e) => DropdownMenuItem(
                                                            value: e,
                                                            child: Text(e),
                                                          ))
                                                  .toList(),
                                              onChanged: (value) {
                                                ticketArchiveBloc
                                                    .selectedBank.value = value;
                                                ticketArchiveBloc.add(
                                                    const LoadDropdownDataEvent());
                                              },
                                            );
                                          }),
                                    ],
                                  ),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      ValueListenableBuilder(
                                          valueListenable:
                                              ticketArchiveBloc.selectedATM,
                                          builder: (context,
                                              selectedCeLocalValue, child) {
                                            return WebDropdownWrapper(
                                              value: selectedCeLocalValue,
                                              label: "ATM ID",
                                              boxConstraints: BoxConstraints(
                                                  minWidth: (100.w / 4) - 48,
                                                  maxWidth: (100.w / 4) - 48),
                                              items: state
                                                  .ticketArchiveEntity!.atmId
                                                  .map<DropdownMenuItem>(
                                                      (e) => DropdownMenuItem(
                                                            value: e,
                                                            child: Text(e),
                                                          ))
                                                  .toList(),
                                              onChanged: (value) {
                                                ticketArchiveBloc
                                                    .selectedATM.value = value;
                                                ticketArchiveBloc.add(
                                                    const LoadDropdownDataEvent());
                                              },
                                            );
                                          }),
                                    ],
                                  ),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      ValueListenableBuilder(
                                          valueListenable:
                                              ticketArchiveBloc.selectedTicket,
                                          builder: (context,
                                              selectedCeLocalValue, child) {
                                            return WebDropdownWrapper(
                                              value: selectedCeLocalValue,
                                              label: "Ticket Number",
                                              boxConstraints: BoxConstraints(
                                                  minWidth: (100.w / 4) - 48,
                                                  maxWidth: (100.w / 4) - 48),
                                              items: state.ticketArchiveEntity!
                                                  .ticketNumber
                                                  .map<DropdownMenuItem>(
                                                      (e) => DropdownMenuItem(
                                                            value: e,
                                                            child: Text(e),
                                                          ))
                                                  .toList(),
                                              onChanged: (value) {
                                                ticketArchiveBloc.selectedTicket
                                                    .value = value;
                                                ticketArchiveBloc.add(
                                                    const LoadDropdownDataEvent());
                                              },
                                            );
                                          }),
                                    ],
                                  ),
                                ],
                              ),
                              const Gap(16),
                              Row(
                                children: [
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      ValueListenableBuilder(
                                          valueListenable:
                                              ticketArchiveBloc.selectedCE,
                                          builder: (context,
                                              selectedCeLocalValue, child) {
                                            return WebDropdownWrapper(
                                              value: selectedCeLocalValue,
                                              label: "Channel Executive",
                                              boxConstraints: BoxConstraints(
                                                  minWidth: (100.w / 4) - 48,
                                                  maxWidth: (100.w / 4) - 48),
                                              items: state.ticketArchiveEntity!
                                                  .channelExecutive
                                                  .map<DropdownMenuItem>(
                                                      (e) => DropdownMenuItem(
                                                            value: e,
                                                            child: Text(e),
                                                          ))
                                                  .toList(),
                                              onChanged: (value) {
                                                ticketArchiveBloc
                                                    .selectedCE.value = value;
                                                ticketArchiveBloc.add(
                                                    const LoadDropdownDataEvent());
                                              },
                                            );
                                          }),
                                    ],
                                  ),
                                ],
                              ),
                              const Gap(24),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  BlocBuilder<TicketArchiveBloc,
                                      TicketArchiveState>(
                                    builder: (context, state) {
                                      return Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          state.downloadStatus ==
                                                  BlocStatus.loading
                                              ? const SmallCircularLoader()
                                              : SvgPicture.asset(
                                                  "assets/images/download_complete_icon.svg"),
                                          const Gap(8),
                                          Text(
                                            "Your archived data has been generated",
                                            style:
                                                TextStyleWrapper.textStyle600(
                                                    fontSize: 14,
                                                    color: ColorWrapper
                                                        .onLayerTertiary),
                                          ),
                                        ],
                                      );
                                    },
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      OutlineButtonWrapper(
                                          text: "Reset",
                                          onTap: () {
                                            ticketArchiveBloc
                                                .add(const ResetFormEvent());
                                          }),
                                      const Gap(16),
                                      BlocBuilder<TicketArchiveBloc,
                                          TicketArchiveState>(
                                        builder: (context, state) {
                                          return ButtonWrapper(
                                              text: "Generate",
                                              isLoading: state.downloadStatus ==
                                                  BlocStatus.loading,
                                              onTap: () {
                                                ticketArchiveBloc.add(
                                                    TicketArchiveDownloadData(
                                                        context: context));
                                              });
                                        },
                                      )
                                    ],
                                  ),
                                ],
                              )
                            ],
                          );
                        }
                        return const Gap(0);
                      },
                    ),
                  ),
                  const Gap(16),
                  BlocBuilder<TicketArchiveBloc, TicketArchiveState>(
                    builder: (context, state) {
                      if (state.downloadStatus.isSuccess) {
                        return Container(
                            width: 100.w,
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8)),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "Your archive data has been generated for download",
                                      style: TextStyleWrapper.textStyle600(
                                          fontSize: 20,
                                          color: ColorWrapper.onLayerPrimary),
                                    ),
                                  ],
                                ),
                                const Gap(4),
                                Text(
                                  "Share the document by copying the web address below.",
                                  style: TextStyleWrapper.textStyle400(
                                      fontSize: 15,
                                      color: ColorWrapper.onLayerSecondary),
                                ),
                                const Gap(16),
                                Text(
                                  "Select Format",
                                  style: TextStyleWrapper.textStyle400(
                                      fontSize: 15,
                                      color: ColorWrapper.onLayerSecondary),
                                ),
                                const Gap(8),
                                SizedBox(
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      InkWell(
                                        onTap: () {
                                          setState(() {
                                            selectedFileType = 0;
                                          });
                                        },
                                        child: Row(
                                          children: [
                                            Icon(
                                              selectedFileType == 0
                                                  ? Icons.radio_button_checked
                                                  : Icons.radio_button_off,
                                              color: selectedFileType == 0
                                                  ? ColorWrapper.hitachiRed
                                                  : ColorWrapper
                                                      .onLayerTertiary,
                                            ),
                                            const Gap(4),
                                            Text(
                                              "XLSX",
                                              style: selectedFileType == 0
                                                  ? TextStyleWrapper
                                                      .textStyle600(
                                                          fontSize: 15,
                                                          color: ColorWrapper
                                                              .onLayerPrimary)
                                                  : TextStyleWrapper
                                                      .textStyle400(
                                                          fontSize: 15,
                                                          color: ColorWrapper
                                                              .onLayerTertiary),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const Gap(16),
                                      InkWell(
                                        onTap: () {
                                          setState(() {
                                            selectedFileType = 1;
                                          });
                                        },
                                        child: Row(
                                          children: [
                                            Icon(
                                              selectedFileType == 1
                                                  ? Icons.radio_button_checked
                                                  : Icons.radio_button_off,
                                              color: selectedFileType == 1
                                                  ? ColorWrapper.hitachiRed
                                                  : ColorWrapper
                                                      .onLayerTertiary,
                                            ),
                                            const Gap(4),
                                            Text(
                                              "CSV",
                                              style: selectedFileType == 1
                                                  ? TextStyleWrapper
                                                      .textStyle600(
                                                          fontSize: 15,
                                                          color: ColorWrapper
                                                              .onLayerPrimary)
                                                  : TextStyleWrapper
                                                      .textStyle400(
                                                          fontSize: 15,
                                                          color: ColorWrapper
                                                              .onLayerTertiary),
                                            ),
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                                const Gap(16),
                                Row(
                                  children: [
                                    Container(
                                      width: 60.w,
                                      height: 40,
                                      decoration: BoxDecoration(
                                          color: Colors.white,
                                          border: Border.all(
                                              color:
                                                  ColorWrapper.borderDefault),
                                          borderRadius:
                                              BorderRadius.circular(8)),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Flexible(
                                            child: Text(
                                              selectedFileType == 0
                                                  ? state
                                                      .ticketArchiveDownloadEntity!
                                                      .data
                                                      .excelData
                                                      .downloadLink
                                                  : state
                                                      .ticketArchiveDownloadEntity!
                                                      .data
                                                      .csvData
                                                      .downloadLink,
                                              maxLines: 1,
                                              style:
                                                  TextStyleWrapper.textStyle600(
                                                      color: ColorWrapper
                                                          .onLayerPrimary,
                                                      fontSize: 14),
                                            ),
                                          ),
                                          const Gap(8),
                                          InkWell(
                                              onTap: () {
                                                Clipboard.setData(ClipboardData(
                                                    text: selectedFileType == 0
                                                        ? state
                                                            .ticketArchiveDownloadEntity!
                                                            .data
                                                            .excelData
                                                            .downloadLink
                                                        : state
                                                            .ticketArchiveDownloadEntity!
                                                            .data
                                                            .csvData
                                                            .downloadLink));
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(
                                                  const SnackBar(
                                                      content: Text(
                                                          'Copied to clipboard')),
                                                );
                                              },
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.all(8.0),
                                                child: SvgPicture.asset(
                                                  "assets/images/copy_icon.svg",
                                                ),
                                              ))
                                        ],
                                      ),
                                    ),
                                    const Gap(16),
                                    ButtonWrapper(
                                      text: "Download",
                                      onTap: () {
                                        if (selectedFileType == 0 &&
                                            state.ticketArchiveDownloadEntity!
                                                .data.excelData.base64
                                                .contains("No Data Found")) {
                                          ToastMessage.toastMessage(
                                              context: context,
                                              toastWrapperType:
                                                  ToastWrapperType.danger,
                                              toastPosition: ToastPosition.top,
                                              title: "Alert",
                                              subTitle: "No Data Found",
                                              action: () {
                                                Navigator.pop(context);
                                              });
                                        } else if (selectedFileType == 1 &&
                                            state.ticketArchiveDownloadEntity!
                                                .data.csvData.base64
                                                .contains("No Data Found")) {
                                          ToastMessage.toastMessage(
                                              context: context,
                                              toastWrapperType:
                                                  ToastWrapperType.danger,
                                              toastPosition: ToastPosition.top,
                                              title: "Alert",
                                              subTitle: "No Data Found",
                                              action: () {
                                                Navigator.pop(context);
                                              });
                                        } else {
                                          DownloadFileFromResponse().downLoadFile1(
                                              base64Data: selectedFileType == 0
                                                  ? state
                                                      .ticketArchiveDownloadEntity!
                                                      .data
                                                      .excelData
                                                      .base64
                                                  : state
                                                      .ticketArchiveDownloadEntity!
                                                      .data
                                                      .csvData
                                                      .base64,
                                              extension: selectedFileType == 0
                                                  ? "Ticket_Archive.xlsx"
                                                  : "Ticket_Archive.csv");
                                        }
                                      },
                                    )
                                  ],
                                ),
                                const Gap(16),
                                Container(
                                  decoration: const BoxDecoration(
                                      border: Border(
                                          bottom: BorderSide(
                                              color: ColorWrapper.hitachiRed))),
                                  child: Text(
                                    "Preview link in a new tab",
                                    style: TextStyleWrapper.textStyle600(
                                        color: ColorWrapper.hitachiRed,
                                        fontSize: 14),
                                  ),
                                )
                              ],
                            ));
                      }
                      return const Gap(0);
                    },
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
