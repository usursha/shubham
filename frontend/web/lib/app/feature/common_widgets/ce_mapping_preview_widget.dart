import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/accordion_wrapper/accordion_wrapper.dart';
import 'package:flutter_framework/app/feature/button_wrapper/button_wrapper.dart';
import 'package:flutter_framework/app/feature/button_wrapper/outline_button_wrapper.dart';
import 'package:flutter_framework/app/feature/no_data_found_wrapper.dart';
import 'package:flutter_framework/app/feature/scrollbar_wrapper/scrollbar_wrapper.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:ops360/app/core/models/mapping_preview_model.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class CeMappingPreviewWidget extends StatelessWidget {
  final CeMappingPreviewModel ceMappingPreviewModel;
  final String title, subtitle;
  final Function() changeMappingClickEvent;
  final Function() submitMappingClickEvent;
  final bool isLoading;
  final Widget? leaveDateWidget;
  final bool showRemainingATMsCount;
  const CeMappingPreviewWidget(
      {super.key,
      required this.ceMappingPreviewModel,
      required this.title,
      this.isLoading = false,
      required this.subtitle,
      required this.changeMappingClickEvent,
      required this.submitMappingClickEvent,
      this.showRemainingATMsCount = false,
      this.leaveDateWidget});

  @override
  Widget build(BuildContext context) {
    // Your percentage data
    final List<_ChartData> data = List.generate(ceMappingPreviewModel.ceAtmMappedList.length, (index) {
      final percent = (ceMappingPreviewModel.ceAtmMappedList[index].atms.split(",").length.toDouble() / ceMappingPreviewModel.totalAtm) * 100;
      print(
          "percent $percent || ${ceMappingPreviewModel.totalAtm} of ${ceMappingPreviewModel.ceAtmMappedList[index].atms.split(",").length} => (${ceMappingPreviewModel.ceAtmMappedList[index].atms.split(",").length.toDouble() / ceMappingPreviewModel.totalAtm}) *  ${100}");
      return _ChartData(ceMappingPreviewModel.ceAtmMappedList[index].ceName, percent, ColorWrapper.chartColors[index]);
    });

    // Calculate total so far
    double total = data.fold(0, (prev, e) => prev + e.value);

    // Add remaining slice if < 100
    if (total < 100) {
      data.add(_ChartData('Remaining', 100 - total, ColorWrapper.layerLevel0));
    }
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
                        title,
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
                if (subtitle.isNotEmpty) ...[
                  const Gap(8),
                  Text(
                    subtitle,
                    style: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerSecondary, fontSize: 14),
                  ),
                ],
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
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            SfCircularChart(
                              palette: ColorWrapper.chartColors,
                              series: <DoughnutSeries<_ChartData, String>>[
                                DoughnutSeries<_ChartData, String>(
                                  dataSource: data,
                                  xValueMapper: (_ChartData d, _) => d.category,
                                  yValueMapper: (_ChartData d, _) => d.value,
                                  pointColorMapper: (_ChartData d, _) => d.color,
                                  dataLabelMapper: (_ChartData d, _) => d.category == 'Remaining' ? '' : '${d.value}%',
                                  // dataLabelSettings: const DataLabelSettings(isVisible: true),
                                  radius: '90%',
                                  innerRadius: '70%', // thickness of donut
                                ),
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
                                  "${ceMappingPreviewModel.mappedAtm}/${ceMappingPreviewModel.totalAtm}",
                                  style: TextStyleWrapper.textStyle600(color: ColorWrapper.onLayerPrimary, fontSize: 20),
                                ),
                              ],
                            )
                          ],
                        ),
                        if (showRemainingATMsCount && ((ceMappingPreviewModel.totalAtm - ceMappingPreviewModel.mappedAtm) > 0)) ...[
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
                                "${ceMappingPreviewModel.totalAtm - ceMappingPreviewModel.mappedAtm}",
                                style: TextStyleWrapper.textStyle600(color: ColorWrapper.onLayerPrimary, fontSize: 20),
                              ),
                            ],
                          )
                        ]
                      ],
                    ),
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
                              children: [
                                Text(
                                  "Total CEs Mapped",
                                  style: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerTertiary, fontSize: 15),
                                ),
                                const Gap(4),
                                Text(
                                  ceMappingPreviewModel.ceAtmMappedList.length.toString(),
                                  style: TextStyleWrapper.textStyle600(color: ColorWrapper.onLayerPrimary, fontSize: 20),
                                ),
                              ],
                            ),
                            leaveDateWidget ?? const Gap(0)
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
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: ceMappingPreviewModel.ceAtmMappedList.isEmpty
                                    ? [const SizedBox(height: 350, child: NoDataFoundWrapper())]
                                    : List.generate(ceMappingPreviewModel.ceAtmMappedList.length, (index) {
                                        CeAtmMappedList mappedData = ceMappingPreviewModel.ceAtmMappedList[index];
                                        return Container(
                                          margin: const EdgeInsets.only(bottom: 8),
                                          child: AccordionWrapper(
                                              controller: ExpansionTileController(),
                                              leading: Container(
                                                width: 20,
                                                height: 20,
                                                margin: const EdgeInsets.only(right: 8),
                                                color: ColorWrapper.chartColors[index],
                                              ),
                                              title: "",
                                              titleWidget: Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Text(
                                                    mappedData.ceName,
                                                    maxLines: 20,
                                                    style: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerPrimary, fontSize: 14),
                                                  ),
                                                  Row(
                                                    children: [
                                                      Text(
                                                        "Mapped",
                                                        style: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerTertiary, fontSize: 14),
                                                      ),
                                                      const Gap(4),
                                                      Text(
                                                        mappedData.atms.split(",").length.toString(),
                                                        style: TextStyleWrapper.textStyle600(color: ColorWrapper.onLayerPrimary, fontSize: 14),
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
                OutlineButtonWrapper(text: "Change Mapping", onTap: changeMappingClickEvent),
                const Gap(16),
                ButtonWrapper(
                  text: "Confirm",
                  onTap: submitMappingClickEvent,
                  isLoading: isLoading,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class _ChartData {
  final String category;
  final double value;
  final Color color;
  _ChartData(this.category, this.value, this.color);
}
