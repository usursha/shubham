import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/bloc_helpers/bloc_builder_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/autocomplete_text_field_wrapper/autocomplete_text_field_wrapper.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/models/dropdown_model.dart';
import 'package:gap/gap.dart';
import 'package:ops360/Common_Widgets/filter_widgets/filter_button.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/app/core/boot_up/injection_container.dart';
import 'package:ops360/app/feature/index_of_ce/presentation/widgets/ce_filter_dialog.dart';
import 'package:ops360/app/feature/index_of_ce/presentation/widgets/index_of_ce_data_table.dart';

import '../bloc/index-of-ce-index/index_of_ce_index_bloc.dart';

@RoutePage()
class IndexOfCEPage extends StatelessWidget {
  const IndexOfCEPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => IndexOfCEIndexBloc(
        cEsSearchDataUc: serviceLocator(),
        dateTimeUc: serviceLocator(),
        getIndexOfCe: serviceLocator(),
        ceFiltersUc: serviceLocator(),
      ),
      child: const __Body(),
    );
  }
}

class __Body extends StatefulWidget {
  const __Body();

  @override
  State<__Body> createState() => __BodyState();
}

class __BodyState extends State<__Body> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      context.read<IndexOfCEIndexBloc>()
        ..add(const GetFilters())
        ..add(const GetIndexOfCEsSearchData())
        ..add(const GetCES())
        ..add(const GetTransactionLastUpdatedDateTime());
    });
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveSizer(
      builder: (context, ori, sty) {
        return Scaffold(
          backgroundColor: ColorWrapper.controlBGColor,
          body: Padding(
            padding: const EdgeInsets.only(
              right: 44,
              bottom: 16,
              top: 24,
              left: 16,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Index of Channel Executive",
                      style: TextStyleWrapper.textStyle600(
                        color: ColorWrapper.blackColor1,
                        fontSize: 20,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "List of Channel Executives along with their respective details.",
                          style: TextStyleWrapper.textStyle400(
                            color: ColorWrapper.greyColorLight,
                            fontSize: 15,
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              "Total Number of CE’s : ",
                              style: TextStyleWrapper.textStyle400(
                                color: ColorWrapper.greyColorLight,
                                fontSize: 15,
                              ),
                            ),
                            BlocSelector<IndexOfCEIndexBloc, IndexOfCEIndexState, int>(
                              selector: (state) {
                                return state.data?.totalCount ?? 0;
                              },
                              builder: (context, count) {
                                return Text(
                                  "$count",
                                  style: TextStyleWrapper.textStyle400(
                                    color: ColorWrapper.activeBackgroundColor,
                                    fontSize: 15,
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                    Gap(16.px),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          spacing: 8,
                          children: [
                            BlocBuilder<IndexOfCEIndexBloc, IndexOfCEIndexState>(
                              builder: (context, state) {
                                return FilterButtonWidget(
                                  filterCount: state.filterSelection.filterCount,
                                  onTap: () {
                                    showDialog(
                                      context: context,
                                      builder: (ctx) {
                                        return AlertDialog(
                                          contentPadding: EdgeInsets.zero,
                                          backgroundColor: ColorWrapper.whiteColor,
                                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                          content: BlocProvider.value(
                                            value: context.read<IndexOfCEIndexBloc>(),
                                            child: CEFilterDialog(
                                              filterVarsTemp: state.filterSelection,
                                            ),
                                          ),
                                        );
                                      },
                                    );
                                  },
                                );
                              },
                            ),
                            BlocBuilderWrapper<IndexOfCEIndexBloc, IndexOfCEIndexState>(
                              customStatusExtractor: (state) => state.searchStatus,
                              onSuccess: (context, state) {
                                return AutocompleteTextFieldWrapper(
                                  suffixWidget: state.searchStatus.isLoading ? const SmallCircularLoader() : null,
                                  inputFormatters: [],
                                  items: state.searchList.map((e) {
                                    return DropdownModel(title: e, value: e);
                                  }).toList(),
                                  onChanged: (value) {
                                    final update = context.read<IndexOfCEIndexBloc>().state.filterSelection.copyWith(search: value.value);
                                    context.read<IndexOfCEIndexBloc>()
                                      ..add(UpdateFilterSelection(update))
                                      ..add(const GetCES());
                                  },
                                  onFieldSubmitted: (value) {
                                    final update = context.read<IndexOfCEIndexBloc>().state.filterSelection.copyWith(search: value);
                                    context.read<IndexOfCEIndexBloc>()
                                      ..add(UpdateFilterSelection(update))
                                      ..add(const GetCES());
                                  },
                                  controller: TextEditingController(),
                                );
                              },
                            )
                          ],
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              "Sampati Txn. Last Updated : ",
                              style: TextStyleWrapper.textStyle400(
                                color: ColorWrapper.greyColorLight,
                                fontSize: 15,
                              ),
                            ),
                            BlocSelector<IndexOfCEIndexBloc, IndexOfCEIndexState, String>(
                              selector: (state) {
                                return state.txnLastUpdateTime ?? '-';
                              },
                              builder: (context, dTime) {
                                return Text(
                                  dTime,
                                  style: TextStyleWrapper.textStyle400(
                                    color: ColorWrapper.activeBackgroundColor,
                                    fontSize: 15,
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                    Gap(16.px),
                  ],
                ),
                const Expanded(child: IndexOfCeDataTable()),
              ],
            ),
          ),
        );
      },
      context: context,
    );
  }
}
