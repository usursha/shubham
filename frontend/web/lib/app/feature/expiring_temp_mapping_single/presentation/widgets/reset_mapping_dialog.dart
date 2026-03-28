import 'dart:developer';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/dropdown1_wrapper.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/models/dropdown_model.dart';
import 'package:flutter_framework/app/feature/text_field_wrapper/text_field_wrapper.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/data/models/atm_mapped_model.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/presentation/bloc/reset_mapping_bloc/reset_mapping_bloc.dart';

class ResetMappingDialogWidget extends StatefulWidget {
  const ResetMappingDialogWidget({super.key, required this.mappings});
  final List<AtmMappedModel> mappings;

  @override
  State<ResetMappingDialogWidget> createState() => _ResetMappingDialogWidgetState();
}

class _ResetMappingDialogWidgetState extends State<ResetMappingDialogWidget> {
  DropdownModel? selectedReason;
  final List<DropdownModel> items = [];
  // final items = [...List.generate(4, (index) => DropdownModel(title: 'Reason $index', value: '$index'))];

  @override
  Widget build(BuildContext context) {
    log('widgetLen: ${widget.mappings.length}');
    return SingleChildScrollView(
      child: Column(
        children: [
          BlocBuilder<ResetMappingBloc, ResetMappingState>(
            buildWhen: (previous, current) => previous.reasonsStatus != current.reasonsStatus,
            builder: (context, state) {
              if (state.reasonsStatus == BlocStatus.success) {
                if (items.isEmpty) {
                  _fillItems(
                    state.resetMappingReasonsEntity!.reasonsModel.reasons.map((e) => DropdownModel(title: e, value: e)).toList(),
                  );
                }
                return Dropdown1Wrapper(
                  label: 'Reason',
                  items: items,
                  width: 500,
                  selectedItem: selectedReason,
                  onChanged: (value) {
                    if (value != null) {
                      context.read<ResetMappingBloc>().add(SetSelectedReason(
                            reason: value.value.toLowerCase() == 'other' ? '' : value.value,
                          ));
                    }
                    setState(() {
                      selectedReason = value;
                    });
                  },
                );
              }
              return const SizedBox(
                height: 50,
              );
            },
          ),
          if (selectedReason?.value.toLowerCase() == 'other') const Gap(16),
          if (selectedReason?.value.toLowerCase() == 'other')
            TextFieldWrapper(
              controller: TextEditingController(),

              // isDisable: false,
              headingText: "Provide a reason for resetting.",
              hintText: "Enter text here...",
              maxLength: 100,
              fieldHeight: 40,
              onChanged: (val) {
                context.read<ResetMappingBloc>().add(SetSelectedReason(reason: val));
              },
            ),
          const Gap(16),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            // shrinkWrap: true,
            itemCount: widget.mappings.length,
            separatorBuilder: (context, index) => const SizedBox(
              height: 10,
            ),
            itemBuilder: (context, index) {
              return MiniPieChartWidget(data: widget.mappings[index], index: index + 1);
            },
          ),
        ],
      ),
    );
  }

  _fillItems(List<DropdownModel> newList) {
    items.clear();
    items.addAll(newList);
  }
}

class MiniPieChartWidget extends StatefulWidget {
  const MiniPieChartWidget({
    super.key,
    required this.data,
    required this.index,
  });
  final AtmMappedModel data;
  final int index;

  @override
  State<MiniPieChartWidget> createState() => _MiniPieChartWidgetState();
}

class _MiniPieChartWidgetState extends State<MiniPieChartWidget> {
  bool isExpanded = true;
  final colors = [
    const Color(0xffCDDC39),
    const Color(0xff00BCD4),
    const Color(0xffCD3497),
    const Color(0xff3F51B5),
    // Colors.redAccent,
    // Colors.green,
    // Colors.orange,
    // Colors.blueGrey,
    // Colors.purple,
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        color: ColorWrapper.backgroundColor,
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                '${widget.index}. ${widget.data.managerName}',
                style: TextStyleWrapper.textStyle500(
                  fontSize: 13,
                  color: ColorWrapper.textLightColor,
                ),
              ),
              Spacer(),
              Text(
                '${widget.data.totalAtmsAssigned} ATMs',
                style: TextStyleWrapper.textStyle500(
                  fontSize: 12,
                  color: ColorWrapper.textLightColor,
                ),
              ),
              Gap(8),
              InkWell(
                onTap: () {
                  setState(() {
                    isExpanded = !isExpanded;
                  });
                },
                child: Transform.rotate(
                  angle: isExpanded ? 3.14 : 0,
                  child: SvgPicture.asset('assets/images/down_arrow1.svg'),
                ),
              ),
            ],
          ),
          if (isExpanded) const Gap(8),
          if (isExpanded)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                    flex: 4,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: widget.data.temporaryExecutives.map((exec) {
                        final color = colors[widget.data.temporaryExecutives.indexOf(exec) % colors.length];
                        return MappedCEWidget(color: color, executive: exec);
                      }).toList(),
                    )),
                const Gap(16),
                Expanded(
                  flex: 3,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      color: ColorWrapper.whiteColor,
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        AspectRatio(
                          aspectRatio: 1,
                          child: PieChart(
                            PieChartData(
                                sectionsSpace: 2,
                                centerSpaceRadius: 40,
                                startDegreeOffset: 270,
                                borderData: FlBorderData(border: Border.all()),
                                sections: [
                                  ...List.generate(widget.data.temporaryExecutives.length, (index) {
                                    final exec = widget.data.temporaryExecutives[index];
                                    return PieChartSectionData(
                                      value: exec.mappedCount.toDouble(),
                                      color: colors[index % colors.length],
                                      radius: 15,
                                      showTitle: false,
                                    );
                                  }),

                                  // Unassigned slice
                                  if ((widget.data.totalAtms - widget.data.totalAtmsAssigned) > 0)
                                    PieChartSectionData(
                                      value: (widget.data.totalAtms - widget.data.totalAtmsAssigned).toDouble(),
                                      color: Colors.grey.shade300, // neutral color
                                      radius: 15,
                                      showTitle: false,
                                      borderSide: BorderSide.none,
                                    ),
                                ]),
                          ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'ATMs Assigned',
                              style: TextStyleWrapper.textStyle500(
                                fontSize: 10,
                                color: ColorWrapper.textLightColor,
                              ),
                            ),
                            Text(
                              '${widget.data.totalAtmsAssigned}/${widget.data.totalAtms}',
                              style: TextStyleWrapper.textStyle500(
                                fontSize: 14,
                              ),
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class MappedCEWidget extends StatelessWidget {
  const MappedCEWidget({
    super.key,
    required this.color,
    required this.executive,
  });

  final TemporaryExecutive executive;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        color: ColorWrapper.whiteColor,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2)),
              ),
              Gap(8),
              Text(
                executive.name,
                style: TextStyleWrapper.textStyle500(fontSize: 11),
              ),
              Spacer(),
              Text(
                " : ",
                style: TextStyleWrapper.textStyle500(
                  fontSize: 11,
                  color: ColorWrapper.textLightColor,
                ),
              ),
              Text(
                "${executive.mappedCount}",
                style: TextStyleWrapper.textStyle500(fontSize: 11),
              ),
              Gap(16),
            ],
          ),
        ],
      ),
    );
  }
}
