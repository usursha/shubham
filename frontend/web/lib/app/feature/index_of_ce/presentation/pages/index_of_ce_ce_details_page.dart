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
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/app/core/boot_up/injection_container.dart';

import 'package:ops360/app/feature/index_of_ce/presentation/widgets/ce_details_atm_table.dart';

import '../bloc/ce_details/ce_details/ce_details_bloc.dart';
import '../bloc/ce_details/ce_details_chart/ce_details_chart_bloc.dart';
import '../widgets/ce_atm_filters_dialog.dart';
import '../widgets/ce_summary_widget.dart';
import '../widgets/index_of_ce_details_charts.dart';

@RoutePage()
class IndexOfCeCeDetailsPage extends StatelessWidget {
  const IndexOfCeCeDetailsPage({
    super.key,
    @QueryParam('name') this.name = '',
    @QueryParam('userId') this.userId = '',
  });

  final String userId;
  final String name;
  @override
  Widget build(BuildContext context) {
    return __Body(
      name: name,
      userId: userId,
    );
  }
}

class __Body extends StatefulWidget {
  const __Body({
    required this.name,
    required this.userId,
  });

  final String userId;
  final String name;

  @override
  State<__Body> createState() => ___BodyState();
}

class ___BodyState extends State<__Body> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      context.read<IndexOfCEDetailsBloc>()
        ..add(SetCE(widget.userId))
        ..add(const GetCESumamry())
        ..add(const GetCEATMFilters())
        ..add(const GetCEATMs())
        ..add(const GetCEATMSearchData());
    });
    context.read<CEDetailsChartBloc>()
      ..add(SetUserId(widget.userId))
      ..add(const GetCEATMTransactionSummary())
      ..add(const GetCeMtdUptime())
      ..add(const GetCEUpDownCount());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorWrapper.backgroundColor,
      // floatingActionButton: BlocBuilder<IndexOfAtmChartsBloc, IndexOfAtmChartsState>(builder: (context, state) {
      //   return Stack(
      //     children: [
      //       if (!state.isFloatIcon)
      //         Positioned(
      //           bottom: 1,
      //           right: 70,
      //           child: DownloadOptions(
      //             isLoadingXls: state.downloadExcelFileStatus.isLoading,
      //             isLoadingCsv: state.downloadCsvFileStatus.isLoading,
      //             onDownloadXls: () {
      //               context.read<IndexOfAtmChartsBloc>().add(const IOADownloadExcelFileEvent());
      //             },
      //             onDownloadCsv: () {
      //               context.read<IndexOfAtmChartsBloc>().add(const IOADownloadCsvFileEvent());
      //             },
      //           ),
      //         ),
      //       Positioned(
      //         bottom: 1,
      //         right: 10,
      //         child: FloatingActionButtonWidget(
      //           isFloatIcon: state.isFloatIcon,
      //           onPressed: () {
      //             context.read<IndexOfAtmChartsBloc>().add(IOAFlatIconButtonStatusEvent(isFlatIcon: !state.isFloatIcon));
      //           },
      //         ),
      //       ),
      //     ],
      //   );
      // }),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(0, 24, 28, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                "${widget.name} Profile Details",
                style: TextStyleWrapper.textStyle600(fontSize: 20, color: ColorWrapper.onLayerPrimary),
              ),
              const Gap(4),
              Text(
                "Respective details of the selected Channel Executive.",
                style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerSecondary),
              ),
              const Gap(24),
              const IndexOfCEChartsWidget(),
              const Gap(16),
              BlocBuilder<IndexOfCEDetailsBloc, IndexOfCEDetailsState>(
                // buildWhen: (previous, current) => previous.ceSummaryStatus != current.ceSummaryStatus || previous.ceSummary != current.ceSummary,
                builder: (context, state) {
                  if (state.ceSummaryStatus.isLoading) {
                    return const Center(
                      child: SmallCircularLoader(),
                    );
                  }
                  if (state.ceSummaryStatus.isError || state.ceSummary == null) {
                    return const SizedBox.shrink();
                  }
                  return CESummaryCard(
                    data: state.ceSummary!,
                  );
                },
              ),
              const Gap(24),
              Text(
                "List of ATMs",
                style: TextStyleWrapper.textStyle600(fontSize: 20, color: ColorWrapper.onLayerPrimary),
              ),
              const Gap(4),
              Text(
                "Summary of the list of ATMs assigned to the Channel Executive.",
                style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerSecondary),
              ),
              const Gap(24),
              Row(
                spacing: 8,
                children: [
                  BlocBuilder<IndexOfCEDetailsBloc, IndexOfCEDetailsState>(
                    builder: (context, state) {
                      return FilterButtonWidget(
                        filterCount: state.filterSelection.activeFilterCount,
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (ctx) {
                              return AlertDialog(
                                contentPadding: EdgeInsets.zero,
                                backgroundColor: ColorWrapper.whiteColor,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                content: BlocProvider.value(
                                  value: context.read<IndexOfCEDetailsBloc>(),
                                  child: CEATMsFilterDialogWidget(
                                    filterSelection: state.filterSelection,
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      );
                    },
                  ),
                  BlocBuilderWrapper<IndexOfCEDetailsBloc, IndexOfCEDetailsState>(
                    customStatusExtractor: (state) => state.searchStatus,
                    onSuccess: (context, state) {
                      return AutocompleteTextFieldWrapper(
                        inputFormatters: const [],
                        items: state.atmSearchData.map((e) {
                          return DropdownModel(title: e, value: e);
                        }).toList(),
                        onChanged: (value) {
                          final updatedFilters = context.read<IndexOfCEDetailsBloc>().state.filterSelection.copyWith(searchText: value.value);
                          context.read<IndexOfCEDetailsBloc>().add(UpdateCEATMFilterSelection(updatedFilters));
                          context.read<IndexOfCEDetailsBloc>().add(const GetCEATMs());
                        },
                        onFieldSubmitted: (value) {
                          final updatedFilters = context.read<IndexOfCEDetailsBloc>().state.filterSelection.copyWith(searchText: value);
                          context.read<IndexOfCEDetailsBloc>().add(UpdateCEATMFilterSelection(updatedFilters));
                          context.read<IndexOfCEDetailsBloc>().add(const GetCEATMs());
                        },
                        controller: TextEditingController(),
                      );
                    },
                  )
                ],
              ),
              const Gap(16),
              const CEDetailsATMTable(),
            ],
          ),
        ),
      ),
    );
  }
}
