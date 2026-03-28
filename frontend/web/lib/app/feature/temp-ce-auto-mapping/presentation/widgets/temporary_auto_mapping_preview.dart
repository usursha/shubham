import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/accordion_wrapper/accordion_wrapper.dart';
import 'package:flutter_framework/app/feature/button_wrapper/button_wrapper.dart';
import 'package:flutter_framework/app/feature/button_wrapper/outline_button_wrapper.dart';
import 'package:flutter_framework/app/feature/scrollbar_wrapper/scrollbar_wrapper.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../domain/entities/temporary_auto_mapping_on_leave_ce.dart';
import '../bloc/temporary_auto_mapping/temporary_auto_mapping_bloc.dart';

class TemporaryAutoMappingPreview extends StatelessWidget {
  const TemporaryAutoMappingPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TemporaryAutoMappingBloc, TemporaryAutoMappingState>(
      builder: (context, state) {
        return Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          width: 988,
          height: 650,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: ColorWrapper.whiteColor,
          ),
          child: Column(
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
                            "${state.onLeaveCE?.fullName}’s temporary mapped details",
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
                      Column(
                        children: [
                          SizedBox(
                            width: 320,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                SfCircularChart(
                                  series: <DoughnutSeries<_ChartData, String>>[
                                    DoughnutSeries<_ChartData, String>(
                                      dataSource: context
                                          .read<TemporaryAutoMappingBloc>()
                                          .getCEsForPreview
                                          .map((e) => _ChartData(e.fullName, (e.mappedCount / (state.atms?.length ?? 1)) * 100, e.assignedColor))
                                          .toList(),
                                      xValueMapper: (_ChartData data, _) => data.category,
                                      yValueMapper: (_ChartData data, _) => data.value,
                                      dataLabelMapper: (_ChartData data, _) => '${data.category}: ${data.value}%',
                                      radius: '90%',
                                      innerRadius: '75%',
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
                                      "${state.atms?.where((atm) => atm.status).length}/${state.atms?.length}",
                                      style: TextStyleWrapper.textStyle600(color: ColorWrapper.onLayerPrimary, fontSize: 20),
                                    ),
                                  ],
                                )
                              ],
                            ),
                          ),
                          const Gap(16),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                "ATMs Remaining",
                                style: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerTertiary, fontSize: 15),
                              ),
                              const Gap(4),
                              Text(
                                "${(state.atms?.length ?? 0) - (state.atms?.where((atm) => atm.status).length ?? 0)}",
                                style: TextStyleWrapper.textStyle600(color: ColorWrapper.onLayerPrimary, fontSize: 20),
                              ),
                            ],
                          )
                        ],
                      ),
                      const Gap(16),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Text(
                                      "Total CEs Mapped",
                                      style: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerTertiary, fontSize: 15),
                                    ),
                                    const Gap(4),
                                    Text(
                                      "${context.read<TemporaryAutoMappingBloc>().getCEsForPreview.length}",
                                      style: TextStyleWrapper.textStyle600(color: ColorWrapper.onLayerPrimary, fontSize: 15),
                                    ),
                                  ],
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 17.0),
                                  child: _buildCompactDateRangeBadge(),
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
                                    children: List.generate(context.read<TemporaryAutoMappingBloc>().getCEsForPreview.length, (index) {
                                      final ce = context.read<TemporaryAutoMappingBloc>().getCEsForPreview[index];
                                      print('CE DETAILS :: $ce');
                                      return Container(
                                        margin: const EdgeInsets.only(bottom: 8),
                                        child: AccordionWrapper(
                                            controller: ExpansionTileController(),
                                            leading: Container(
                                              width: 20,
                                              height: 20,
                                              margin: const EdgeInsets.only(right: 8),
                                              color: ce.assignedColor,
                                            ),
                                            title: "",
                                            titleWidget: Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text(
                                                  ce.fullName,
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
                                                      "${ce.mappedCount}",
                                                      style: TextStyleWrapper.textStyle600(color: ColorWrapper.onLayerPrimary, fontSize: 15),
                                                    ),
                                                  ],
                                                )
                                              ],
                                            ),
                                            children: [
                                              Text(
                                                ce.assignedATMs.join(", "),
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
                        ),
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
                    OutlineButtonWrapper(
                        text: "Change Mapping",
                        onTap: () {
                          context.router.pop();
                        }),
                    const Gap(16),
                    ButtonWrapper(
                        text: "Confirm",
                        onTap: () {
                          context.read<TemporaryAutoMappingBloc>().add(SubmitCEMappingEvent(requestModel: UseCaseRequestModel(body: {})));
                        }),
                  ],
                ),
              )
            ],
          ),
        );
      },
    );
  }

  Widget _buildCompactDateRangeBadge() {
    return BlocSelector<TemporaryAutoMappingBloc, TemporaryAutoMappingState, TemporaryAutoMappingOnLeaveCE?>(
      selector: (state) {
        return state.onLeaveCE;
      },
      builder: (context, ce) {
        if (ce == null) return const SizedBox.shrink();
        return Container(
          decoration: BoxDecoration(
            color: const Color(0xFFE5E9FF),
            borderRadius: BorderRadius.circular(3),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          child: Text(
            "Date Range: ${ce.startRange} - ${ce.endRange}",
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyleWrapper.textStyle600(
              fontSize: 14,
              color: const Color(0xFF004596),
            ),
          ),
        );
      },
    );
  }

}

class _ChartData {
  final String category;
  final double value;
  final Color color;
  _ChartData(this.category, this.value, this.color);
}
