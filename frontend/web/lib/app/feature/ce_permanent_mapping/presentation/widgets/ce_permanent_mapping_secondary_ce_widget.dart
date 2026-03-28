import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/scrollbar_wrapper/scrollbar_wrapper.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/Common_Widgets/no_data_found_widget.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/presentation/bloc/ce_permanent_mapping/ce_permanent_mapping_bloc.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/presentation/widgets/secondary_ce_widget.dart';

class CePermanentMappingSecondaryCeWidget extends StatelessWidget {
  final CePermanentMappingBloc cePermanentMappingBloc;

  const CePermanentMappingSecondaryCeWidget({super.key, required this.cePermanentMappingBloc});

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
                "Select a CE from the list below to map",
                style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.controlTextColor),
              ),
            ),
            const Gap(8),
            BlocBuilder<CePermanentMappingBloc, CePermanentMappingState>(
              bloc: cePermanentMappingBloc,
              builder: (context, state) {
                if (state.secondaryCeStatus.isLoading || state.secondaryCeStatus.isInitial) {
                  return const SizedBox(height: 40, width: 100, child: Center(child: SmallCircularLoader()));
                }

                if (state.secondaryCeStatus.isSuccess) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        "Total CEs available : ",
                        style: TextStyleWrapper.textStyle400(fontSize: 14, color: ColorWrapper.onLayerTertiary),
                      ),
                      Text(
                        state.cePermanentMappingSecondaryCeEntity!.secondaryCEs.length.toString(),
                        style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerInteractive),
                      ),
                    ],
                  );
                }
                return const Gap(0);
              },
            )
          ],
        ),
        const Gap(8),
        BlocBuilder<CePermanentMappingBloc, CePermanentMappingState>(
          bloc: cePermanentMappingBloc,
          builder: (context, state) {
            if (state.secondaryCeStatus.isLoading || state.secondaryCeStatus.isInitial) {
              return Expanded(
                child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
                    // height: 80.h,
                    width: 65.w,
                    child: const Center(child: SmallCircularLoader())),
              );
            }

            if (state.secondaryCeStatus.isError) {
              return SizedBox(
                  height: 100,
                  child: Center(
                      child: Text(
                    state.errorMsg,
                    maxLines: 10,
                  )));
            }

            if (state.secondaryCeStatus.isSuccess) {
              if (state.cePermanentMappingSecondaryCeEntity == null) {
                return const NoDataFoundWidget();
              }
              return Expanded(
                child: ListView.builder(
                  shrinkWrap: true,
                  scrollDirection: Axis.vertical,
                  itemCount: state.cePermanentMappingSecondaryCeEntity!.secondaryCEs.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: SecondaryCeWidget(
                          width: double.infinity,
                          model: state.cePermanentMappingSecondaryCeEntity!.secondaryCEs[index],
                          cePermanentMappingBloc: cePermanentMappingBloc),
                    );
                  },
                ),
              );
            }
            return const Gap(0);
          },
        ),
        const Gap(8),
        HorizontalScrollbarWrapper(
          child: Row(
            children: [
              Text(
                "The",
                style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.chartIndigo),
              ),
              const Gap(8),
              SvgPicture.asset(
                "assets/images/distance_path_icon.svg",
                color: ColorWrapper.chartIndigo,
              ),
              const Gap(8),
              Text(
                "icon indicates the distance from CE's base to ATM site.",
                style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.chartIndigo),
              )
            ],
          ),
        )
      ],
    );
  }
}
