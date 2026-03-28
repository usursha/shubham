import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/accordion_wrapper/accordion_wrapper.dart';
import 'package:flutter_framework/app/feature/button_wrapper/button_wrapper.dart';
import 'package:flutter_framework/app/feature/button_wrapper/outline_button_wrapper.dart';
import 'package:flutter_framework/app/feature/loaders.dart';
import 'package:flutter_framework/app/feature/scrollbar_wrapper/scrollbar_wrapper.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/data/models/ce_permanent_mapping_submit_request_model.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/presentation/bloc/ce_permanent_mapping/ce_permanent_mapping_bloc.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class CePermanentMappingPreviewWidget extends StatelessWidget {
  final CePermanentMappingBloc cePermanentMappingBloc;

  const CePermanentMappingPreviewWidget({super.key, required this.cePermanentMappingBloc});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      width: 988,
      height: 650,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: ColorWrapper.whiteColor,
      ),
      child: BlocBuilder<CePermanentMappingBloc, CePermanentMappingState>(
        bloc: cePermanentMappingBloc,
        builder: (context, state) {
          if (state.mappingPreviewStatus.isLoading || state.mappingPreviewStatus.isInitial) {
            return Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
                height: 100.w > 1440 ? 480 : 230,
                width: 65.w,
                child: const Center(child: SmallCircularLoader()));
          }

          if (state.mappingPreviewStatus.isError) {
            return SizedBox(
                height: 100,
                child: Center(
                    child: Text(
                  state.errorMsg,
                  maxLines: 10,
                )));
          }

          if (state.mappingPreviewStatus.isSuccess) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Text(
                              "Confirm Permanent Mapping!",
                              style: TextStyleWrapper.textStyle600(color: ColorWrapper.onLayerPrimary, fontSize: 18),
                            ),
                          ),
                          const Gap(16),
                          InkWell(
                            onTap: () {
                              Navigator.pop(context);
                            },
                            child: SvgPicture.asset(
                              "assets/images/close_icon.svg",
                              width: 12.5,
                              height: 12.5,
                              color: ColorWrapper.onLayerTertiary,
                            ),
                          )
                        ],
                      ),
                      const Gap(8),
                      Text(
                        "Are you sure you want to permanently map ‘${state.selectedPrimaryCE}’ ATMs to the below assigned Channel Engineers",
                        style: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerSecondary, fontSize: 14),
                      ),
                      const Gap(12),
                    ],
                  ),
                ),
                const Divider(
                  color: ColorWrapper.borderDefault,
                ),
                const Gap(16),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 320,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              SfCircularChart(
                                series: <DoughnutSeries<_ChartData, String>>[
                                  DoughnutSeries<_ChartData, String>(
                                    dataSource: [
                                      _ChartData('Food', 35),
                                      _ChartData('Rent', 28),
                                      _ChartData('Travel', 34),
                                      _ChartData('Shopping', 52),
                                      _ChartData('Other', 20),
                                    ],
                                    xValueMapper: (_ChartData data, _) => data.category,
                                    yValueMapper: (_ChartData data, _) => data.value,
                                    dataLabelMapper: (_ChartData data, _) => '${data.category}: ${data.value}%',
                                    // dataLabelSettings: const DataLabelSettings(isVisible: true),
                                    radius: '90%',
                                    innerRadius: '75%', // thickness of donut
                                  )
                                ],
                              ),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    "Total ATMs Assigned",
                                    style: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerTertiary, fontSize: 15),
                                  ),
                                  const Gap(4),
                                  Text(
                                    "45/45",
                                    style: TextStyleWrapper.textStyle600(color: ColorWrapper.onLayerPrimary, fontSize: 20),
                                  ),
                                ],
                              )
                            ],
                          ),
                        ),
                        const Gap(16),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  "Total CEs Mapped",
                                  style: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerTertiary, fontSize: 15),
                                ),
                                const Gap(4),
                                Text(
                                  "4",
                                  style: TextStyleWrapper.textStyle600(color: ColorWrapper.onLayerPrimary, fontSize: 20),
                                ),
                              ],
                            ),
                            const Gap(8),
                            Container(
                              width: 600,
                              height: 420,
                              decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), color: ColorWrapper.layerLevel0),
                              child: VerticalScrollbarWrapper(
                                child: Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    children: List.generate(state.submitMappingRequestModel!.mappingList.length, (index) {
                                      MappingList mappedData = state.submitMappingRequestModel!.mappingList[index];
                                      return Container(
                                        margin: const EdgeInsets.only(bottom: 8),
                                        child: AccordionWrapper(
                                            controller: ExpansionTileController(),
                                            leading: Container(
                                              width: 20,
                                              height: 20,
                                              margin: const EdgeInsets.only(right: 8),
                                              color: ColorWrapper.chartPink,
                                            ),
                                            title: "",
                                            titleWidget: Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text(
                                                  mappedData.ceName,
                                                  maxLines: 20,
                                                  style: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerTertiary, fontSize: 14),
                                                ),
                                                Row(
                                                  children: [
                                                    Text(
                                                      "Mapped",
                                                      style: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerTertiary, fontSize: 15),
                                                    ),
                                                    const Gap(4),
                                                    Text(
                                                      mappedData.atms.split(",").length.toString(),
                                                      style: TextStyleWrapper.textStyle600(color: ColorWrapper.onLayerPrimary, fontSize: 15),
                                                    ),
                                                  ],
                                                )
                                              ],
                                            ),
                                            children: [
                                              Text(
                                                mappedData.atms,
                                                maxLines: 20,
                                                style: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerTertiary, fontSize: 14),
                                              ),
                                            ],
                                            onExpansionChange: (value) {}),
                                      );
                                    }).toList(),
                                  ),
                                ),
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                ),
                const Gap(16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      OutlineButtonWrapper(text: "Change Mapping", onTap: () {}),
                      const Gap(16),
                      ButtonWrapper(text: "Confirm", onTap: () {}),
                    ],
                  ),
                )
              ],
            );
          }
          return const Gap(0);
        },
      ),
    );
  }
}

class _ChartData {
  final String category;
  final double value;
  _ChartData(this.category, this.value);
}
