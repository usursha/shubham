import 'dart:developer';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/button_height.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/avatar_wrapper/avtar_wrapper.dart';
import 'package:flutter_framework/app/feature/button_wrapper/button_wrapper.dart';
import 'package:flutter_framework/app/feature/button_wrapper/outline_button_wrapper.dart';
import 'package:flutter_framework/app/feature/date_range_picker_wrapper/seperate_date_range_picker_wrapper.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:ops360/app/core/boot_up/injection_container.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/data/models/active_leaves_model.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/presentation/bloc/reset_mapping_bloc/reset_mapping_bloc.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/presentation/widgets/atm_mapping_dialog.dart';

@RoutePage(name: "ExtendTempMappingRoute")
class ExtendTempMappingPage extends StatefulWidget {
  const ExtendTempMappingPage({
    super.key,
    required this.resetMappingBloc,
  });
  final ResetMappingBloc resetMappingBloc;

  @override
  State<ExtendTempMappingPage> createState() => _ExtendTempMappingPageState();
}

class _ExtendTempMappingPageState extends State<ExtendTempMappingPage> {
  late List<ActiveLeave> selectedCEs;

  @override
  void initState() {
    // resetMappingBloc = ResetMappingBloc(
    //   resetMappingUsecase: serviceLocator(),
    //   resetMappingResonsUsecase: serviceLocator(),
    //   extendMappingUsecase: serviceLocator(),
    // );
    // selectedCEs = resetMappingBloc.state.selectedCEs;
    super.initState();
  }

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
    return BlocProvider.value(
      value: widget.resetMappingBloc,
      child: BlocBuilder<ResetMappingBloc, ResetMappingState>(
        builder: (context, state) {
          log('reasons: ${state.resetMappingReasonsEntity?.reasonsModel.reasons}');
          selectedCEs = state.selectedCEs;
          return ResponsiveSizer(
            context: context,
            builder: (p0, p1, p2) {
              return Scaffold(
                backgroundColor: ColorWrapper.backgroundColor,
                body: Padding(
                  padding: const EdgeInsets.only(left: 16, right: 44, top: 24, bottom: 16),
                  child: Stack(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          InkWell(
                            onTap: () {
                              // context.replaceRoute(const ExpiringTempMappingRoute());
                              context.pop();
                            },
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "Index of Temporary Mapped Channel Executives.",
                                  style: TextStyleWrapper.textStyle400(
                                    fontSize: 14,
                                    color: ColorWrapper.textLightColor,
                                  ),
                                ),
                                const Gap(8),
                                SvgPicture.asset('assets/images/arrow_outline_right.svg')
                              ],
                            ),
                          ),
                          const Gap(32),
                          Text(
                            "Extend temporary Channel Executive mapping",
                            style: TextStyleWrapper.textStyle600(fontSize: 20, color: ColorWrapper.onLayerPrimary),
                          ),
                          const Gap(4),
                          Text(
                            "Assign and track temporary channel executives mapped to ATMs during leaves or unavailability.",
                            style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerSecondary),
                          ),
                          const Gap(16),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                'Selected CE\'s : ${selectedCEs.length}',
                                style: TextStyleWrapper.textStyle500(),
                              ),
                              Gap(8),
                              Wrap(
                                children: selectedCEs
                                    .map(
                                      (e) => Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8.0,
                                          vertical: 4,
                                        ),
                                        margin: const EdgeInsets.only(
                                          right: 12,
                                        ),
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            color: ColorWrapper.textBlueColor,
                                          ),
                                          borderRadius: BorderRadius.circular(20),
                                          color: ColorWrapper.blueBGColor,
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text(
                                              e.name,
                                              style: TextStyleWrapper.textStyle600(
                                                fontSize: 14,
                                              ),
                                            ),
                                            const Gap(4),
                                            InkWell(
                                              onTap: () {
                                                selectedCEs.removeWhere((ce) => ce.name == e.name);
                                                widget.resetMappingBloc.add(SetSelectedCE(selectedCes: selectedCEs));
                                              },
                                              child: const Stack(
                                                alignment: Alignment.center,
                                                children: [
                                                  Icon(
                                                    Icons.circle_outlined,
                                                    color: ColorWrapper.textBlueColor,
                                                    size: 20,
                                                  ),
                                                  Icon(
                                                    Icons.close,
                                                    color: ColorWrapper.textBlueColor,
                                                    size: 13,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    )
                                    .toList(),
                              ),
                            ],
                          ),
                          const Gap(16),
                          Expanded(
                            child: SizedBox(
                              width: 70.w,
                              child: ListView.separated(
                                itemCount: selectedCEs.length,
                                separatorBuilder: (context, index) => const SizedBox(
                                  height: 16,
                                ),
                                itemBuilder: (context, index) {
                                  final selectedCE = selectedCEs[index];
                                  final startDate = DateTime.parse(selectedCE.startDate);
                                  return Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(8),
                                        color: ColorWrapper.whiteColor,
                                      ),
                                      margin: index == selectedCEs.length - 1 ? const EdgeInsets.only(bottom: 300) : null,
                                      width: 500,
                                      padding: const EdgeInsets.all(12),
                                      child: Column(
                                        children: [
                                          Row(
                                            children: [
                                              AvatarWrapper().initialsAvatar(
                                                  text: "AA", radius: 28, backgroundColor: Colors.black, textColor: Colors.white, fontSize: 20),
                                              Gap(8),
                                              Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    selectedCE.name,
                                                    style: TextStyleWrapper.textStyle600(
                                                      fontSize: 15,
                                                    ),
                                                  ),
                                                  Gap(4),
                                                  Row(
                                                    mainAxisSize: MainAxisSize.min,
                                                    children: [
                                                      SvgPicture.asset(
                                                        'assets/images/name_card_icon.svg',
                                                      ),
                                                      const Gap(4),
                                                      Text(
                                                        selectedCE.id.toString(),
                                                        style: TextStyleWrapper.textStyle500(
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                      Gap(12),
                                                      Container(
                                                        color: Colors.grey,
                                                        height: 20,
                                                        width: 1,
                                                      ),
                                                      Gap(8),
                                                      SvgPicture.asset(
                                                        'assets/images/map_icon.svg',
                                                      ),
                                                      const Gap(4),
                                                      Text(
                                                        selectedCE.location.split(' ').first.toString(),
                                                        style: TextStyleWrapper.textStyle500(
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                    ],
                                                  )
                                                ],
                                              ),
                                              Gap(32),
                                              Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(4),
                                                  color: ColorWrapper.blueBGColor,
                                                ),
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      "Date Range: ",
                                                      style: TextStyleWrapper.textStyle400(
                                                        fontSize: 14,
                                                      ),
                                                    ),
                                                    Text(
                                                      "${formatDate(selectedCE.startDate)} - ${formatDate(selectedCE.endDate)}        ",
                                                      style: TextStyleWrapper.textStyle600(
                                                        fontSize: 14,
                                                        color: ColorWrapper.textBlueColor,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Gap(12),
                                              Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    children: [
                                                      Text(
                                                        'Total temporary ATMs Assigned ',
                                                        style: TextStyleWrapper.textStyle500(
                                                          fontSize: 14,
                                                          color: ColorWrapper.textLightColor,
                                                        ),
                                                      ),
                                                      Text(
                                                        ': ${selectedCE.atmsMapped}',
                                                        style: TextStyleWrapper.textStyle600(
                                                          fontSize: 14,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  Gap(4),
                                                  Row(
                                                    children: [
                                                      Text(
                                                        'Total CEs Mapped                          ',
                                                        style: TextStyleWrapper.textStyle500(
                                                          fontSize: 14,
                                                          color: ColorWrapper.textLightColor,
                                                        ),
                                                      ),
                                                      Text(
                                                        ': ${selectedCE.temporaryExecutives}',
                                                        style: TextStyleWrapper.textStyle600(
                                                          fontSize: 14,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                              Spacer(),
                                              TextButton(
                                                onPressed: () {
                                                  showDialog(
                                                    context: context,
                                                    builder: (dialogContext) {
                                                      return AlertDialog(
                                                        contentPadding: EdgeInsets.zero,
                                                        backgroundColor: ColorWrapper.whiteColor,
                                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                                        content: AtmMappedWidget(data: selectedCE.mapData, name: selectedCE.name),
                                                      );
                                                    },
                                                  );
                                                },
                                                child: Text(
                                                  'View Details',
                                                  style: TextStyleWrapper.textStyle600(
                                                    color: ColorWrapper.activePressedBackgroundColor,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          const Divider(
                                            thickness: 0.5,
                                          ),
                                          Row(
                                            crossAxisAlignment: CrossAxisAlignment.end,
                                            children: [
                                              SeparateDateRangePickerWrapper(
                                                onChange: (start, end) {
                                                  print('start Date : $start');
                                                  print('end Date : $end');
                                                },
                                                minDate: DateTime(2020),
                                                maxDate: DateTime(2030),
                                                startLabel: 'Start Date',
                                                endLabel: 'End Date',
                                                enablePastDate: true,
                                                initialStartDate: startDate,
                                                initialEndDate: DateTime.tryParse(selectedCE.endDate),
                                                disableStart: true,

                                                boxWidth: 250, // optional, width of each date box
                                              ),
                                              const Spacer(),
                                              OutlineButtonWrapper(
                                                text: 'Reset',
                                                onTap: () {},
                                              ),
                                              const Gap(12),
                                              ButtonWrapper(
                                                text: 'Extend',
                                                onTap: () {},
                                              ),
                                            ],
                                          )
                                        ],
                                      ));
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                      Positioned(
                        bottom: 0,
                        child: Container(
                          width: 95.w,
                          child: Row(
                            children: [
                              // Text('Selected CE Count : ',
                              //     style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerTertiary)),
                              // Text(value.length.toString(),
                              //     style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerInteractive)),
                              Spacer(),
                              OutlineButtonWrapper(
                                isDisable: state.selectedCEs.length <= 1,
                                text: 'Reset All',
                                onTap: () {},
                                buttonHeight: ButtonHeight.small,
                                borderColor: ColorWrapper.activePressedBackgroundColor,
                                textColor: ColorWrapper.activePressedBackgroundColor,
                              ),
                              const Gap(12),
                              ButtonWrapper(
                                isDisable: state.selectedCEs.length <= 1,
                                text: 'Extend All',
                                onTap: () {
                                  //     DialogWrapper.display(
                                  //   context: context,
                                  //   onSubmitClick: () {},
                                  //   onCancelClick: () {},
                                  //   messageType: MessageType.warning,
                                  //   submitButtonText: 'Yes',
                                  //   width: 550,
                                  //   title: 'Confirm Reset Mapping!',
                                  //   subTitle: 'Are you sure to reset temporary mapping of the following Channel Executive:',
                                  //   // height:
                                  //   // width: 600,
                                  //   // height: 900,
                                  //   child: Expanded(
                                  //     child: BlocProvider.value(
                                  //       value: context.read<ResetMappingBloc>(),
                                  //       child: ResetMappingDialogWidget(
                                  //         mappings: state.activeLeaveEntity?.activeLeaves
                                  //                 .where((e) => value.contains(
                                  //                       e.name.toString(),
                                  //                     ))
                                  //                 .map((e) => e.mapData)
                                  //                 .toList() ??
                                  //             [],
                                  //       ),
                                  //     ),
                                  //   ),
                                  // );
                                },
                                buttonHeight: ButtonHeight.small,
                                buttonColor: ColorWrapper.activePressedBackgroundColor,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
