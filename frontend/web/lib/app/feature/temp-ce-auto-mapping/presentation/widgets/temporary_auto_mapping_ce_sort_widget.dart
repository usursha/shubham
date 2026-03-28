import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/dropdown_with_count_wrapper.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/models/dropdown_with_count_model.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ops360/app/feature/temp-ce-auto-mapping/presentation/bloc/model/temprary_auto_mapping_filter_selections.dart';
import 'package:ops360/app/feature/temp-ce-auto-mapping/presentation/bloc/temporary_auto_mapping/temporary_auto_mapping_bloc.dart';

class TemporaryAutoMappingCEDropdown extends StatelessWidget {
  const TemporaryAutoMappingCEDropdown({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TemporaryAutoMappingBloc, TemporaryAutoMappingState>(
      builder: (context, state) {
        final options = context.read<TemporaryAutoMappingBloc>().getCESortList;
        return WebDropdownWithCountWrapper(
          selectedValue: state.filterSelections.selectedCE,
          options: List<DropdownItemWithCountModel>.from(
            options.map((e) => DropdownItemWithCountModel(
                  id: e.userName ?? '',
                  displayText: e.fullName,
                  count: e.mappedCount,
                )),
          ),
          hintText: "Select assigned CE",
          onChanged: (value) {
            if (value == null) return;

            context.read<TemporaryAutoMappingBloc>().add(
                  UpdateTemporaryAutoMappingCESortOption(value: value),
                );
          },
        );
      },
    );
  }
}
