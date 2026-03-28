import 'package:ceworkflow/app/core/boot_up/injection_container.dart';
import 'package:ceworkflow/app/feature/absent_request/presentation/bloc/absent_request_bloc.dart';
import 'package:ceworkflow/app/feature/absent_request/presentation/bloc/absent_request_event.dart';
import 'package:ceworkflow/app/feature/absent_request/presentation/bloc/absent_request_state.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/button_wrapper/button_wrapper.dart';
import 'package:flutter_framework/app/feature/calendar_wrapper/time_range_picker_wrapper.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/app_dropdown.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/models/dropdown_model.dart';
import 'package:flutter_framework/app/feature/scrollbar_wrapper/scrollbar_wrapper.dart';
import 'package:flutter_framework/app/feature/text_field_wrapper/text_field_wrapper.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

class AbsentRequestPage extends StatefulWidget {
  const AbsentRequestPage({super.key});

  @override
  State<AbsentRequestPage> createState() => _AbsentRequestPageState();
}

class _AbsentRequestPageState extends State<AbsentRequestPage> {
  late AbsentRequestBloc absentRequestBloc;
  TextEditingController remarkController = TextEditingController();
  TextEditingController dateController = TextEditingController();

  @override
  void initState() {
    super.initState();
    absentRequestBloc = AbsentRequestBloc(
        absentRequestAbsentSlotUseCase: serviceLocator(),
        absentRequestReasonUseCase: serviceLocator(),
        absentRequestSubmitLeaveUseCase: serviceLocator(),
        absentRequestLeaveTypeUseCase: serviceLocator())
      ..add(AbsentRequestReasonEvent())
      ..add(AbsentRequestLeaveTypeEvent())
      ..add(AbsentRequestAbsentSlotEvent());
    dateController.text = DateFormat('dd MMM yyyy').format(DateTime.now()).toString();
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveSizer(
        context: context,
        builder: (context, orientation, screenType) {
          return Scaffold(
              backgroundColor: ColorWrapper.backgroundColor,
              appBar: AppBar(
                leadingWidth: 48,
                leading: InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 16, top: 16, left: 16),
                    child: SvgPicture.asset(
                      "assets/figma_2/icons/back_arrow.svg",
                      width: 20.sp,
                      height: 20.sp,
                    ),
                  ),
                ),
                title: Text(
                  "Absence Request",
                  style: TextStyleWrapper.textStyle600(color: ColorWrapper.appBarTitleColor, fontSize: 16.sp),
                ),
              ),
              bottomNavigationBar: Padding(
                padding: EdgeInsets.all(16),
                child: BlocConsumer<AbsentRequestBloc, AbsentRequestState>(
                  bloc: absentRequestBloc,
                  listener: (context, state) {
                    print("Listener ${state.submitLeaveStatus}");
                  },
                  builder: (context, state) {
                    return ButtonWrapper(
                      text: "Submit",
                      isLoading: state.submitLeaveStatus == BlocStatus.loading,
                      isDisable: !state.submitButtonEnable,
                      buttonColor: ColorWrapper.layerSecondary,
                      onTap: !state.submitButtonEnable
                          ? () {}
                          : () {
                              absentRequestBloc
                                  .add(AbsentRequestSubmitLeaveEvent(remark: remarkController.text, startTime: "", endTime: "", context: context));
                            },
                    );
                  },
                ),
              ),
              body: VerticalScrollbarWrapper(
                child: Container(
                  width: 100.w,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  child: Container(
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), color: Colors.white),
                    padding: EdgeInsets.all(16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextFieldWrapper(
                          controller: dateController,
                          headingText: "Date",
                          hintText: "Enter Here",
                          isDisable: true,
                          suffixIcon: "assets/figma_2/icons/calendar.svg",
                        ),
                        const Gap(16),
                        BlocBuilder<AbsentRequestBloc, AbsentRequestState>(
                          bloc: absentRequestBloc,
                          builder: (context, state) {
                            print("Leave Type state.selectedLeaveType ${state.selectedLeaveType == null ? "null" : state.selectedLeaveType!.title}");
                            return AppDropdown(
                                buttonTitle: "Leave Type",
                                isLoading: state.leaveTypeStatus.isLoading || state.leaveTypeStatus.isInitial,
                                list: state.absentRequestLeaveTypeEntity == null
                                    ? []
                                    : state.absentRequestLeaveTypeEntity!.leaveTypeList.map((item) {
                                        return DropdownModel(title: item.name, value: item.srno.toString());
                                      }).toList(),
                                selectedValue: state.selectedLeaveType,
                                onChange: (value) {
                                  print("Leave Type ${value.title}");
                                  absentRequestBloc.add(AbsentRequestLeaveTypeDropdownEvent(leaveType: value));
                                },
                                buttonWidth: 100.w - 48,
                                title: "Select Leave Type");
                          },
                        ),
                        const Gap(16),
                        BlocBuilder<AbsentRequestBloc, AbsentRequestState>(
                          bloc: absentRequestBloc,
                          builder: (context, state) {
                            return AppDropdown(
                                buttonTitle: "Reason",
                                isLoading: state.reasonStatus.isLoading || state.reasonStatus.isInitial,
                                list: state.absentRequestReasonEntity == null
                                    ? []
                                    : state.absentRequestReasonEntity!.reasonList.map((item) {
                                        return DropdownModel(title: item.name, value: item.srno.toString());
                                      }).toList(),
                                selectedValue: state.selectedReason,
                                onChange: (value) {
                                  absentRequestBloc.add(AbsentRequestReasonDropdownEvent(reason: value));
                                },
                                buttonWidth: 100.w - 48,
                                title: "Select Reason");
                          },
                        ),
                        const Gap(16),
                        BlocBuilder<AbsentRequestBloc, AbsentRequestState>(
                          bloc: absentRequestBloc,
                          builder: (context, state) {
                            return AppDropdown(
                              buttonTitle: "Absence Slot",
                              isLoading: state.absentSlotStatus.isLoading || state.absentSlotStatus.isInitial,
                              list: state.absentRequestAbsentSlotEntity == null
                                  ? []
                                  : state.absentRequestAbsentSlotEntity!.absentSlotList.map((item) {
                                      return DropdownModel(title: item.name, value: item.srno.toString());
                                    }).toList(),
                              selectedValue: state.selectedAbsentSlot,
                              onChange: (value) {
                                absentRequestBloc.add(AbsentRequestAbsentSlotDropdownEvent(absentSlot: value));
                              },
                              buttonWidth: 100.w - 48,
                              title: "Select Absent Type",
                            );
                          },
                        ),
                        const Gap(16),
                        BlocBuilder<AbsentRequestBloc, AbsentRequestState>(
                          bloc: absentRequestBloc,
                          builder: (context, state) {
                            if (state.selectedAbsentSlot != null && state.selectedAbsentSlot!.title.toUpperCase().contains("OTHER")) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text(
                                    "Time Range",
                                    style: TextStyleWrapper.textStyle400(fontSize: 14, color: ColorWrapper.onLayerSecondary),
                                  ),
                                  const Gap(4),
                                  TimeRangePickerWrapper(
                                    bottomSheetHeight: 440,
                                    title: "Select Time Range",
                                    child: Container(
                                      height: 40,
                                      width: 100.w - 48,
                                      padding: EdgeInsets.symmetric(horizontal: 12),
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(8), border: Border.all(color: ColorWrapper.borderDefault)),
                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            state.displayTime.isEmpty ? "Select" : state.displayTime,
                                            style: TextStyleWrapper.textStyle600(
                                                fontSize: 14,
                                                color: state.displayTime.isNotEmpty ? ColorWrapper.onLayerPrimary : ColorWrapper.onLayerTertiary),
                                          ),
                                          SvgPicture.asset("assets/figma_2/icons/clock_icon.svg")
                                        ],
                                      ),
                                    ),
                                    onSubmit: (startTime, endTime) {
                                      print("startEnd $startTime - $endTime");
                                      absentRequestBloc.add(AbsentRequestTimeRangeEvent(startTime: startTime, endTime: endTime));
                                    },
                                  ),
                                  const Gap(16),
                                ],
                              );
                            }
                            return const Gap(0);
                          },
                        ),
                        TextFieldWrapper(
                          controller: remarkController,
                          headingText: "Remarks",
                          hintText: "Enter Here",
                          maxLines: 2,
                          maxLength: 250,
                        )
                      ],
                    ),
                  ),
                ),
              ));
        });
  }
}
