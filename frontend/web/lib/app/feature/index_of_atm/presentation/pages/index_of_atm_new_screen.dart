import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/bloc_helpers/bloc_builder_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/autocomplete_text_field_wrapper/autocomplete_text_field_wrapper.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/models/dropdown_model.dart';
import 'package:gap/gap.dart';
import 'package:ops360/Common_Widgets/filter_widgets/filter_button.dart';
import 'package:ops360/app/core/boot_up/injection_container.dart';
import 'package:ops360/app/feature/index_of_atm/presentation/bloc/index_of_atm/index_of_atm_bloc.dart';
import 'package:ops360/app/feature/index_of_atm/presentation/bloc/index_of_atm_charts/index_of_atm_charts_bloc.dart';
import 'package:ops360/app/feature/index_of_atm/presentation/widgets/Index_of_atm_filter_dialog_widget.dart';

import 'package:ops360/app/feature/index_of_atm/presentation/widgets/index_of_atm_charts.dart';
import 'package:ops360/app/feature/index_of_atm/presentation/widgets/index_of_atm_table.dart';
import 'package:ops360/app/feature/leader_board/presentation/widgets/download_options_widget.dart';

@RoutePage()
class IndexOfAtmNewScreen extends StatefulWidget {
  const IndexOfAtmNewScreen({super.key});

  @override
  State<IndexOfAtmNewScreen> createState() => _IndexOfAtmNewScreenState();
}

class _IndexOfAtmNewScreenState extends State<IndexOfAtmNewScreen> {
  final ScrollController scrollController = ScrollController(initialScrollOffset: -1, keepScrollOffset: true);
  final IndexOfAtmBloc indexOfAtmBloc =
      IndexOfAtmBloc(getAllATMListUc: serviceLocator(), ioaFilterDataUC: serviceLocator(), ioaGetSearchListUC: serviceLocator());

  late IndexOfAtmChartsBloc indexOfAtmChartsBloc;

  @override
  void initState() {
    super.initState();
    indexOfAtmBloc
      ..add(const GetIndexOfATMListEvent())
      ..add(const GetIndexOfATMFilterDataEvent())
      ..add(const GetSearchDataEvent());
    indexOfAtmChartsBloc = IndexOfAtmChartsBloc(
      getMachinesChartUC: serviceLocator(),
      getMTDUptimeChartUC: serviceLocator(),
      getTicketRaisedChartUC: serviceLocator(),
      getTargetMTDChartUC: serviceLocator(),
      getCeCountUC: serviceLocator(),
      ioaDownloadCsvUC: serviceLocator(),
      ioaDownloadExcelUC: serviceLocator(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => indexOfAtmBloc,
        ),
        BlocProvider(
          create: (context) => indexOfAtmChartsBloc
            ..add(const GetIOAMTDUptimeChartEvent())
            ..add(const GetIOAMachinesChartEvent())
            ..add(const GetIOATicketRaisedChartEvent())
            ..add(const GetIOATargetMTDChartEvent())
            ..add(const GetIOACeCountEvent()),
        ),
      ],
      child: Scaffold(
        backgroundColor: ColorWrapper.backgroundColor,
        floatingActionButton: BlocBuilder<IndexOfAtmChartsBloc, IndexOfAtmChartsState>(builder: (context, state) {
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
                      context.read<IndexOfAtmChartsBloc>().add(const IOADownloadExcelFileEvent());
                    },
                    onDownloadCsv: () {
                      context.read<IndexOfAtmChartsBloc>().add(const IOADownloadCsvFileEvent());
                    },
                  ),
                ),
              Positioned(
                bottom: 1,
                right: 10,
                child: FloatingActionButtonWidget(
                  isFloatIcon: state.isFloatIcon,
                  onPressed: () {
                    context.read<IndexOfAtmChartsBloc>().add(IOAFlatIconButtonStatusEvent(isFlatIcon: !state.isFloatIcon));
                  },
                ),
              ),
            ],
          );
        }),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(0, 24, 28, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Index of ATMs",
                      style: TextStyleWrapper.textStyle600(fontSize: 20, color: ColorWrapper.onLayerPrimary),
                    ),
                    BlocBuilderWrapper<IndexOfAtmChartsBloc, IndexOfAtmChartsState>(
                      buildWhen: (previous, current) => previous.ceCountStatus != current.ceCountStatus,
                      customStatusExtractor: (state) => state.ceCountStatus,
                      onSuccess: (context, state) {
                        return Text.rich(
                          TextSpan(children: [
                            const TextSpan(
                              text: "Total Number of CE’s",
                            ),
                            const WidgetSpan(
                                child: SizedBox(
                              width: 4,
                            )),
                            const TextSpan(
                              text: ":",
                            ),
                            const WidgetSpan(
                                child: SizedBox(
                              width: 4,
                            )),
                            TextSpan(
                              text: state.cmCountModel!.totalNoCe,
                              style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerInteractive),
                            ),
                          ]),
                          style: TextStyleWrapper.textStyle400(fontSize: 14, color: ColorWrapper.onLayerTertiary),
                        );
                      },
                    ),
                  ],
                ),
                const Gap(4),
                Text(
                  "List of ATMs along with their details.",
                  style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerSecondary),
                ),
                const Gap(24),
                const IndexOfAtmChartsWidget(),
                const Gap(24),
                Row(
                  spacing: 8,
                  children: [
                    BlocBuilder<IndexOfAtmBloc, IndexOfAtmState>(
                      builder: (context, state) {
                        return FilterButtonWidget(
                          filterCount: state.filterVars.appliedFilterCount,
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (ctx) {
                                return AlertDialog(
                                  contentPadding: EdgeInsets.zero,
                                  backgroundColor: ColorWrapper.whiteColor,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                  content: BlocProvider.value(
                                    value: indexOfAtmBloc,
                                    child: IndexOfAtmFilterDialogWidget(
                                      filterVarsTemp: state.filterVars.copyWith(),
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                        );
                      },
                    ),
                    BlocBuilderWrapper<IndexOfAtmBloc, IndexOfAtmState>(
                      customStatusExtractor: (state) => state.searchStatus,
                      onSuccess: (context, state) {
                        return AutocompleteTextFieldWrapper(
                            inputFormatters: [],
                            items: state.searchList.map((e) {
                              return DropdownModel(title: e, value: e);
                            }).toList(),
                            onChanged: (value) {
                              state.searchController.text = value.value;
                              indexOfAtmBloc.add(const GetIndexOfATMListEvent());
                            },
                            onFieldSubmitted: (value) {
                              state.searchController.text = value;
                              indexOfAtmBloc.add(const GetIndexOfATMListEvent());
                            },
                            controller: state.searchController);
                      },
                    )
                  ],
                ),
                const Gap(16),
                IndexOfAtmTable(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
