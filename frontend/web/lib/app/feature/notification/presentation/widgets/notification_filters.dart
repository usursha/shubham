import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/bloc_helpers/bloc_builder_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/feature/autocomplete_text_field_wrapper/autocomplete_text_field_wrapper.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/models/dropdown_model.dart';
import 'package:ops360/Common_Widgets/filter_widgets/filter_button.dart';
import 'package:ops360/app/feature/notification/presentation/bloc/notification/notification_bloc.dart';
import 'package:ops360/app/feature/notification/presentation/widgets/notification_filter_dialog.dart';

import '../../../../../Common_Widgets/loaders.dart';

class NotificationFiltersSection extends StatelessWidget {
  const NotificationFiltersSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 8,
      children: [
        BlocBuilder<NotificationBloc, NotificationState>(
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
                        value: context.read<NotificationBloc>(),
                        child: NotificationFilterDialog(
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
        BlocBuilderWrapper<NotificationBloc, NotificationState>(
          customStatusExtractor: (state) => state.searchStatus,
          overrideBuild: (context, state) {
            return AutocompleteTextFieldWrapper(
                inputFormatters: [],
                suffixWidget: state.searchStatus.isLoading || state.searchStatus.isInitial ? const Center(child: SmallCircularLoader()) : null,
                items: state.searchSuggestions.map((e) {
                  return DropdownModel(title: e, value: e);
                }).toList(),
                onChanged: (value) {
                  final update =
                      context.read<NotificationBloc>().state.filterSelection.copyWith(pageSize: 10, currentPage: 1, searchQuery: value.value);
                  context.read<NotificationBloc>()
                    ..add(UpdateFilterSelectionEvent(filterSelection: update))
                    ..add(const GetNotificationsEvent());
                },
                onFieldSubmitted: (value) {
                  final update = context.read<NotificationBloc>().state.filterSelection.copyWith(pageSize: 10, currentPage: 1, searchQuery: value);
                  context.read<NotificationBloc>()
                    ..add(UpdateFilterSelectionEvent(filterSelection: update))
                    ..add(const GetNotificationsEvent());
                },
                controller: TextEditingController());
          },
        )
      ],
    );
  }
}
