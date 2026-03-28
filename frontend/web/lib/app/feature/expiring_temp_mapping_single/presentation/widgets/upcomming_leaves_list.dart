import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/button_wrapper/button_wrapper.dart';
import 'package:flutter_framework/app/feature/button_wrapper/outline_button_wrapper.dart';
import 'package:flutter_framework/app/feature/loader_wrapper/loader_wrapper.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/data/models/upcomming_leave_model.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/presentation/bloc/temp_mapping_bloc/temp_mapping_bloc_bloc.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/presentation/widgets/atm_mapping_dialog.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/presentation/widgets/progress_bar_widget.dart';

class UpcommingLeavesList extends StatefulWidget {
  const UpcommingLeavesList({
    super.key,
  });

  @override
  State<UpcommingLeavesList> createState() => _UpcommingLeavesListState();
}

class _UpcommingLeavesListState extends State<UpcommingLeavesList> {
  bool allSelected = false;

  void toggleSelection() {
    setState(() {
      allSelected = !allSelected;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TempMappingBloc, TempMappingState>(
      buildWhen: (previous, current) => previous.upcommingLeavesStatus != current.upcommingLeavesStatus,
      builder: (context, state) {
        if (state.upcommingLeavesStatus == BlocStatus.initial || state.upcommingLeavesStatus == BlocStatus.loading) {
          return LoaderWrapper.circularLoader();
        } else if (state.upcommingLeavesStatus == BlocStatus.success) {
          // return Center(
          //   child: Text('success'),
          // );
          return SingleChildScrollView(
            child: Wrap(
              runSpacing: 24,
              spacing: 24,
              children: List.generate(state.upcommingLeaveEntity!.ucommingLeaveModel.length, (index) {
                final item = state.filteredUpcommingLeaves[index];
                return UpcommingLeaveCard(
                  data: item,
                  onViewDetail: () {
                    showDialog(
                      context: context,
                      builder: (dialogContext) {
                        return BlocProvider.value(
                          value: context.read<TempMappingBloc>(), // reuse the existing bloc
                          child: AlertDialog(
                            contentPadding: EdgeInsets.zero,
                            backgroundColor: ColorWrapper.whiteColor,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                            content: AtmMappedWidget(
                              data: item.mapData,
                              name: item.name,
                              isUpcomming: true,
                            ),
                          ),
                        );
                      },
                    );
                  },
                );
              }),
            ),
          );
        } else if (state.upcommingLeavesStatus == BlocStatus.error) {
          return const Center(
            child: Text('failed to load'),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}

class UpcommingLeaveCard extends StatelessWidget {
  final UpcomingLeave data;
  final VoidCallback onViewDetail;

  const UpcommingLeaveCard({
    super.key,
    required this.data,
    required this.onViewDetail,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 400,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: // Card content
          Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0).copyWith(bottom: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    SvgPicture.asset(data.atmMapping.percentage != 100 ? 'assets/images/flag_icon.svg' : 'assets/images/unflag_icon.svg'),
                    Gap(8),
                    Text(
                      data.name,
                      style: TextStyleWrapper.textStyle600(fontSize: 16),
                    ),
                    Spacer(),
                    SvgPicture.asset('assets/images/name_card_icon.svg'),
                    Gap(4),
                    Text(
                      data.employeeId.toString(),
                      style: TextStyleWrapper.textStyle500(
                        fontSize: 16,
                        color: ColorWrapper.textLightColor,
                      ),
                    ),
                  ],
                ),
                Gap(8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SvgPicture.asset('assets/images/map_icon.svg'),
                    const Gap(4),
                    Expanded(
                        child: Text(
                      data.location,
                      maxLines: 2,
                      style: TextStyleWrapper.textStyle500(fontSize: 14),
                    )),
                  ],
                ),
                const Gap(8),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    color: ColorWrapper.backgroundColor,
                  ),
                  padding: const EdgeInsets.all(5),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Date Range',
                              style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.textLightColor),
                            ),
                            Gap(4),
                            Text(
                              '${formatDate(data.leavePeriod.from)}-${formatDate(data.leavePeriod.to)}',
                              style: TextStyleWrapper.textStyle500(
                                fontSize: 14,
                                color: ColorWrapper.darkBlueColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        color: Colors.grey,
                        margin: EdgeInsets.only(right: 4),
                        width: 0.4,
                        height: 40,
                      ),
                      const Gap(10),
                      Expanded(
                        flex: 1,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'ATMs Mapped',
                              style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.textLightColor),
                            ),
                            const Gap(4),
                            Text(
                              '${data.atmMapping.mapped} of ${data.atmMapping.total}',
                              style: TextStyleWrapper.textStyle600(fontSize: 14),
                            ),
                          ],
                        ),
                      ),
                      Gap(4),
                      ProgressBarWidget(
                        progressValue: data.atmMapping.percentage.toDouble(),
                      ),
                      Gap(4),
                    ],
                  ),
                ),
                Gap(8),
                Row(
                  children: [
                    Text(
                      "Temporary channel executives: ",
                      style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.textLightColor),
                    ),
                    Text(" ${data.executives}"),
                    Spacer(),
                    if (data.atmMapping.percentage == 100)
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.amber.withAlpha(70),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                        child: Text(
                          'Active in ${4}Hrs',
                          style: TextStyleWrapper.textStyle500(
                            fontSize: 12,
                            color: Colors.amber.shade700,
                          ),
                        ),
                      )
                    else if (data.atmMapping.percentage > 0)
                      SizedBox(
                        height: 20,
                        child: TextButton(
                            onPressed: () {
                              context.router.push(ModifyCeMappingRoute(userid: "mahesh.patil"));
                            },
                            child: Text('Modify',
                                style: TextStyleWrapper.textStyle700(
                                  fontSize: 14,
                                  color: ColorWrapper.activePressedBackgroundColor,
                                ).copyWith(
                                  decoration: TextDecoration.underline,
                                  decorationColor: ColorWrapper.activePressedBackgroundColor,
                                ))),
                      )
                    else
                      const SizedBox(
                        height: 20,
                      )
                  ],
                ),
              ],
            ),
          ),
          Container(
            width: 100.w,
            height: 0.4,
            color: ColorWrapper.borderColor,
          ),
          SizedBox(
            height: 60,
            child: Padding(
                padding: EdgeInsets.all(12),
                child: Row(
                  children: [
                    Expanded(
                        child: OutlineButtonWrapper(
                      text: 'View Details',
                      onTap: onViewDetail,
                      textColor: ColorWrapper.textColor,
                    )),
                    Gap(16),
                    Expanded(
                        child: ButtonWrapper(
                      text: data.atmMapping.percentage == 100
                          ? 'Modify Mapping'
                          : data.atmMapping.percentage > 0
                              ? 'Continue Mapping'
                              : 'Initiate Mapping',
                      onTap: () {},
                      buttonColor: ColorWrapper.activePressedBackgroundColor,
                    )),
                  ],
                )),
          )
        ],
      ),
    );
  }

  String formatDate(String dateString) {
    try {
      final DateTime parsedDate = DateTime.parse(dateString);
      return DateFormat("dd MMM yyyy").format(parsedDate);
    } catch (e) {
      // In case of invalid input, return the original string
      return dateString;
    }
  }
}
