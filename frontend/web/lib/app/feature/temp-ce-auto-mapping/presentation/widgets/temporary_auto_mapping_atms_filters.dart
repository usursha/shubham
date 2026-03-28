import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/feature/autocomplete_text_field_wrapper/autocomplete_text_field_wrapper.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/models/dropdown_model.dart';
import 'package:gap/gap.dart';
import '../bloc/temporary_auto_mapping/temporary_auto_mapping_bloc.dart';
import 'temporary_auto_mapping_ce_sort_widget.dart';
import 'temporary_auto_mapping_filter_dialog.dart';

import '../../../../../Common_Widgets/filter_widgets/filter_button.dart';

class TemporaryAutoMappingAtmsFilters extends StatelessWidget {
  const TemporaryAutoMappingAtmsFilters({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          children: [
            BlocSelector<TemporaryAutoMappingBloc, TemporaryAutoMappingState, int>(
              selector: (state) => state.filterSelections.activeFilterCount,
              builder: (context, filterAppliedCount) {
                return FilterButtonWidget(
                    filterCount: filterAppliedCount,
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (ctx) {
                          return AlertDialog(
                            contentPadding: EdgeInsets.zero,
                            backgroundColor: ColorWrapper.whiteColor,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                            content: BlocProvider.value(
                              value: context.read<TemporaryAutoMappingBloc>(),
                              child: const TemporaryAutoMappingFilterDialogWidget(),
                            ),
                          );
                        },
                      );
                    });
              },
            ),
            const Gap(16),
            BlocBuilder<TemporaryAutoMappingBloc, TemporaryAutoMappingState>(
              builder: (context, state) {
                final searchData = List<DropdownModel>.of((state.atms ?? []).map((e) => DropdownModel(title: e.atmCode, value: e.atmCode)));
                return AutocompleteTextFieldWrapper(
                  inputFormatters: const [],
                  items: searchData,
                  onChanged: (value) {
                    final bloc = context.read<TemporaryAutoMappingBloc>();
                    final updatedState = bloc.state.filterSelections.copyWith(pageNumber: 1, pageSize: 10, searchQuery: value.value);
                    bloc
                      ..add(UpdateSelectedFiltersEvent(filterSelections: updatedState))
                      ..add(const GetFilteredAndPaginatedATMsEvent());
                  },
                  onFieldSubmitted: (value) {
                    final bloc = context.read<TemporaryAutoMappingBloc>();
                    final updatedState = bloc.state.filterSelections.copyWith(pageNumber: 1, pageSize: 10, searchQuery: value);
                    bloc
                      ..add(UpdateSelectedFiltersEvent(filterSelections: updatedState))
                      ..add(const GetFilteredAndPaginatedATMsEvent());
                  },
                  controller: TextEditingController(),
                );
              },
            )
          ],
        ),
        const Gap(16),
       
        const TemporaryAutoMappingCEDropdown(),
      ],
    );
  }
}
