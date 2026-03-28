import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/enums/button_height.dart';
import 'package:flutter_framework/app/core/enums/message_type_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/button_wrapper/button_wrapper.dart';
import 'package:flutter_framework/app/feature/button_wrapper/outline_button_wrapper.dart';
import 'package:flutter_framework/app/feature/loader_wrapper/loader_wrapper.dart';
import 'package:flutter_framework/app/feature/show_dialog_wrapper/dialog_wrapper.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/data/models/active_leaves_model.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/presentation/bloc/reset_mapping_bloc/reset_mapping_bloc.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/presentation/bloc/temp_mapping_bloc/temp_mapping_bloc_bloc.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/presentation/widgets/atm_mapping_dialog.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/presentation/widgets/reset_mapping_dialog.dart';

class ActiveLeaveGrid extends StatelessWidget {
  ActiveLeaveGrid({
    super.key,
  });

  final LeaveSelectionController controller = LeaveSelectionController();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(height: 100.h),
        BlocBuilder<TempMappingBloc, TempMappingState>(
          buildWhen: (previous, current) => previous.activeLeavesStatus != current.activeLeavesStatus,
          builder: (context, state) {
            if (state.activeLeavesStatus == BlocStatus.initial || state.activeLeavesStatus == BlocStatus.loading) {
              return LoaderWrapper.circularLoader();
            } else if (state.activeLeavesStatus == BlocStatus.success) {
              // return Center(
              //   child: Text('success'),
              // );
              return LayoutBuilder(
                builder: (context, constraints) {
                  double width = constraints.maxWidth;

                  // Determine number of columns based on width
                  int crossAxisCount;
                  if (width >= 900) {
                    crossAxisCount = 3;
                  } else if (width >= 600) {
                    crossAxisCount = 2;
                  } else {
                    crossAxisCount = 1;
                  }
                  return Wrap(
                      runSpacing: 24,
                      spacing: 24,
                      children: List.generate(state.filteredActiveLeaves.length, (index) {
                        final item = state.filteredActiveLeaves[index];
                        return ValueListenableBuilder(
                          valueListenable: controller.selectedLeaves,
                          builder: (context, value, child) {
                            return ActiveLeaveCard(
                              activeLeave: item,
                              isSelected: value.contains(item.name),
                              onTap: () => controller.toggleSelection(item.name),
                              onViewDetail: () {
                                // showComingSoonDialog(context);
                                showDialog(
                                  context: context,
                                  builder: (dialogContext) {
                                    return BlocProvider.value(
                                      value: context.read<TempMappingBloc>(), // reuse the existing bloc
                                      child: AlertDialog(
                                        contentPadding: EdgeInsets.zero,
                                        backgroundColor: ColorWrapper.whiteColor,
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                        content: AtmMappedWidget(data: item.mapData, name: item.name),
                                      ),
                                    );
                                  },
                                );
                              },
                            );
                          },
                        );
                      }));
                },
              );
            } else if (state.activeLeavesStatus == BlocStatus.error) {
              return const Center(child: Text('failed to load'));
            }
            return const SizedBox.shrink();
          },
        ),
        Positioned(
          bottom: 0,
          child: ValueListenableBuilder(
            valueListenable: controller.selectedLeaves,
            builder: (context, value, child) {
              return Container(
                width: 95.w,
                child: Row(
                  children: [
                    Text('Selected CE Count : ', style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerTertiary)),
                    Text(value.length.toString(), style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerInteractive)),
                    Spacer(),
                    BlocConsumer<ResetMappingBloc, ResetMappingState>(
                      listenWhen: (previous, current) => previous.resetMappingStatus != current.resetMappingStatus,
                      listener: (context, state) {
                        if (state.resetMappingStatus == BlocStatus.success) {
                          DialogWrapper.display(
                              context: context,
                              onSubmitClick: () {},
                              onCancelClick: () {},
                              isButtonShow: false,
                              messageType: MessageType.success,
                              title: 'Reset Mapping Successful!',
                              subTitle: 'The temporary mapping of the following Channel Executives been reset successfully.',
                              child: Column(
                                  children: value
                                      .map((e) => Container(
                                            margin: EdgeInsets.symmetric(vertical: 4),
                                            padding: EdgeInsets.all(4),
                                            decoration: BoxDecoration(
                                              color: ColorWrapper.backgroundColor,
                                              borderRadius: BorderRadius.circular(4),
                                            ),
                                          ))
                                      .toList()));
                        }
                      },
                      builder: (context, resetState) {
                        return BlocBuilder<TempMappingBloc, TempMappingState>(
                          builder: (context, state) {
                            return OutlineButtonWrapper(
                              isDisable: value.isEmpty,
                              text: 'Reset Mapping',
                              onTap: () {
                                DialogWrapper.display(
                                  context: context,
                                  onSubmitClick: () {},
                                  isButtonShow: false,
                                  disableSubmit: resetState.selectedReason == null || resetState.selectedReason!.isEmpty,
                                  onCancelClick: () {
                                    // context.read<ResetMappingBloc>().add(ResetMapping(
                                    //     ceList: state.activeLeaveEntity?.activeLeaves
                                    //             .where((e) => value.contains(
                                    //                   e.name.toString(),
                                    //                 ))
                                    //             .map((e) => e.id.toString())
                                    //             .toList() ??
                                    //         []));

                                    context.pop();
                                  },
                                  messageType: MessageType.warning,

                                  submitButtonText: 'Yes',
                                  width: 550,
                                  title: 'Confirm Reset Mapping!',
                                  subTitle: 'Are you sure to reset temporary mapping of the following Channel Executive:',
                                  child: Expanded(
                                    child: BlocProvider.value(
                                      value: context.read<ResetMappingBloc>(),
                                      child: ResetMappingDialogWidget(
                                        mappings: state.activeLeaveEntity?.activeLeaves
                                                .where((e) => value.contains(
                                                      e.name.toString(),
                                                    ))
                                                .map((e) => e.mapData)
                                                .toList() ??
                                            [],
                                      ),
                                    ),
                                  ),
                                );
                              },
                              buttonHeight: ButtonHeight.small,
                              borderColor: ColorWrapper.activePressedBackgroundColor,
                              textColor: ColorWrapper.activePressedBackgroundColor,
                            );
                          },
                        );
                      },
                    ),
                    const Gap(12),
                    BlocBuilder<TempMappingBloc, TempMappingState>(
                      builder: (context, state) {
                        return ButtonWrapper(
                          isDisable: value.isEmpty,
                          text: 'Extend Mapping',
                          onTap: () {
                            context.read<ResetMappingBloc>().add(SetSelectedCE(
                                  selectedCes: state.activeLeaveEntity?.activeLeaves
                                          .where((e) => value.contains(
                                                e.name.toString(),
                                              ))
                                          .toList() ??
                                      [],
                                ));
                            context.pushRoute(
                              ExtendTempMappingRoute(
                                resetMappingBloc: context.read<ResetMappingBloc>(),
                              ),
                            );
                          },
                          buttonHeight: ButtonHeight.small,
                          buttonColor: ColorWrapper.activePressedBackgroundColor,
                        );
                      },
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class ActiveLeaveCard extends StatelessWidget {
  final ActiveLeave activeLeave;
  final bool isSelected;
  final VoidCallback onTap;
  final VoidCallback onViewDetail;

  const ActiveLeaveCard({super.key, required this.activeLeave, required this.isSelected, required this.onTap, required this.onViewDetail});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: 400,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: isSelected ? ColorWrapper.activePressedBackgroundColor : Colors.white, width: 1),
          ),
          child: // Card content
              Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InkWell(
                onTap: () => onTap(),
                child: Padding(
                  padding: const EdgeInsets.all(16.0).copyWith(bottom: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(activeLeave.name, style: TextStyleWrapper.textStyle600(fontSize: 16)),
                          const Spacer(),
                          Column(
                            children: [
                              const SizedBox(
                                height: 2,
                              ),
                              SvgPicture.asset('assets/images/name_card_icon.svg'),
                            ],
                          ),
                          Gap(4),
                          Text(activeLeave.id.toString(), style: TextStyleWrapper.textStyle500(fontSize: 16, color: ColorWrapper.textLightColor)),
                          Gap(30),
                        ],
                      ),
                      Gap(8),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SvgPicture.asset('assets/images/map_icon.svg'),
                          const Gap(4),
                          Expanded(child: Text(activeLeave.location, maxLines: 2, style: TextStyleWrapper.textStyle500(fontSize: 14))),
                        ],
                      ),
                      const Gap(8),
                      Container(
                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(4), color: ColorWrapper.backgroundColor),
                        padding: const EdgeInsets.all(5),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 2,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Date Range', style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.textLightColor)),
                                  Gap(4),
                                  Text(
                                    '${formatDate(activeLeave.startDate)}-${formatDate(activeLeave.endDate)}',
                                    style: TextStyleWrapper.textStyle500(fontSize: 14, color: ColorWrapper.darkBlueColor),
                                  ),
                                ],
                              ),
                            ),
                            Container(color: Colors.grey, margin: EdgeInsets.only(right: 10), width: 0.4, height: 40),
                            Gap(10),
                            Expanded(
                              flex: 1,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('ATMs Mapped', style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.textLightColor)),
                                  Gap(4),
                                  Text(activeLeave.atmsMapped.toString(), style: TextStyleWrapper.textStyle600(fontSize: 14)),
                                ],
                              ),
                            ),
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
                          Text(" ${activeLeave.temporaryExecutives}"),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Container(width: 100.w, height: 0.4, color: ColorWrapper.borderColor),
              InkWell(
                onTap: onViewDetail,
                child: Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        Text('View Details', style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.activePressedBackgroundColor)),
                        Spacer(),
                        SvgPicture.asset('assets/images/arrow.svg', color: ColorWrapper.activePressedBackgroundColor),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        // Checkbox in top-right corner
        Positioned(
          top: 8,
          right: 8,
          child: Checkbox(activeColor: ColorWrapper.activePressedBackgroundColor, value: isSelected, onChanged: (_) => onTap()),
        ),
      ],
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

// controller.dart
class LeaveSelectionController {
  final ValueNotifier<List<String>> selectedLeaves = ValueNotifier([]);

  void toggleSelection(String leave) {
    final current = List<String>.from(selectedLeaves.value);
    if (current.contains(leave)) {
      current.remove(leave);
    } else {
      current.add(leave);
    }
    selectedLeaves.value = current;
  }
}
