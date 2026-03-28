import 'dart:html' as html;

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/enums/toast_type_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/autocomplete_text_field_wrapper/autocomplete_text_field_wrapper.dart';
import 'package:flutter_framework/app/feature/button_wrapper/button_wrapper.dart';
import 'package:flutter_framework/app/feature/data_table_wrapper/data_table_wrapper.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/models/dropdown_model.dart';
import 'package:flutter_framework/app/feature/toast_message_wrapper/toast_message_wrapper.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/app/core/boot_up/injection_container.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';
import 'package:ops360/app/feature/ce_wise_report/presentation/bloc/ticket_archive/ce_wise_report_bloc.dart';
import 'package:ops360/app/feature/ce_wise_report/presentation/widgets/ce_wise_report_filter_widget.dart';

@RoutePage(name: "CeWiseReportRoute")
class CeWiseReportPage extends StatefulWidget {
  const CeWiseReportPage({super.key});

  @override
  State<CeWiseReportPage> createState() => _CeWiseReportPageState();
}

class _CeWiseReportPageState extends State<CeWiseReportPage> {
  late CeWiseReportBloc ceWiseReportBloc;
  int selectedFileType = 0;
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    ceWiseReportBloc = CeWiseReportBloc(
        ceWiseReportDownloadDataUc: serviceLocator(),
        ceWiseReportSearchDataUc: serviceLocator(),
        ceWiseReportExportUc: serviceLocator(),
        ceWiseReportDateUC: serviceLocator(),
        ceWiseReportDataUC: serviceLocator(),
        ceWiseReportFilterUC: serviceLocator())
      ..add(const LoadFilterDataEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => ceWiseReportBloc,
        ),
      ],
      child: ResponsiveSizer(
        context: context,
        builder: (p0, p1, p2) {
          return Scaffold(
            backgroundColor: ColorWrapper.backgroundColor,
            body: Padding(
              padding: const EdgeInsets.only(left: 16, right: 44, top: 24, bottom: 16),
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
                              "Reports",
                              style: TextStyleWrapper.textStyle600(fontSize: 14, color: const Color(0xFF8E8E8E)),
                            ),
                            const Gap(8),
                            SvgPicture.asset("assets/images/caret_right.svg"),
                          ],
                        ),
                      ),
                      const Gap(8),
                      BlocBuilder<CeWiseReportBloc, CeWiseReportState>(
                        builder: (context, state) {
                          if (state.isAdvanceSearch) {
                            return InkWell(
                              onTap: () {
                                ceWiseReportBloc.add(const AdvanceSearchClickEvent());
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    "Uptime and Transaction Progress (Channel Executive)",
                                    style: TextStyleWrapper.textStyle600(fontSize: 14, color: const Color(0xFF8E8E8E)),
                                  ),
                                  const Gap(8),
                                  SvgPicture.asset("assets/images/caret_right.svg"),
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
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Uptime and Transaction Progress (Channel Executive)",
                        style: TextStyleWrapper.textStyle600(fontSize: 20, color: ColorWrapper.onLayerPrimary),
                      ),
                    ],
                  ),
                  const Gap(4),
                  Text(
                    "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Vivamus aliquet diam eu tincidunt ultrices.",
                    style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerSecondary),
                  ),
                  const Gap(8),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Gap(8),
                          CeWiseReportFilterWidget(
                            ceWiseReportBloc: ceWiseReportBloc,
                          ),
                          BlocConsumer<CeWiseReportBloc, CeWiseReportState>(
                            bloc: ceWiseReportBloc,
                            listener: (context, state) {
                              if (state.downloadStatus.isSuccess && state.ceWiseReportDownloadEntity != null) {
                                openDownloadLink(state.ceWiseReportDownloadEntity!.downloadLink);
                              }
                            },
                            builder: (context, state) {
                              if (!state.isAdvanceSearch) {
                                return Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      spacing: 16,
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Builder(
                                          builder: (context) {
                                            if (state.searchStatus.isLoading) {
                                              return Container(
                                                  height: 40,
                                                  width: 328,
                                                  padding: const EdgeInsets.symmetric(horizontal: 12),
                                                  decoration: BoxDecoration(
                                                      color: Colors.white,
                                                      borderRadius: BorderRadius.circular(8),
                                                      border: Border.all(color: ColorWrapper.borderDefault)),
                                                  child: Row(
                                                    children: [
                                                      SvgPicture.asset(
                                                        "assets/images/search_icon.svg",
                                                      ),
                                                      const Gap(8),
                                                      Expanded(
                                                        child: Text(
                                                          "Search",
                                                          style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerTertiary),
                                                        ),
                                                      ),
                                                      const SmallCircularLoader(),
                                                    ],
                                                  ));
                                            }

                                            if (state.searchStatus.isError) {
                                              return SizedBox(
                                                  height: 40,
                                                  child: Center(
                                                      child: Text(
                                                    state.errorMsg,
                                                    maxLines: 10,
                                                  )));
                                            }

                                            if (state.searchStatus.isSuccess) {
                                              if (state.ceWiseReportSearchEntity == null) {
                                                return const Text("No Data Found");
                                              }
                                              return AutocompleteTextFieldWrapper(
                                                  inputFormatters: const [],
                                                  items: state.searchList.map((e) {
                                                    return DropdownModel(title: e, value: e);
                                                  }).toList(),
                                                  onChanged: (value) {
                                                    searchController.text = value.value;
                                                    // ceWiseReportBloc.add(LoadCeWiseReportLocalSearchEvent(
                                                    //   searchTerm: value.value,
                                                    // ));
                                                    ceWiseReportBloc
                                                        .add(GenerateCeWiseReport(context: context, pageNumber: 1, searchTerms: value.value));
                                                  },
                                                  onFieldSubmitted: (value) {
                                                    ceWiseReportBloc.add(GenerateCeWiseReport(context: context, pageNumber: 1, searchTerms: value));
                                                  },
                                                  controller: searchController);
                                            }
                                            return const Gap(0);
                                          },
                                        ),
                                        Builder(
                                          builder: (context) {
                                            if (state.dateStatus.isLoading) {
                                              return const SmallCircularLoader();
                                            }

                                            if (state.dateStatus.isError) {
                                              return SizedBox(
                                                  height: 40,
                                                  child: Center(
                                                      child: Text(
                                                    state.errorMsg,
                                                    maxLines: 10,
                                                  )));
                                            }

                                            if (state.dateStatus.isSuccess) {
                                              return Row(
                                                spacing: 16,
                                                children: [
                                                  Text("Last Txn. Updated Date",
                                                      style: TextStyleWrapper.textStyle400(fontSize: 14, color: ColorWrapper.onLayerTertiary)),
                                                  Text(state.ceWiseReportDateEntity!.lastTxnUpdatedDate,
                                                      style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerInteractive)),
                                                  Container(
                                                    height: 15,
                                                    width: 1,
                                                    color: ColorWrapper.onLayerTertiary,
                                                  ),
                                                  Text("MTD Uptime Updated Date",
                                                      style: TextStyleWrapper.textStyle400(fontSize: 14, color: ColorWrapper.onLayerTertiary)),
                                                  Text(state.ceWiseReportDateEntity!.mtdUptimeUpdatedDate,
                                                      style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerInteractive)),
                                                ],
                                              );
                                            }
                                            return const Gap(0);
                                          },
                                        ),
                                      ],
                                    ),
                                    const Gap(16),
                                    Stack(
                                      alignment: Alignment.bottomRight,
                                      children: [
                                        Builder(
                                          builder: (context) {
                                            if (state.reportGenerateStatus.isLoading) {
                                              return Container(
                                                  width: 100.w,
                                                  height: 300,
                                                  alignment: Alignment.center,
                                                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
                                                  child: const SmallCircularLoader());
                                            }

                                            if (state.reportGenerateStatus.isError) {
                                              return SizedBox(
                                                  height: 40,
                                                  child: Center(
                                                      child: Text(
                                                    state.errorMsg,
                                                    maxLines: 10,
                                                  )));
                                            }

                                            if (state.reportGenerateStatus.isSuccess) {
                                              return SizedBox(
                                                // height: 500,
                                                child: DataTableWrapper(
                                                    columns: [
                                                      DataColumnWrapper(
                                                          child: Text(
                                                            "Channel Executives",
                                                            maxLines: 2,
                                                            style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                                                          ),
                                                          colSpan: 2),
                                                      DataColumnWrapper(
                                                          child: Text(
                                                            "Phone Number",
                                                            maxLines: 2,
                                                            style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                                                          ),
                                                          colSpan: 2),
                                                      DataColumnWrapper(
                                                          child: Text(
                                                            "Email ID",
                                                            maxLines: 2,
                                                            style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                                                          ),
                                                          colSpan: 2),
                                                      DataColumnWrapper(
                                                          child: Text(
                                                            "No. of Assigned ATM",
                                                            maxLines: 1,
                                                            style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                                                          ),
                                                          colSpan: 2),
                                                      DataColumnWrapper(
                                                          child: Text(
                                                            "Uptime Target",
                                                            maxLines: 2,
                                                            style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                                                          ),
                                                          colSpan: 1),
                                                      DataColumnWrapper(
                                                          child: Text(
                                                            "MTD Uptime",
                                                            maxLines: 2,
                                                            style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                                                          ),
                                                          colSpan: 1),
                                                      DataColumnWrapper(
                                                          child: Text(
                                                            "MTD Txn. Target",
                                                            maxLines: 2,
                                                            style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                                                          ),
                                                          colSpan: 1),
                                                      DataColumnWrapper(
                                                          child: Text(
                                                            "MTD Txn. Achieved",
                                                            maxLines: 2,
                                                            style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                                                          ),
                                                          colSpan: 1),
                                                    ],
                                                    rows: state.ceWiseReportDataEntity!.data.map((row) {
                                                      return DataRowWrapper(rows: [
                                                        DataCellWrapper(
                                                          child: Text(
                                                            row.fullName,
                                                            style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                                                          ),
                                                        ),
                                                        DataCellWrapper(
                                                          child: Text(
                                                            row.mobileNo,
                                                            style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                                                          ),
                                                        ),
                                                        DataCellWrapper(
                                                          child: Text(
                                                            row.emailId,
                                                            style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                                                          ),
                                                        ),
                                                        DataCellWrapper(
                                                          child: Text(
                                                            row.atmCount.toString(),
                                                            style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                                                          ),
                                                        ),
                                                        DataCellWrapper(
                                                          child: Text(
                                                            row.uptimeTarget.toString(),
                                                            style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                                                          ),
                                                        ),
                                                        DataCellWrapper(
                                                          child: Text(
                                                            row.uptimeAchieved.toString(),
                                                            style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                                                          ),
                                                        ),
                                                        DataCellWrapper(
                                                          child: Text(
                                                            row.transactionTarget.toString(),
                                                            style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                                                          ),
                                                        ),
                                                        DataCellWrapper(
                                                          child: Text(
                                                            row.transactionAchieved.toString(),
                                                            style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                                                          ),
                                                        ),
                                                      ]);
                                                    }).toList(),
                                                    width: 100.w - 60,
                                                    perPageRecords: state.perPageRecords,
                                                    onChange: (pageNumber) {
                                                      print("onChange pageNumber $pageNumber");
                                                      ceWiseReportBloc.add(GenerateCeWiseReport(
                                                          context: context, pageNumber: pageNumber, searchTerms: searchController.text));
                                                    },
                                                    onPerPageChange: (perPage) {
                                                      ceWiseReportBloc.add(PerPageChangeEvent(
                                                          perPage: perPage,
                                                          searchTerms: searchController.text,
                                                          context: context,
                                                          pageNumber: state.pageNumber));
                                                    },
                                                    currentPage: state.pageNumber,
                                                    totalRecords: state.ceWiseReportDataEntity!.totalCount,
                                                    context: context),
                                              );
                                            }
                                            return const Gap(0);
                                          },
                                        ),
                                        if (state.bulkGenerateStatus.isSuccess)
                                          InkWell(
                                            onTap: () {
                                              ceWiseReportBloc.add(DownloadCeWiseReportEvent(
                                                  context: context, pageNumber: state.pageNumber, searchTerms: searchController.text));
                                            },
                                            child: Container(
                                              width: 56,
                                              height: 56,
                                              margin: const EdgeInsets.only(bottom: 120, right: 44),
                                              decoration: BoxDecoration(color: ColorWrapper.buttonsPrimary, borderRadius: BorderRadius.circular(28)),
                                              child: Center(
                                                child: SvgPicture.asset(
                                                  "assets/images/download.svg",
                                                  color: ColorWrapper.whiteColor,
                                                ),
                                              ),
                                            ),
                                          )
                                      ],
                                    )
                                  ],
                                );
                              }
                              return const Gap(0);
                            },
                          ),
                          BlocBuilder<CeWiseReportBloc, CeWiseReportState>(
                            builder: (context, state) {
                              if (state.isAdvanceSearch) {
                                return const Gap(0);
                              }
                              if (state.bulkGenerateStatus.isLoading) {
                                return const SizedBox(height: 200, child: Center(child: SmallCircularLoader()));
                              }

                              if (state.bulkGenerateStatus.isError) {
                                return SizedBox(
                                    height: 100,
                                    child: Center(
                                        child: Text(
                                      state.errorMsg,
                                      maxLines: 10,
                                    )));
                              }
                              if (state.bulkGenerateStatus.isSuccess) {
                                return Container(
                                    width: 100.w,
                                    padding: const EdgeInsets.all(16),
                                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              "Your archive data has been generated for download",
                                              style: TextStyleWrapper.textStyle600(fontSize: 20, color: ColorWrapper.onLayerPrimary),
                                            ),
                                          ],
                                        ),
                                        const Gap(4),
                                        Text(
                                          "Share the document by copying the web address below.",
                                          style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerSecondary),
                                        ),
                                        const Gap(16),
                                        Text(
                                          "Select Format",
                                          style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerSecondary),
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
                                                  ceWiseReportBloc.add(ExportCeWiseReport(context: context, format: "excel"));
                                                },
                                                child: Row(
                                                  children: [
                                                    Icon(
                                                      selectedFileType == 0 ? Icons.radio_button_checked : Icons.radio_button_off,
                                                      color: selectedFileType == 0 ? ColorWrapper.hitachiRed : ColorWrapper.onLayerTertiary,
                                                    ),
                                                    const Gap(4),
                                                    Text(
                                                      "XLSX",
                                                      style: selectedFileType == 0
                                                          ? TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary)
                                                          : TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerTertiary),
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
                                                  ceWiseReportBloc.add(ExportCeWiseReport(context: context, format: "csv"));
                                                },
                                                child: Row(
                                                  children: [
                                                    Icon(
                                                      selectedFileType == 1 ? Icons.radio_button_checked : Icons.radio_button_off,
                                                      color: selectedFileType == 1 ? ColorWrapper.hitachiRed : ColorWrapper.onLayerTertiary,
                                                    ),
                                                    const Gap(4),
                                                    Text(
                                                      "CSV",
                                                      style: selectedFileType == 1
                                                          ? TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary)
                                                          : TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerTertiary),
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
                                                  border: Border.all(color: ColorWrapper.borderDefault),
                                                  borderRadius: BorderRadius.circular(8)),
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                children: [
                                                  Flexible(
                                                    child: Padding(
                                                      padding: const EdgeInsets.only(left: 16),
                                                      child: Text(
                                                        state.downloadLink,
                                                        maxLines: 1,
                                                        style: TextStyleWrapper.textStyle600(color: ColorWrapper.onLayerPrimary, fontSize: 14),
                                                      ),
                                                    ),
                                                  ),
                                                  const Gap(8),
                                                  InkWell(
                                                      onTap: () {
                                                        Clipboard.setData(ClipboardData(text: state.downloadLink));
                                                        ScaffoldMessenger.of(context).showSnackBar(
                                                          const SnackBar(content: Text('Copied to clipboard')),
                                                        );
                                                      },
                                                      child: Padding(
                                                        padding: const EdgeInsets.all(8.0),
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
                                                if (state.downloadLink.isEmpty) {
                                                  ToastMessage.toastMessage(
                                                      context: context,
                                                      toastWrapperType: ToastWrapperType.danger,
                                                      toastPosition: ToastPosition.top,
                                                      title: "Alert",
                                                      subTitle: "No Data Found",
                                                      action: () {
                                                        Navigator.pop(context);
                                                      });
                                                } else {
                                                  openDownloadLink(state.downloadLink);
                                                }
                                              },
                                            )
                                          ],
                                        ),
                                        const Gap(16),
                                        Container(
                                          decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: ColorWrapper.hitachiRed))),
                                          child: Text(
                                            "Preview link in a new tab",
                                            style: TextStyleWrapper.textStyle600(color: ColorWrapper.hitachiRed, fontSize: 14),
                                          ),
                                        ),
                                        const Gap(16),
                                      ],
                                    ));
                              }
                              return const Gap(0);
                            },
                          )
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void openDownloadLink(String url) {
    html.AnchorElement anchor = html.AnchorElement(href: url)
      ..target = 'blank'
      ..download = url.split('/').last; // sets filename for download
    anchor.click();
  }
}
