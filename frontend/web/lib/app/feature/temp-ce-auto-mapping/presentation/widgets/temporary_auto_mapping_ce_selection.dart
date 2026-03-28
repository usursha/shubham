import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:gap/gap.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/Common_Widgets/no_data_found_widget.dart';

import 'package:ops360/app/feature/temp-ce-auto-mapping/presentation/widgets/temporary_auto_mapping_ce_item.dart';

import '../bloc/temporary_auto_mapping/temporary_auto_mapping_bloc.dart';

class TemporaryAutoMappingCESelection extends StatelessWidget {
  const TemporaryAutoMappingCESelection({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Text(
                "Selected CE’s for mapping.",
                style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.controlTextColor),
              ),
            ),
            const Gap(8),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "Total CEs available : ",
                  style: TextStyleWrapper.textStyle400(fontSize: 14, color: ColorWrapper.onLayerTertiary),
                ),
                BlocSelector<TemporaryAutoMappingBloc, TemporaryAutoMappingState, int>(
                  selector: (state) {
                    return state.availableCEs?.length ?? 0;
                  },
                  builder: (context, ceCount) {
                    return Text(
                      "$ceCount",
                      style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerInteractive),
                    );
                  },
                ),
              ],
            )
          ],
        ),
        const Gap(8),
        BlocBuilder<TemporaryAutoMappingBloc, TemporaryAutoMappingState>(
        
          builder: (context, state) {
            if (state.cesLoadingStatus.isLoading || state.cesLoadingStatus.isInitial) {
              return Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
                  height: 80.h,
                  width: 65.w,
                  child: const Center(child: SmallCircularLoader()));
            }

            if (state.cesLoadingStatus.isError) {
              return SizedBox(
                  height: 100,
                  child: Center(
                      child: Text(
                    state.errorMessage ?? "Something went wrong",
                    maxLines: 10,
                  )));
            }

            if (state.cesLoadingStatus.isSuccess) {
              if (state.availableCEs == null) {
                return const NoDataFoundWidget();
              }
              return Expanded(
                child: ListView.builder(
                  shrinkWrap: true,
                  scrollDirection: Axis.vertical,
                  itemCount: state.availableCEs!.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: TemporaryAutoMappingCEItem(
                        width: double.infinity,
                        ce: state.availableCEs![index],
                      ),
                    );
                  },
                ),
              );
            }
            return const Gap(0);
          },
        ),
      ],
    );
  }
}
