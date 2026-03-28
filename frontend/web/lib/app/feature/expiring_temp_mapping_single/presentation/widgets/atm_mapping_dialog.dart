import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_framework/app/core/enums/button_height.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/button_wrapper/button_wrapper.dart';
import 'package:flutter_framework/app/feature/button_wrapper/outline_button_wrapper.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/data/models/atm_mapped_model.dart';

class AtmMappedWidget extends StatelessWidget {
  final AtmMappedModel data;
  final String name;

  final bool isUpcomming;

  const AtmMappedWidget({
    super.key,
    required this.data,
    required this.name,
    this.isUpcomming = false,
  });

  String formatDate(String dateString) {
    try {
      final DateTime parsedDate = DateTime.parse(dateString);
      final DateFormat formatter = DateFormat("dd MMM yyyy");
      return formatter.format(parsedDate);
    } catch (e) {
      return dateString; // fallback if parsing fails
    }
  }

  @override
  Widget build(BuildContext context) {
    final executives = data.temporaryExecutives;

    // Assign distinct colors for each CE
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

    return SizedBox(
      width: 70.w,
      height: 85.h,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 8,
              horizontal: 12,
            ).copyWith(bottom: 0),
            child: Row(
              children: [
                Text(
                  '$name\'s temporary mapped details',
                  style: TextStyleWrapper.textStyle600(fontSize: 18),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () {
                    context.pop();
                  },
                  icon: SvgPicture.asset(
                    'assets/images/close_icon.svg',
                    color: Colors.black,
                  ),
                )
              ],
            ),
          ),
          const Divider(),

          // Row with PieChart + Legend
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // PieChart
                Expanded(
                  flex: 3,
                  child: Column(
                    children: [
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          const SizedBox(
                            width: double.maxFinite,
                            height: 400,
                          ),
                          AspectRatio(
                            aspectRatio: 1,
                            child: PieChart(
                              PieChartData(
                                  sectionsSpace: 2,
                                  centerSpaceRadius: 100,
                                  startDegreeOffset: 270,
                                  borderData: FlBorderData(border: Border.all()),
                                  sections: [
                                    ...List.generate(executives.length, (index) {
                                      final exec = executives[index];
                                      return PieChartSectionData(
                                        value: exec.mappedCount.toDouble(),
                                        color: colors[index % colors.length],
                                        radius: 30,
                                        showTitle: false,
                                      );
                                    }),

                                    // Unassigned slice
                                    if ((data.totalAtms - data.totalAtmsAssigned) > 0)
                                      PieChartSectionData(
                                        value: (data.totalAtms - data.totalAtmsAssigned).toDouble(),
                                        color: Colors.grey.shade300, // neutral color
                                        radius: 30,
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
                                'Total ATMs Assigned',
                                style: TextStyleWrapper.textStyle500(
                                  fontSize: 14,
                                  color: ColorWrapper.textLightColor,
                                ),
                              ),
                              Text(
                                '${data.totalAtmsAssigned}/${data.totalAtms}',
                                style: TextStyleWrapper.textStyle500(
                                  fontSize: 20,
                                ),
                              )
                            ],
                          ),
                          if ((data.totalAtms - data.totalAtmsAssigned) > 0)
                            Positioned(
                              bottom: 0,
                              child: SizedBox(
                                height: 50,
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      'ATMs Remaining',
                                      style: TextStyleWrapper.textStyle500(
                                        fontSize: 14,
                                        color: ColorWrapper.textLightColor,
                                      ),
                                    ),
                                    Text(
                                      '${data.totalAtms - data.totalAtmsAssigned}',
                                      style: TextStyleWrapper.textStyle500(
                                        fontSize: 20,
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                        ],
                      ),
                      const Spacer(),
                    ],
                  ),
                ),

                const SizedBox(width: 16),

                // Legend + CE details
                Expanded(
                  flex: 5,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 12, bottom: 12, top: 8),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Text(
                              'Total CEs Mapped: ',
                              style: TextStyleWrapper.textStyle600(
                                color: ColorWrapper.textLightColor,
                                fontSize: 14,
                              ),
                            ),
                            Text(
                              '${data.temporaryExecutives.length}',
                              style: TextStyleWrapper.textStyle600(
                                fontSize: 14,
                              ),
                            ),
                            const Spacer(),
                            if (!isUpcomming)
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(4),
                                  color: ColorWrapper.blueBGColor,
                                ),
                                child: Row(
                                  children: [
                                    Text(
                                      "Date Range: ",
                                      style: TextStyleWrapper.textStyle400(
                                        fontSize: 14,
                                      ),
                                    ),
                                    Text(
                                      "${formatDate(data.dateRange.startDate)} - ${formatDate(data.dateRange.endDate)}",
                                      style: TextStyleWrapper.textStyle400(
                                        fontSize: 14,
                                        color: ColorWrapper.textBlueColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            if (isUpcomming)
                              OutlineButtonWrapper(
                                buttonHeight: ButtonHeight.small,
                                textColor: ColorWrapper.textColor,
                                isDisable: data.totalAtmsAssigned == 0,
                                text: data.totalAtmsAssigned == 0 ? 'Reset Mapped CEs' : 'Modify Mapped CEs',
                                onTap: () {},
                              ),
                            const SizedBox(height: 16),
                          ],
                        ),
                        const Gap(12),
                        Expanded(
                          child: Container(
                            width: 100.w,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              color: ColorWrapper.backgroundColor,
                            ),
                            padding: const EdgeInsets.only(top: 5),
                            child: executives.isEmpty
                                ? Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SvgPicture.asset('assets/images/empty_ce_icon.svg'),
                                      const Gap(16),
                                      Text(
                                        'There are no CEs mapped yet, click on the button below to initiate mapping.',
                                        style: TextStyleWrapper.textStyle600(fontSize: 12),
                                      )
                                    ],
                                  )
                                : SingleChildScrollView(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: executives.map((exec) {
                                        final color = colors[executives.indexOf(exec) % colors.length];
                                        return MappedCEWidget(color: color, executive: exec);
                                      }).toList(),
                                    ),
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (isUpcomming)
            Padding(
              padding: const EdgeInsets.all(12).copyWith(top: 0),
              child: Row(
                children: [
                  const Spacer(),
                  ButtonWrapper(
                    buttonColor: ColorWrapper.activePressedBackgroundColor,
                    text: data.totalAtms == data.totalAtmsAssigned
                        ? 'Modify Mapping'
                        : data.totalAtmsAssigned > 0
                            ? 'Continue Mapping'
                            : 'Initiate Mapping',
                    onTap: () {},
                  ),
                ],
              ),
            )
        ],
      ),
    );
  }
}

class MappedCEWidget extends StatefulWidget {
  const MappedCEWidget({
    super.key,
    required this.color,
    required this.executive,
  });

  final TemporaryExecutive executive;
  final Color color;

  @override
  State<MappedCEWidget> createState() => _MappedCEWidgetState();
}

class _MappedCEWidgetState extends State<MappedCEWidget> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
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
                decoration: BoxDecoration(color: widget.color, borderRadius: BorderRadius.circular(2)),
              ),
              Gap(8),
              Text(
                widget.executive.name,
                style: TextStyleWrapper.textStyle500(fontSize: 14),
              ),
              Spacer(),
              Text(
                "Mapped : ",
                style: TextStyleWrapper.textStyle500(
                  fontSize: 14,
                  color: ColorWrapper.textLightColor,
                ),
              ),
              Text(
                "${widget.executive.mappedCount}",
                style: TextStyleWrapper.textStyle500(fontSize: 14),
              ),
              Gap(16),
              InkWell(
                onTap: () {
                  setState(() {
                    isExpanded = !isExpanded;
                  });
                },
                child: SvgPicture.asset(
                  'assets/images/down_arrow1.svg',
                ),
              )
            ],
          ),
          if (isExpanded) const Gap(20),
          if (isExpanded)
            Text(
              widget.executive.ceCodes.toString().substring(1, widget.executive.ceCodes.toString().length - 1),
              maxLines: 3,
              style: TextStyleWrapper.textStyle400(
                fontSize: 14,
                color: ColorWrapper.textLightColor,
              ),
            ),
          // Wrap(
          //   spacing: 6,
          //   runSpacing: -4,
          //   children: widget.executive.ceCodes.map((code) {
          //     return
          //   }).toList(),
          // ),
        ],
      ),
    );
  }
}
