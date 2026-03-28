import 'dart:html' as html;

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/bloc_helpers/bloc_builder_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/enums/toast_type_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/autocomplete_text_field_wrapper/autocomplete_text_field_wrapper.dart';
import 'package:flutter_framework/app/feature/button_wrapper/button_wrapper.dart';
import 'package:flutter_framework/app/feature/data_table_wrapper/data_table_wrapper.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/models/dropdown_model.dart';
import 'package:flutter_framework/app/feature/loaders.dart';
import 'package:flutter_framework/app/feature/toast_message_wrapper/toast_message_wrapper.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:ops360/Common_Widgets/data_table_widgets/data_table_row_items.dart';
import 'package:ops360/app/core/boot_up/injection_container.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';
import 'package:ops360/app/feature/atm_wise_report/presentation/bloc/atm_wise_report/atm_wise_report_bloc.dart';
import 'package:ops360/app/feature/atm_wise_report/presentation/widgets/atmWiseReportFilterWidget.dart';
import 'package:ops360/app/feature/ce_wise_report/presentation/bloc/ticket_archive/ce_wise_report_bloc.dart';
import 'package:ops360/app/feature/leader_board/presentation/widgets/download_options_widget.dart';
import 'package:ops360/app/feature/leader_board/presentation/widgets/no_results_widget.dart';

@RoutePage()
class AtmWiseReportScreen extends StatefulWidget {
  const AtmWiseReportScreen({super.key});

  @override
  State<AtmWiseReportScreen> createState() => _AtmWiseReportScreenState();
}

class _AtmWiseReportScreenState extends State<AtmWiseReportScreen> {
  late AtmWiseReportBloc atmWiseReportBloc;
  late CeWiseReportBloc ceWiseReportBloc;
  int selectedFileType = 0;
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    atmWiseReportBloc = AtmWiseReportBloc(
        atmReportBulkDownloadUc: serviceLocator(),
        atmReportFilterUc: serviceLocator(),
        atmReportSearchUc: serviceLocator(),
        atmReportListUc: serviceLocator(),
        atmReportDownloadUc: serviceLocator());
    ceWiseReportBloc = CeWiseReportBloc(
      ceWiseReportDownloadDataUc: serviceLocator(),
        ceWiseReportDataUC: serviceLocator(),
        ceWiseReportFilterUC: serviceLocator(),
        ceWiseReportDateUC: serviceLocator(),
        ceWiseReportSearchDataUc: serviceLocator(),
        ceWiseReportExportUc: serviceLocator());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => atmWiseReportBloc..add(const LoadATMWiseFilterDataEvent()),
        ),
        BlocProvider(
          create: (context) => ceWiseReportBloc..add(const LoadCeWiseReportSearchDateEvent()),
        ),
      ],
      child: ResponsiveSizer(
        context: context,
        builder: (p0, p1, p2) {
          return BlocBuilderWrapper<AtmWiseReportBloc, AtmWiseReportState>(
            overrideBuild: (context, state) {
              return Stack(
                children: [
                  Scaffold(
                    backgroundColor: ColorWrapper.backgroundColor,
                    floatingActionButton: BlocBuilder<AtmWiseReportBloc, AtmWiseReportState>(builder: (context, state) {
                      if (state.reportGenerateStatus.isSuccess) {
                        return Stack(
                          children: [
                            if (!state.isFloatIcon)
                              Positioned(
                                bottom: 1,
                                right: 70,
                                child: DownloadOptions(
                                  isLoadingXls: state.downloadExcelFileStatus.isLoading,
                                  isLoadingCsv: state.downloadCsvFileStatus.isLoading,
                                  onDownloadXls: () {
                                    context.read<AtmWiseReportBloc>().add(const AtmWiseDownloadExcelFileEvent());
                                  },
                                  onDownloadCsv: () {
                                    context.read<AtmWiseReportBloc>().add(const AtmWiseDownloadCsvFileEvent());
                                  },
                                ),
                              ),
                            Positioned(
                              bottom: 1,
                              right: 10,
                              child: FloatingActionButtonWidget(
                                isFloatIcon: state.isFloatIcon,
                                onPressed: () {
                                  context.read<AtmWiseReportBloc>().add(AtmWiseFlatIconButtonStatusEvent(isFlatIcon: !state.isFloatIcon));
                                },
                              ),
                            ),
                          ],
                        );
                      }
                      return const SizedBox.shrink();
                    }),
                    body: Padding(
                      padding: const EdgeInsets.only(left: 16, right: 44, top: 24, bottom: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              InkWell(
                                onTap: () {
                                  context.router.navigate(const DownTicketsActionableReportRoute());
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
                              BlocBuilder<AtmWiseReportBloc, AtmWiseReportState>(
                                bloc: atmWiseReportBloc,
                                builder: (context, state) {
                                  if (state.isAdvanceSearch) {
                                    return InkWell(
                                      onTap: () {
                                        atmWiseReportBloc.add(const AdvanceSearchATMWiseClickEvent());
                                      },
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            "Uptime and Transaction Progress (ATM)",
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
                                "Uptime and Transaction Progress (ATM)",
                                style: TextStyleWrapper.textStyle600(fontSize: 20, color: ColorWrapper.onLayerPrimary),
                              ),
                            ],
                          ),
                          const Gap(4),
                          Text(
                            "View and analyze detailed reports to uncover insights and track performance.",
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
                                  AtmWiseReportFilterWidget(
                                    atmWiseReportBloc: atmWiseReportBloc,
                                  ),
                                  const Gap(24),
                                  BlocBuilder<AtmWiseReportBloc, AtmWiseReportState>(
                                    builder: (context, atmState) {
                                      if (!atmState.isAdvanceSearch) {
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
                                                    if (atmState.searchStatus.isLoading) {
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
                                                                  style: TextStyleWrapper.textStyle400(
                                                                      fontSize: 15, color: ColorWrapper.onLayerTertiary),
                                                                ),
                                                              ),
                                                              const SmallCircularLoader(),
                                                            ],
                                                          ));
                                                    }

                                                    if (atmState.searchStatus.isError) {
                                                      return SizedBox(
                                                          height: 40,
                                                          child: Center(
                                                              child: Text(
                                                            atmState.errorMsg,
                                                            maxLines: 10,
                                                          )));
                                                    }

                                                    if (atmState.searchStatus.isSuccess) {
                                                      if (atmState.atmReportSearchList.isEmpty) {
                                                        // return
                                                        return const Text("No Data Found");
                                                      }
                                                      return AutocompleteTextFieldWrapper(
                                                          maxWidth: 300,
                                                          inputFormatters: const [],
                                                          items: atmState.searchList.map((e) {
                                                            return DropdownModel(title: e, value: e);
                                                          }).toList(),
                                                          onChanged: (value) {
                                                            searchController.text = value.value;
                                                            // ceWiseReportBloc.add(LoadCeWiseReportLocalSearchEvent(
                                                            //   searchTerm: value.value,
                                                            // ));
                                                            atmWiseReportBloc.add(
                                                                GenerateATMWiseReport(context: context, pageNumber: 1, searchTerms: value.value));
                                                          },
                                                          onFieldSubmitted: (value) {
                                                            atmWiseReportBloc
                                                                .add(GenerateATMWiseReport(context: context, pageNumber: 1, searchTerms: value));
                                                          },
                                                          controller: searchController);
                                                    }
                                                    return const Gap(0);
                                                  },
                                                ),
                                                if (atmState.reportGenerateStatus.isSuccess)
                                                  BlocBuilder<CeWiseReportBloc, CeWiseReportState>(
                                                    builder: (context, state) {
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
                                                        return IntrinsicHeight(
                                                          child: Row(
                                                            mainAxisSize: MainAxisSize.min,
                                                            spacing: 16,
                                                            children: [
                                                              Text("Last Txn. Updated Date",
                                                                  style: TextStyleWrapper.textStyle400(
                                                                      fontSize: 14, color: ColorWrapper.onLayerTertiary)),
                                                              Text(state.ceWiseReportDateEntity!.lastTxnUpdatedDate,
                                                                  style: TextStyleWrapper.textStyle600(
                                                                      fontSize: 14, color: ColorWrapper.onLayerInteractive)),
                                                              VerticalDivider(
                                                                // height: 15,
                                                                width: 1,
                                                                color: ColorWrapper.onLayerTertiary,
                                                              ),
                                                              Text("MTD Uptime Updated Date",
                                                                  style: TextStyleWrapper.textStyle400(
                                                                      fontSize: 14, color: ColorWrapper.onLayerTertiary)),
                                                              Text(state.ceWiseReportDateEntity!.mtdUptimeUpdatedDate,
                                                                  style: TextStyleWrapper.textStyle600(
                                                                      fontSize: 14, color: ColorWrapper.onLayerInteractive)),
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
                                            Builder(
                                              builder: (context) {
                                                if (atmState.reportGenerateStatus.isLoading) {
                                                  return Container(
                                                      width: 100.w,
                                                      height: 300,
                                                      alignment: Alignment.center,
                                                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
                                                      child: const SmallCircularLoader());
                                                }

                                                if (atmState.reportGenerateStatus.isError) {
                                                  return SizedBox(
                                                      height: 40,
                                                      child: Center(
                                                          child: Text(
                                                        atmState.errorMsg,
                                                        maxLines: 10,
                                                      )));
                                                }

                                                if (atmState.reportGenerateStatus.isSuccess) {
                                                  if (atmState.atmReportListModel!.data.isEmpty) {
                                                    return const Center(child: NoResultsWidget());
                                                  }
                                                  return SizedBox(
                                                    child: DataTableWrapper(
                                                        columns: [
                                                          DataColumnWrapper(
                                                              child: Text(
                                                                "Current ATM \nID",
                                                                maxLines: 2,
                                                                style:
                                                                    TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                                                              ),
                                                              colSpan: 2),
                                                          DataColumnWrapper(
                                                              child: Text(
                                                                "Bank",
                                                                maxLines: 2,
                                                                style:
                                                                    TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                                                              ),
                                                              colSpan: 3),
                                                          DataColumnWrapper(
                                                              child: Text(
                                                                "MTD Uptime",
                                                                maxLines: 2,
                                                                style:
                                                                    TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                                                              ),
                                                              colSpan: 2),
                                                          DataColumnWrapper(
                                                              child: Text(
                                                                "Status",
                                                                maxLines: 1,
                                                                style:
                                                                    TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                                                              ),
                                                              colSpan: 2),
                                                          DataColumnWrapper(
                                                              child: Text(
                                                                "Site Type",
                                                                maxLines: 2,
                                                                style:
                                                                    TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                                                              ),
                                                              colSpan: 2),
                                                          DataColumnWrapper(
                                                              child: Text(
                                                                "PS ID",
                                                                maxLines: 2,
                                                                style:
                                                                    TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                                                              ),
                                                              colSpan: 2),
                                                          DataColumnWrapper(
                                                              child: Text(
                                                                "Live Date",
                                                                maxLines: 2,
                                                                style:
                                                                    TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                                                              ),
                                                              colSpan: 2),
                                                          DataColumnWrapper(
                                                              child: Text(
                                                                "Address",
                                                                maxLines: 2,
                                                                style:
                                                                    TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                                                              ),
                                                              colSpan: 3),
                                                          DataColumnWrapper(
                                                              child: Text(
                                                                "Channel Executives",
                                                                maxLines: 3,
                                                                style:
                                                                    TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                                                              ),
                                                              colSpan: 3),
                                                        ],
                                                        rows: atmState.atmReportListModel!.data.map((row) {
                                                          return DataRowWrapper(rows: [
                                                            DataCellWrapper(
                                                              child: DTRowStringItem(
                                                                title: row.atmId,
                                                              ),
                                                            ),
                                                            DataCellWrapper(
                                                              child: DTRowStringItem(
                                                                title: row.bankName,
                                                              ),
                                                            ),
                                                            DataCellWrapper(
                                                              child: DTRowStringItem(
                                                                title: row.uptime.toString(),
                                                              ),
                                                            ),
                                                            DataCellWrapper(
                                                              child: DTRowStringItem(
                                                                title: row.status,
                                                              ),
                                                            ),
                                                            DataCellWrapper(
                                                              child: DTRowStringItem(
                                                                title: row.site.toString(),
                                                              ),
                                                            ),
                                                            DataCellWrapper(
                                                              child: DTRowStringItem(
                                                                title: row.siteId.toString(),
                                                              ),
                                                            ),
                                                            DataCellWrapper(
                                                              child: DTRowStringItem(
                                                                title: row.installationDate.toString(),
                                                              ),
                                                            ),
                                                            DataCellWrapper(
                                                              child: DTRowStringItem(
                                                                title: row.address.toString(),
                                                              ),
                                                            ),
                                                            DataCellWrapper(
                                                              child: DTRowStringItem(
                                                                title: row.ceFullName.toString(),
                                                              ),
                                                            ),
                                                          ]);
                                                        }).toList(),
                                                        width: 100.w - 60,
                                                        perPageRecords: atmState.perPageRecords,
                                                        onChange: (pageNumber) {
                                                          print("onChange pageNumber $pageNumber");
                                                          atmWiseReportBloc.add(GenerateATMWiseReport(
                                                              context: context, pageNumber: pageNumber, searchTerms: searchController.text));
                                                        },
                                                        onPerPageChange: (perPage) {
                                                          atmWiseReportBloc.add(PerPageChangeATMWiseEvent(
                                                              perPage: perPage,
                                                              searchTerms: searchController.text,
                                                              context: context,
                                                              pageNumber: atmState.pageNumber));
                                                        },
                                                        currentPage: atmState.pageNumber,
                                                        totalRecords: atmState.atmReportListModel!.totalCounts,
                                                        context: context),
                                                  );
                                                }
                                                return const Gap(0);
                                              },
                                            )
                                          ],
                                        );
                                      }
                                      return const Gap(0);
                                    },
                                  ),
                                  BlocBuilder<AtmWiseReportBloc, AtmWiseReportState>(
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
                                                          atmWiseReportBloc.add(GetBulkDataATMWiseReport(context: context, format: "excel"));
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
                                                          atmWiseReportBloc.add(GetBulkDataATMWiseReport(context: context, format: "csv"));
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
                                                                style:
                                                                    TextStyleWrapper.textStyle600(color: ColorWrapper.onLayerPrimary, fontSize: 14),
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
                  ),
                  if (state.status.isLoading)
                    const Positioned.fill(
                      child: ModalBarrier(
                        dismissible: false,
                        color: Colors.black12,
                      ),
                    ),
                  if (state.status.isLoading)
                    const Center(
                      child: SmallCircularLoader(),
                    ),
                ],
              );
            },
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
