import 'dart:io';

import 'package:ceworkflow/app/data/enums/date_time_enum.dart';
import 'package:ceworkflow/app/data/enums/filter_type_enum.dart';
import 'package:ceworkflow/app/data/local/shared_preference.dart';
import 'package:ceworkflow/app/models/dashboard_models/update_ticket_remark_customer.dart';
import 'package:ceworkflow/app/models/dashboard_models/update_ticket_remark_owner_model.dart';
import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/dialog_utils.dart';
import 'package:ceworkflow/app/utils/res/colors.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/utils/values.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/update_ticket_down_call/update_ticket_remark_history_screen.dart';
import 'package:ceworkflow/app/view/shared/card_widget.dart';
import 'package:ceworkflow/app/view/shared/custom_date_picker.dart';
import 'package:ceworkflow/app/view/shared/date_time_picker_widget.dart';
import 'package:ceworkflow/app/view/shared/dropdown_widget.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/Creat_Task_Controllers/create_task_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/update_ticket_down_time_controller.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../../../../models/telemetry/telemetry_model.dart';

class UpdateTicketRemarkWidget extends ConsumerStatefulWidget {
  String? atmId;
  String? ticketNumber;
  UpdateTicketRemarkWidget({super.key, this.atmId, this.ticketNumber});

  @override
  _UpdateTicketRemarkWidgetState createState() =>
      _UpdateTicketRemarkWidgetState();
}

class _UpdateTicketRemarkWidgetState
    extends ConsumerState<UpdateTicketRemarkWidget> {
  @override
  Widget build(BuildContext context) {
    final lpc = ref.watch(languageProvider);
    final dashboardScreenLtResponse = lpc.dashboardScreenLtResponse;
    final ticketScreenLtResponse = lpc.ticketScreenLtResponse;

    return CardWidget(
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                        '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardRemarks, 'Remarks')}',
                        style: TextStyleWrapper.textStyle600(fontSize: 17,color: CeColors.valueColor)),
                  ),
                  InkWell(
                    onTap: () {
                      ref.read(telemetryServiceController).collectEvent(CollectEvents(
                          screen: "Update Ticket Down call Screen",
                          action: "Tapped on Remark History."
                      ));
                      Navigator.push(
                        NavigationService.navigatorKey.currentState!.context,
                        MaterialPageRoute(
                            builder: (context) =>
                                UpdateTicketRemarkHistoryScreen(
                                    widget.atmId, widget.ticketNumber)),
                      );
                    },
                    child: Container(
                      child: Padding(
                        padding:
                            const EdgeInsets.only(left: 8.0, top: 5, bottom: 5),
                        child: Text(
                            '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardRemarkHistory, 'Remarks History')}',
                            style: TextStyleWrapper.textStyle400(
                                color: CeColors.redColor, fontSize: 17.sp)),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 2.h,
              ),
//test
              Text(
                  '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardOwner, 'Owner')}',
                  style: TextStyleWrapper.textStyle400(
                      fontSize: 14, color: CeColors.headingColor)),

              SizedBox(height: 5,),

              // ref.watch(updateTicketDownTimeController).selectedCategory != null && ref.watch(updateTicketDownTimeController).selectedCategory!.isNotEmpty ?
              DropdownWidget(
                items: ref.watch(updateTicketDownTimeController).broadCategoryDtos.map((item) => item.category).toList(),
                dropdownTitle: "Select Owner",
                selectedValue: ref.watch(updateTicketDownTimeController).selectedCategory,
                onChange: (value) async
                {
                  ref.read(telemetryServiceController).collectEvent(CollectEvents(
                      screen: "Update Ticket Down call Screen",
                      action: "Tapped on Owner DropDown and selected value $value"
                  ));
                  DialogUtils.showLoader(NavigationService
                      .navigatorKey.currentState!.context);
                  ref.watch(updateTicketDownTimeController).selectedCategory = value;
                  await ref.read(updateTicketDownTimeController).getUTRemarkSubCallType(broadCategory: value ?? "",subCallType: ref.watch(updateTicketDownTimeController).selectedSubCallType ?? "");
                  ref.watch(updateTicketDownTimeController).selectedCustomerRemark = null;
                  ref.watch(updateTicketDownTimeController).selectedSubCallType = null;
                  ref.watch(updateTicketDownTimeController).updateTicketRemarkCustomerList = [];
                  ref.read(updateTicketDownTimeController).notifyListeners();
                  Navigator.of(NavigationService.navigatorKey.currentState!.context).pop();
                },
                ),// : const SizedBox(),

              SizedBox(height: 12,),

              //
              // ref.watch(updateTicketDownTimeController).broadCategoryResponseModel != null
              //     ? Container(
              //         height: 50.0,
              //         decoration: BoxDecoration(
              //             borderRadius: BorderRadius.circular(7.0),
              //             border: Border.all(color: Colors.grey)),
              //         child: DropdownButtonHideUnderline(
              //           child: DropdownButtonFormField<String>(
              //             icon: Icon(Icons.keyboard_arrow_down),
              //             value:
              //             // ref
              //             //                 .watch(updateTicketDownTimeController)
              //             //                 .selectedCategory ==
              //             //             " " ||
              //             //         ref
              //             //                 .watch(updateTicketDownTimeController)
              //             //                 .selectedCategory ==
              //             //             null
              //             //     ? ref
              //             //         .watch(updateTicketDownTimeController)
              //             //         .broadCategoryResponseModel!
              //             //         .selectedCategory
              //             //     :
              //             ref
              //                     .read(updateTicketDownTimeController)
              //                     .selectedCategory,
              //             onChanged: (newValue) async {
              //               DialogUtils.showLoader(NavigationService
              //                   .navigatorKey.currentState!.context);
              //               ref.watch(updateTicketDownTimeController).selectedCategory = newValue!;
              //               await ref.read(updateTicketDownTimeController).getUTRemarkSubCallType(broadCategory: newValue ?? "",subCallType: ref.watch(updateTicketDownTimeController).selectedSubCallType ?? "");
              //               ref.watch(updateTicketDownTimeController).selectedCustomerRemark = null;
              //               ref.watch(updateTicketDownTimeController).selectedSubCallType = null;
              //               ref.watch(updateTicketDownTimeController).updateTicketRemarkCustomerList = [];
              //               ref.read(updateTicketDownTimeController).notifyListeners();
              //               Navigator.of(NavigationService.navigatorKey.currentState!.context).pop();
              //             },
              //             isExpanded: true,
              //             selectedItemBuilder: (context) => ref
              //                 .watch(updateTicketDownTimeController)
              //                 .broadCategoryDtos!
              //                 .map((value) => Text(value.category!,
              //                 maxLines: 10,
              //                 style: TextStyleWrapper.textStyle400(
              //                     fontSize: 17.sp,
              //                     color: CeColors.blackColor)),)
              //                 .toList(),
              //             items: ref
              //                 .watch(updateTicketDownTimeController)
              //                 .broadCategoryDtos!
              //                 .map<DropdownMenuItem<String>>((value) {
              //               return DropdownMenuItem<String>(
              //                 value: value.category,
              //                 child: Padding(
              //                   padding: const EdgeInsets.only(top: 10),
              //                   child: Text(value.category!,
              //                       maxLines: 10,
              //                       style: TextStyleWrapper.textStyle400(
              //                           fontSize: 17.sp,
              //                           color: CeColors.blackColor)),
              //                 ),
              //               );
              //             }).toList(),
              //             hint: Text(
              //                 "${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardSelectOwner, 'Select Owner')}",
              //                 style: TextStyleWrapper.textStyle400(
              //                     fontSize: 17.sp, color: CeColors.grayColor)),
              //             decoration: InputDecoration(
              //                 border: InputBorder.none,
              //                 contentPadding: EdgeInsets.only(
              //                     left: 15, right: 15, top: 8, bottom: 8)),
              //           ),
              //         ),
              //       )
              //     : Container(),
              // SizedBox(height: 15),

              Text(
                  '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardSubCallType, 'Sub Call Type')}',
                  style: TextStyleWrapper.textStyle400(
                      fontSize: 14, color: CeColors.headingColor)),

              SizedBox(height: 5,),

              DropdownWidget(
                items: ref.watch(updateTicketDownTimeController).updateTicketRemarkOwnerList == null ? [] : ref.watch(updateTicketDownTimeController).updateTicketRemarkOwnerList!.map((item) => item.name ?? "").toList(),
                dropdownTitle: "Select Sub Call Type",
                selectedValue: ref.watch(updateTicketDownTimeController).selectedSubCallType,
                onChange: (value) async
                {
                  ref.read(telemetryServiceController).collectEvent(CollectEvents(
                      screen: "Update Ticket Down call Screen",
                      action: "Tapped on SubCall Type DropDown and selected value $value"
                  ));
                  DialogUtils.showLoader(NavigationService.navigatorKey.currentState!.context);
                  ref.watch(updateTicketDownTimeController).selectedSubCallType = value;
                  ref.watch(updateTicketDownTimeController).notifyListeners();
                  await ref.read(updateTicketDownTimeController).getUTRemarkSubCallType(subCallType: value ?? "",broadCategory: ref.watch(updateTicketDownTimeController).selectedCategory ?? "");
                  await ref.read(updateTicketDownTimeController).getUTRemarkCustomer(broadCategory: ref.watch(updateTicketDownTimeController).selectedCategory ?? "", subCallType: value ?? "");
                  ref.watch(updateTicketDownTimeController).selectedCustomerRemark = null;
                  ref.watch(updateTicketDownTimeController).notifyListeners();
                  List<UpdateTicketRemarkOwner> filterList = ref.watch(updateTicketDownTimeController).updateTicketRemarkOwnerList!.where((item) => item.name == value).toList();
                  if (filterList.isNotEmpty) {
                    ref.watch(updateTicketDownTimeController).updateEnable = filterList[0].updateEnable == "true" ? true : false;
                    ref.watch(updateTicketDownTimeController).enableETA = filterList[0].etaEnable == "true" ? true : false;
                    ref.watch(updateTicketDownTimeController).notifyListeners();
                  } else {
                    ref.watch(updateTicketDownTimeController).updateEnable = true;
                    ref.watch(updateTicketDownTimeController).enableETA = false;
                    ref.watch(updateTicketDownTimeController).notifyListeners();
                  }
                  Navigator.of(NavigationService.navigatorKey.currentState!.context).pop();

                  if (!ref.watch(updateTicketDownTimeController).updateEnable) {
                    DialogUtils.showDisableTicketMsg(NavigationService.navigatorKey.currentContext!, ref);
                  }
                },
              ),

              // ref.watch(updateTicketDownTimeController).updateTicketRemarkOwnerList != null && ref.watch(updateTicketDownTimeController).updateTicketRemarkOwnerList!.isNotEmpty
              //     ? Container(
              //         height: 50.0,
              //         decoration: BoxDecoration(
              //             borderRadius: BorderRadius.circular(7.0),
              //             border: Border.all(color: Colors.grey)),
              //         child: DropdownButtonHideUnderline(
              //           child: DropdownButtonFormField<String>(
              //             icon: Icon(Icons.keyboard_arrow_down),
              //             value: ref
              //                 .watch(updateTicketDownTimeController)
              //                 .selectedSubCallType,
              //             onChanged: (newValue) async {
              //               DialogUtils.showLoader(NavigationService.navigatorKey.currentState!.context);
              //
              //               ref.watch(updateTicketDownTimeController).selectedSubCallType = newValue;
              //               // if(newValue == "Data;ATM Transacting;")
              //               // {
              //               //   ref.watch(updateTicketDownTimeController).enableETA = true;
              //               // }else{
              //               //   ref.watch(updateTicketDownTimeController).enableETA = false;
              //               // }
              //               ref.watch(updateTicketDownTimeController).notifyListeners();
              //
              //               await ref.read(updateTicketDownTimeController).getUTRemarkSubCallType(subCallType: newValue ?? "",broadCategory: ref.watch(updateTicketDownTimeController).selectedCategory ?? "");
              //
              //               await ref.read(updateTicketDownTimeController).getUTRemarkCustomer(broadCategory: ref.watch(updateTicketDownTimeController).selectedCategory ?? "", subCallType: newValue ?? "");
              //
              //               ref.watch(updateTicketDownTimeController).selectedCustomerRemark = null;
              //               // ref.watch(updateTicketDownTimeController).updateTicketRemarkCustomerList = null;
              //
              //               ref.watch(updateTicketDownTimeController).notifyListeners();
              //               List<UpdateTicketRemarkOwner> filterList = ref.watch(updateTicketDownTimeController).updateTicketRemarkOwnerList!.where((item) => item.name == newValue).toList();
              //
              //               if (filterList.isNotEmpty) {
              //                 ref.watch(updateTicketDownTimeController).updateEnable = filterList[0].updateEnable == "true" ? true : false;
              //                 ref.watch(updateTicketDownTimeController)                                   .enableETA = filterList[0].etaEnable == "true" ? true : false;
              //                 ref.watch(updateTicketDownTimeController).notifyListeners();
              //               } else {
              //                 ref.watch(updateTicketDownTimeController).updateEnable = true;
              //                 ref.watch(updateTicketDownTimeController).enableETA = false;
              //                 ref.watch(updateTicketDownTimeController).notifyListeners();
              //               }
              //
              //               Navigator.of(NavigationService.navigatorKey.currentState!.context).pop();
              //
              //               if (!ref.watch(updateTicketDownTimeController).updateEnable) {
              //                 DialogUtils.showDisableTicketMsg(NavigationService.navigatorKey.currentContext!, ref);
              //               }
              //             },
              //             selectedItemBuilder: (context) => ref.watch(updateTicketDownTimeController).updateTicketRemarkOwnerList!.map((value) =>
              //                 Text(value.name!,
              //                 maxLines: 10,
              //                 style: TextStyleWrapper.textStyle400(
              //                     fontSize: 17.sp,
              //                     color: CeColors.blackColor)),)
              //                 .toList(),
              //             items: ref.watch(updateTicketDownTimeController).updateTicketRemarkOwnerList!.map<DropdownMenuItem<String>>((value) {
              //               return DropdownMenuItem<String>(
              //                 value: value.name,
              //                 child: Padding(
              //                   padding: const EdgeInsets.only(top: 10),
              //                   child: Text(value.name!,
              //                       maxLines: 10,
              //                       style: TextStyleWrapper.textStyle400(
              //                           fontSize: 17.sp,
              //                           color: CeColors.blackColor)),
              //                 ),
              //               );
              //             }).toList(),
              //             isExpanded: true,
              //             hint: Text(
              //                 'Select Sub Call Type',
              //                 style: TextStyleWrapper.textStyle400(
              //                     fontSize: 17.sp, color: CeColors.grayColor)),
              //             decoration: InputDecoration(
              //               // hintText: "Select Sub Call Type ",
              //               //   hintStyle: TextStyleWrapper.textStyle400(
              //               //       fontSize: 16.sp, color: CeColors.grayColor
              //               //   ),
              //                 border: InputBorder.none,
              //                 contentPadding: EdgeInsets.only(
              //                     left: 15, right: 15, top: 8, bottom: 8)
              //             ),
              //           ),
              //         ),
              //       )
              //     : Container(
              //         height: 50.0,
              //         padding: EdgeInsets.symmetric(horizontal: 10),
              //         decoration: BoxDecoration(
              //             borderRadius: BorderRadius.circular(7.0),
              //             border: Border.all(color: Colors.grey)),
              //         child: Row(
              //           children: [
              //             Expanded(
              //               child: Text(
              //                   "${ref.watch(updateTicketDownTimeController).selectedSubCallType ?? ""}",
              //                   style: TextStyleWrapper.textStyle400(
              //                       fontSize: 17.sp,
              //                       color: CeColors.grayColor)),
              //             ),
              //             Icon(Icons.keyboard_arrow_down)
              //           ],
              //         ),
              //       ),

              SizedBox(height: 12),

              Text(
                  '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardCustomerRemark, 'Customer Remark')}',
                  style: TextStyleWrapper.textStyle400(
                      fontSize: 14, color: CeColors.headingColor)),

              SizedBox(height: 5,),

              DropdownWidget(
                items: ref.watch(updateTicketDownTimeController).updateTicketRemarkCustomerList!.map((item) => item.remarks).toList(),
                dropdownTitle: "Select Customer Remarks",
                selectedValue: ref.watch(updateTicketDownTimeController).selectedCustomerRemark,
                onChange: (value) async
                {
                  ref.read(telemetryServiceController).collectEvent(CollectEvents(
                      screen: "Update Ticket Down call Screen",
                      action: "Tapped on Customer Remark DropDown and selected value $value"
                  ));
                  ref.watch(updateTicketDownTimeController).selectedCustomerRemark = value;
                  ref.watch(updateTicketDownTimeController).notifyListeners();
                },
              ),


              // Container(
              //   height: 50.0,
              //   decoration: BoxDecoration(
              //       borderRadius: BorderRadius.circular(7.0),
              //       border: Border.all(color: Colors.grey)),
              //   child: ref
              //               .watch(updateTicketDownTimeController)
              //               .updateTicketRemarkCustomerList !=
              //           null
              //       ? DropdownButtonHideUnderline(
              //           child: DropdownButtonFormField<String>(
              //             icon: Icon(Icons.keyboard_arrow_down),
              //             value: ref
              //                 .watch(updateTicketDownTimeController)
              //                 .selectedCustomerRemark,
              //             onChanged: (newValue) {
              //               ref
              //                   .watch(updateTicketDownTimeController)
              //                   .selectedCustomerRemark = newValue;
              //               ref
              //                   .watch(updateTicketDownTimeController)
              //                   .notifyListeners();
              //             },
              //             isDense: true,
              //             isExpanded: true,
              //             // itemHeight: 80,
              //             selectedItemBuilder: (context) => ref
              //                 .watch(updateTicketDownTimeController)
              //                 .updateTicketRemarkCustomerList!
              //                 .map((value) => Text(value.remarks!,
              //                 maxLines: 10,
              //                 style: TextStyleWrapper.textStyle400(
              //                     fontSize: 17.sp,
              //                     color: CeColors.blackColor)),)
              //                 .toList(),
              //             items: ref
              //                 .watch(updateTicketDownTimeController)
              //                 .updateTicketRemarkCustomerList
              //                 ?.map((value) {
              //               return DropdownMenuItem<String>(
              //                 value: value.remarks,
              //                 child: Padding(
              //                   padding: const EdgeInsets.only(top: 10),
              //                   child: Text(value.remarks!,
              //                       maxLines: 10,
              //                       style: TextStyleWrapper.textStyle400(
              //                           fontSize: 17.sp,
              //                           color: CeColors.blackColor)),
              //                 ),
              //               );
              //             }).toList(),
              //             hint: Text(
              //               "${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardSelectCustomerRemark, 'Select Customer Remark')}",
              //               maxLines: 5,
              //               style: TextStyle(
              //                   color: Colors.grey,
              //                   fontSize: 16,
              //                   fontWeight: FontWeight.normal),
              //             ),
              //             decoration: InputDecoration(
              //                 border: InputBorder.none,
              //                 contentPadding: EdgeInsets.symmetric(vertical: 8,horizontal: 15)
              //             ),
              //           ),
              //         )
              //       : Container(),
              // ),

              SizedBox(height: 15),

              Text(
                  '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardInternal, 'Internal')}',
                  style: TextStyleWrapper.textStyle400(fontSize: 14, color: CeColors.headingColor)),
              SizedBox(
                height: 5,
              ),
              Container(
                width: 90.w,
                alignment: Alignment.centerLeft,
                padding: EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.0),
                    border: Border.all(color: CeColors.borderColor)),
                child: TextField(
                  onTap: (){
                    ref.read(telemetryServiceController).collectEvent(CollectEvents(
                        screen: "Update Ticket Down call Screen",
                        action: "Tapped on Internal Remark TextFiled"
                    ));
                  },
                  onChanged: (value){
                    ref.read(telemetryServiceController).collectEvent(CollectEvents(
                        screen: "Update Ticket Down call Screen",
                        action: "Tapped on Internal Remark TextFiled with input value $value"
                    ));
                  },
                  controller: ref
                      .read(updateTicketDownTimeController)
                      .internalController,
                  decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardEnterRemarkHere, 'Enter Remark Here')}',
                      hintStyle: TextStyleWrapper.textStyle400(fontSize: 16, color: CeColors.hintTextColor)),
                  maxLines: 3,
                ),
              ),
              SizedBox(height: 15),

              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ref.read(updateTicketDownTimeController).enableETA
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                                '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardProvideEtaForAboveResolution, 'Provide ETA For Above Resolution')}',
                                style: TextStyleWrapper.textStyle600(fontSize: 17,color: CeColors.valueColor)),
                            SizedBox(height: 5),
                            Row(
                              children: [
                                Expanded(
                                    child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Text(
                                        '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardDate, 'Date')}: ',
                                        style: TextStyleWrapper.textStyle400(fontSize: 14, color: CeColors.headingColor)),

                                    SizedBox(height: 10,),

                                    DateTimePickerWidget(
                                        selectedValue: ref.watch(updateTicketDownTimeController).eat ?? "",
                                        onChange: ()
                                        {
                                          customDatePicker(
                                              context: context,
                                              onSubmit: (pickedDate) {
                                                setState(() {
                                                  ref.watch(updateTicketDownTimeController).selectedDate = pickedDate;
                                                  DateFormat dateFormat = DateFormat("dd/MM/yyyy");

                                                  String string = dateFormat.format(pickedDate);

                                                  ref.watch(updateTicketDownTimeController).eat = string;
                                                });
                                              });
                                        }
                                    ),

                                    // Container(
                                    //   height: CeValues.controlsHeight,
                                    //   child: TextField(
                                    //     onTap: () {
                                    //       customDatePicker(
                                    //           context: context,
                                    //           onSubmit: (pickedDate) {
                                    //             setState(() {
                                    //               ref
                                    //                   .watch(
                                    //                       updateTicketDownTimeController)
                                    //                   .selectedDate = pickedDate;
                                    //               DateFormat dateFormat =
                                    //                   DateFormat("dd/MM/yyyy");
                                    //
                                    //               String string = dateFormat
                                    //                   .format(pickedDate);
                                    //
                                    //               ref
                                    //                   .watch(
                                    //                       updateTicketDownTimeController)
                                    //                   .eat = string;
                                    //             });
                                    //           });
                                    //     },
                                    //     textAlign: TextAlign.start,
                                    //     readOnly: true,
                                    //     keyboardType: TextInputType.text,
                                    //     decoration: InputDecoration(
                                    //       hintText:
                                    //           '${ref.watch(updateTicketDownTimeController).eat?.toString() ?? ''}',
                                    //       hintStyle:
                                    //           TextStyleWrapper.textStyle400(
                                    //               fontSize: 16.sp,
                                    //               color: CeColors.grayColor),
                                    //       border: OutlineInputBorder(
                                    //         borderRadius:
                                    //             BorderRadius.circular(8),
                                    //         borderSide: BorderSide(
                                    //             width: 1,
                                    //             style: BorderStyle.none,
                                    //             color: Colors.grey),
                                    //       ),
                                    //       suffixIcon:
                                    //           Icon(Icons.calendar_month),
                                    //       contentPadding: EdgeInsets.only(
                                    //         left: 10,
                                    //         right: 10,
                                    //       ),
                                    //     ),
                                    //   ),
                                    // ),
                                  ],
                                )),
                                SizedBox(
                                  width: 10,
                                ),
                                Expanded(
                                    child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Text(
                                        '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardTime, 'Time')}: ',
                                        style: TextStyleWrapper.textStyle400(fontSize: 14, color: CeColors.headingColor)),

                                    SizedBox(height: 10,),

                                    DateTimePickerWidget(
                                        selectedValue: ref.watch(updateTicketDownTimeController).selectTime ?? "",
                                        dateTimeEnum: DateTimeEnum.timePicker,
                                        onChange: ()
                                        {
                                          showTimePicker(
                                            builder: (context, child) {
                                              return MediaQuery(
                                                data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
                                                child: Theme(
                                                  data: Theme.of(context).copyWith(
                                                    colorScheme: ColorScheme.light(
                                                        primary: Colors.white, // Header background color
                                                        onPrimary: Colors.red, // Header text color
                                                        surface: Colors.white, // Background color of the calendar
                                                        onSurface: Color(0XFFF2F2F2), // Text color of the calendar
                                                        secondary: Colors.red, // Color for the selected date
                                                        surfaceVariant: Color(0XFFF2F2F2)),
                                                    timePickerTheme: TimePickerThemeData(
                                                      backgroundColor: Colors.white, // Background color of the time picker dialog
                                                      hourMinuteTextColor: MaterialStateColor.resolveWith((states) =>
                                                      states.contains(MaterialState.selected) ? Colors.red : Colors.black),
                                                      hourMinuteColor: MaterialStateColor.resolveWith((states) => states.contains(MaterialState.selected) ? Color(0XFFFFEBEE) : Color(0XFFF2F2F2)),
                                                      dialHandColor: Colors.red, // Color of the dial hand
                                                      dialTextColor: MaterialStateColor.resolveWith((states) =>
                                                      states.contains(MaterialState.selected) ? Colors.white : Colors.black),
                                                      entryModeIconColor: Colors.red, // Entry mode icon color
                                                      dayPeriodTextColor: MaterialStateColor.resolveWith((states) => states.contains(MaterialState.selected) ? Colors.red : Color(0XFF737373)), // AM/PM text color
                                                      dayPeriodColor: MaterialStateColor.resolveWith((states) => states.contains(MaterialState.selected) ? Color(0XFFFFEBEE) : Colors.white),
                                                      dayPeriodShape: RoundedRectangleBorder(side: BorderSide(color: Colors.red, width: 2), // Border color for AM/PM
                                                        borderRadius: BorderRadius.circular(4),
                                                      ),
                                                    ),
                                                    buttonTheme: ButtonThemeData(textTheme: ButtonTextTheme.primary,),
                                                    textButtonTheme: TextButtonThemeData(style: TextButton.styleFrom(foregroundColor: Colors.red, // Button text color
                                                      ),
                                                    ),
                                                  ),
                                                  child: child!,
                                                ),
                                              );
                                            },
                                            context: context,
                                            initialTime: ref.watch(updateTicketDownTimeController).selectedTime ?? TimeOfDay.now(),
                                          ).then((picked) {
                                            if (picked != null && picked != ref.watch(updateTicketDownTimeController).selectedTime) {
                                              // Check if the selected time is in the past
                                              final now = TimeOfDay.now();
                                              final nowDate = DateTime.now();

                                              final today = DateTime(nowDate.year, nowDate.month, nowDate.day);

                                              if (ref.watch(updateTicketDownTimeController).selectedDate == today) {
                                                if (picked.hour < now.hour || (picked.hour == now.hour && picked.minute < now.minute)) {
                                                  // Show an error message or handle the case as needed
                                                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(backgroundColor: Colors.red, content: Text('Cannot select past time.'),));
                                                } else {
                                                  setState(() {
                                                    if (ref.watch(updateTicketDownTimeController).selectedDate == null) {
                                                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(backgroundColor:
                                                          Colors.red,
                                                          content: Text('Please Select Date First !!!'),
                                                        ),
                                                      );

                                                      return;
                                                    }
                                                    ref.watch(updateTicketDownTimeController).selectedTime = picked;

                                                    ref.watch(updateTicketDownTimeController).selectTime = formatTime(picked);
                                                  });
                                                }
                                              } else {
                                                setState(() {
                                                  if (ref.watch(updateTicketDownTimeController).selectedDate == null) {
                                                    ScaffoldMessenger.of(context).showSnackBar(
                                                      SnackBar(
                                                        backgroundColor: Colors.red,
                                                        content: Text('Please Select Date First !!!'),
                                                      ),
                                                    );

                                                    return;
                                                  }
                                                  ref.watch(updateTicketDownTimeController).selectedTime = picked;

                                                  ref.watch(updateTicketDownTimeController).selectTime = formatTime(picked);
                                                });
                                              }
                                            }
                                          });
                                        }
                                    ),

                                    // Container(
                                    //   height: CeValues.controlsHeight,
                                    //   child: TextField(
                                    //     onTap: () {
                                    //       showTimePicker(
                                    //         builder: (context, child) {
                                    //           return MediaQuery(
                                    //             data: MediaQuery.of(context)
                                    //                 .copyWith(
                                    //               alwaysUse24HourFormat:
                                    //                   false, // Force 12-hour format
                                    //             ),
                                    //             child: Theme(
                                    //               data: Theme.of(context)
                                    //                   .copyWith(
                                    //                 colorScheme:
                                    //                     ColorScheme.light(
                                    //                         primary: Colors
                                    //                             .white, // Header background color
                                    //                         onPrimary: Colors
                                    //                             .red, // Header text color
                                    //                         surface: Colors
                                    //                             .white, // Background color of the calendar
                                    //                         onSurface: Color(
                                    //                             0XFFF2F2F2), // Text color of the calendar
                                    //                         secondary: Colors
                                    //                             .red, // Color for the selected date
                                    //                         surfaceVariant:
                                    //                             Color(
                                    //                                 0XFFF2F2F2)),
                                    //                 timePickerTheme:
                                    //                     TimePickerThemeData(
                                    //                   backgroundColor: Colors
                                    //                       .white, // Background color of the time picker dialog
                                    //                   hourMinuteTextColor: MaterialStateColor
                                    //                       .resolveWith((states) =>
                                    //                           states.contains(
                                    //                                   MaterialState
                                    //                                       .selected)
                                    //                               ? Colors.red
                                    //                               : Colors
                                    //                                   .black),
                                    //                   hourMinuteColor: MaterialStateColor
                                    //                       .resolveWith((states) =>
                                    //                           states.contains(
                                    //                                   MaterialState
                                    //                                       .selected)
                                    //                               ? Color(
                                    //                                   0XFFFFEBEE)
                                    //                               : Color(
                                    //                                   0XFFF2F2F2)),
                                    //                   dialHandColor: Colors
                                    //                       .red, // Color of the dial hand
                                    //                   dialTextColor: MaterialStateColor
                                    //                       .resolveWith((states) =>
                                    //                           states.contains(
                                    //                                   MaterialState
                                    //                                       .selected)
                                    //                               ? Colors.white
                                    //                               : Colors
                                    //                                   .black),
                                    //                   entryModeIconColor: Colors
                                    //                       .red, // Entry mode icon color
                                    //                   dayPeriodTextColor: MaterialStateColor
                                    //                       .resolveWith((states) =>
                                    //                           states.contains(
                                    //                                   MaterialState
                                    //                                       .selected)
                                    //                               ? Colors.red
                                    //                               : Color(
                                    //                                   0XFF737373)), // AM/PM text color
                                    //                   dayPeriodColor: MaterialStateColor
                                    //                       .resolveWith((states) =>
                                    //                           states.contains(
                                    //                                   MaterialState
                                    //                                       .selected)
                                    //                               ? Color(
                                    //                                   0XFFFFEBEE)
                                    //                               : Colors
                                    //                                   .white),
                                    //                   dayPeriodShape:
                                    //                       RoundedRectangleBorder(
                                    //                     side: BorderSide(
                                    //                         color: Colors.red,
                                    //                         width:
                                    //                             2), // Border color for AM/PM
                                    //                     borderRadius:
                                    //                         BorderRadius
                                    //                             .circular(4),
                                    //                   ),
                                    //                 ),
                                    //                 buttonTheme:
                                    //                     ButtonThemeData(
                                    //                   textTheme: ButtonTextTheme
                                    //                       .primary,
                                    //                 ),
                                    //                 textButtonTheme:
                                    //                     TextButtonThemeData(
                                    //                   style:
                                    //                       TextButton.styleFrom(
                                    //                     foregroundColor: Colors
                                    //                         .red, // Button text color
                                    //                   ),
                                    //                 ),
                                    //               ),
                                    //               child: child!,
                                    //             ),
                                    //           );
                                    //         },
                                    //         context: context,
                                    //         initialTime: ref
                                    //                 .watch(
                                    //                     updateTicketDownTimeController)
                                    //                 .selectedTime ??
                                    //             TimeOfDay.now(),
                                    //       ).then((picked) {
                                    //         if (picked != null &&
                                    //             picked !=
                                    //                 ref
                                    //                     .watch(
                                    //                         updateTicketDownTimeController)
                                    //                     .selectedTime) {
                                    //           // Check if the selected time is in the past
                                    //           final now = TimeOfDay.now();
                                    //           final nowDate = DateTime.now();
                                    //
                                    //           final today = DateTime(
                                    //               nowDate.year,
                                    //               nowDate.month,
                                    //               nowDate.day);
                                    //
                                    //           if (ref
                                    //                   .watch(
                                    //                       updateTicketDownTimeController)
                                    //                   .selectedDate ==
                                    //               today) {
                                    //             if (picked.hour < now.hour ||
                                    //                 (picked.hour == now.hour &&
                                    //                     picked.minute <
                                    //                         now.minute)) {
                                    //               // Show an error message or handle the case as needed
                                    //               ScaffoldMessenger.of(context)
                                    //                   .showSnackBar(
                                    //                 SnackBar(
                                    //                   backgroundColor:
                                    //                       Colors.red,
                                    //                   content: Text(
                                    //                       'Cannot select past time.'),
                                    //                 ),
                                    //               );
                                    //             } else {
                                    //               setState(() {
                                    //                 if (ref
                                    //                         .watch(
                                    //                             updateTicketDownTimeController)
                                    //                         .selectedDate ==
                                    //                     null) {
                                    //                   ScaffoldMessenger.of(
                                    //                           context)
                                    //                       .showSnackBar(
                                    //                     SnackBar(
                                    //                       backgroundColor:
                                    //                           Colors.red,
                                    //                       content: Text(
                                    //                           'Please Select Date First !!!'),
                                    //                     ),
                                    //                   );
                                    //
                                    //                   return;
                                    //                 }
                                    //                 ref
                                    //                     .watch(
                                    //                         updateTicketDownTimeController)
                                    //                     .selectedTime = picked;
                                    //
                                    //                 ref
                                    //                         .watch(
                                    //                             updateTicketDownTimeController)
                                    //                         .selectTime =
                                    //                     formatTime(picked);
                                    //               });
                                    //             }
                                    //           } else {
                                    //             setState(() {
                                    //               if (ref
                                    //                       .watch(
                                    //                           updateTicketDownTimeController)
                                    //                       .selectedDate ==
                                    //                   null) {
                                    //                 ScaffoldMessenger.of(
                                    //                         context)
                                    //                     .showSnackBar(
                                    //                   SnackBar(
                                    //                     backgroundColor:
                                    //                         Colors.red,
                                    //                     content: Text(
                                    //                         'Please Select Date First !!!'),
                                    //                   ),
                                    //                 );
                                    //
                                    //                 return;
                                    //               }
                                    //               ref
                                    //                   .watch(
                                    //                       updateTicketDownTimeController)
                                    //                   .selectedTime = picked;
                                    //
                                    //               ref
                                    //                       .watch(
                                    //                           updateTicketDownTimeController)
                                    //                       .selectTime =
                                    //                   formatTime(picked);
                                    //             });
                                    //           }
                                    //         }
                                    //       });
                                    //     },
                                    //     textAlign: TextAlign.start,
                                    //     readOnly: true,
                                    //     keyboardType: TextInputType.text,
                                    //     decoration: InputDecoration(
                                    //       hintText:
                                    //           '${ref.watch(updateTicketDownTimeController).selectedTime?.format(context) ?? ''}',
                                    //       hintStyle:
                                    //           TextStyleWrapper.textStyle400(
                                    //               fontSize: 16.sp,
                                    //               color: CeColors.grayColor),
                                    //       border: OutlineInputBorder(
                                    //         borderRadius:
                                    //             BorderRadius.circular(8),
                                    //         borderSide: BorderSide(
                                    //             width: 1,
                                    //             style: BorderStyle.none,
                                    //             color: Colors.grey),
                                    //       ),
                                    //       suffixIcon:
                                    //           Icon(Icons.calendar_month),
                                    //       contentPadding: EdgeInsets.only(
                                    //         left: 10,
                                    //         right: 10,
                                    //       ),
                                    //     ),
                                    //   ),
                                    // ),
                                  ],
                                )),
                              ],
                            ),
                          ],
                        )
                      : SizedBox(),
                  SizedBox(height: 15),

                  Text(
                      '${lpc.getTickLang(ticketScreenLtResponse, ticketScreenLtResponse?.ticketAttachDocumentOptional, 'Attach Document (Optional)')}',
                      style: TextStyleWrapper.textStyle400(fontSize: 14, color: CeColors.headingColor)),

                  SizedBox(height: 10),

                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SvgPicture.asset("assets/images/camera_icon.svg"),
                              SizedBox(
                                width: 5,
                              ),
                              Text(
                                  '${lpc.getTickLang(ticketScreenLtResponse, ticketScreenLtResponse?.ticketPhoto, 'Photo')}',
                                  style: TextStyleWrapper.textStyle500(
                                      fontSize: 16.sp,
                                      color: CeColors.redColor)),
                            ],
                          ),
                          style: OutlinedButton.styleFrom(
                              side: BorderSide(
                                width: 1.0,
                                color: Color(0XFFFF0026),
                                style: BorderStyle.solid,
                              ),
                              foregroundColor: Color(0XFFFF0026),
                              textStyle: TextStyleWrapper.textStyle400(
                                  fontSize: 16.sp, color: CeColors.grayColor),
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10)))),
                          onPressed: ref
                                      .watch(updateTicketDownTimeController)
                                      .selectedDocs
                                      .length >=
                                  5
                              ? () {
                            ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                screen: "Update Ticket Down call Screen",
                                action: "Tapped on Photo Button Where user trying select more than 5 photos"
                            ));
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      backgroundColor: Colors.red,
                                      content: Text(
                                          'Maximum 5 photo can be selected'),
                                    ),
                                  );
                                }
                              : () async {
                            ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                screen: "Update Ticket Down call Screen",
                                action: "Tapped on Photo Button Where user select photos"
                            ));
                                  DialogUtils.showLoader(NavigationService
                                      .navigatorKey.currentState!.context);
                                  await ref
                                      .watch(updateTicketDownTimeController)
                                      .requestPermissions(2);

                                  Navigator.of(NavigationService
                                          .navigatorKey.currentState!.context)
                                      .pop();

                                  // Navigator.of(context).push(
                                  //   MaterialPageRoute(builder: (context) => const NewScreen()));
                                },
                        ),
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      Expanded(
                        child: OutlinedButton(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                  "assets/images/attachment_icon.svg"),
                              SizedBox(
                                width: 5,
                              ),
                              Text(
                                  '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardUpload, 'Upload')}',
                                  style: TextStyleWrapper.textStyle500(
                                      fontSize: 16.sp,
                                      color: CeColors.redColor)),
                            ],
                          ),
                          style: OutlinedButton.styleFrom(
                              side: BorderSide(
                                width: 1.0,
                                color: Color(0XFFFF0026),
                                style: BorderStyle.solid,
                              ),
                              foregroundColor: Color(0XFFFF0026),
                              textStyle: GoogleFonts.lato(
                                textStyle: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: AppSize.fw600,
                                  color: Color(0XFF2D2D2D),
                                ),
                              ),
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10)))),
                          onPressed: ref
                                      .watch(updateTicketDownTimeController)
                                      .selectedDocs
                                      .length >=
                                  5
                              ? () {
                            ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                screen: "Update Ticket Down call Screen",
                                action: "Tapped on Upload Button Where user trying select more than 5 photos from gallery"
                            ));
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      backgroundColor: Colors.red,
                                      content: Text(
                                          'Maximum 5 photo can be selected'),
                                    ),
                                  );
                                }
                              : () async {
                                  // DialogUtils.showLoader(NavigationService
                                  //     .navigatorKey.currentState!.context);
                                  // await ref
                                  //     .watch(updateTicketDownTimeController)
                                  //     .requestPermissions(1);
                                  //
                                  // Navigator.of(NavigationService
                                  //         .navigatorKey.currentState!.context)
                                  //     .pop();
                            ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                screen: "Update Ticket Down call Screen",
                                action: "Tapped on Photo Button Where user trying selected less than or equal to 5 photos is success cause."
                            ));
                                  uploadGalleryBottomSheet();

                                  // Navigator.of(context).push(
                                  //   MaterialPageRoute(builder: (context) => const NewScreen()));
                                },
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 1.h,
                  ),
                  Text('Note: Documents must be under 1 MB',
                      style: TextStyleWrapper.textStyle600(
                          color: CeColors.redColor)),
                  if (ref
                          .watch(updateTicketDownTimeController)
                          .selectedDocs
                          ?.length !=
                      0)
                    Column(
                      children: [
                        SizedBox(
                          height: 1.h,
                        ),
                        Text(
                            '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardUploadedDocuments, 'Uploaded Documents')} : ${ref.watch(updateTicketDownTimeController).selectedDocs.length} ',
                            style: TextStyleWrapper.textStyle600(
                                color: CeColors.titleColor)),
                      ],
                    ),
                  SizedBox(
                    height: 1.h,
                  ),
                  ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: ref
                              .watch(updateTicketDownTimeController)
                              .selectedDocs
                              ?.length ??
                          0,
                      itemBuilder: (BuildContext context, int index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 3),
                          child: getCustomImageCard(ref
                              .watch(updateTicketDownTimeController)
                              .selectedDocs![index]),
                        );
                      }),
                  SizedBox(
                    height: 15,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          child: Text(
                              '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardSubmit, 'Submit')}'),
                          style: OutlinedButton.styleFrom(
                              side: BorderSide(
                                width: 1.0,
                                color: Color(0XFFFF0026),
                                style: BorderStyle.solid,
                              ),
                              foregroundColor: Colors.white,
                              backgroundColor: Color(0XFFFF0026),
                              textStyle: GoogleFonts.lato(
                                textStyle: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: AppSize.fw600,
                                  color: Color(0XFF2D2D2D),
                                ),
                              ),
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10)))),
                          onPressed: () async {
                            print("Update Remark Click");
                            try {
                              List<FileModel> selectedDocs = ref
                                  .read(updateTicketDownTimeController)
                                  .selectedDocs
                                  .where((item) =>
                                      item.fileSizeType == FileSizeEnum.MB)
                                  .toList();
                              if (selectedDocs.length != 0) {
                                ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                    screen: "Update Ticket Down call Screen",
                                    action: "Tapped on Submit Button Where file size is more than 1 mb."
                                ));
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    backgroundColor: Colors.red,
                                    content:
                                        Text('Documents must be under 1 MB'),
                                  ),
                                );
                                return;
                              }

                              int te = validateField();

                              if (te == 0) {
                                return;
                              }

                              // String? base64Image = "";
                              // ref
                              //             .read(updateTicketDownTimeController)
                              //             .imagesSelected.length ==
                              //         0
                              //     ? ''
                              //     : await convertImageToBase64(ref
                              //         .read(updateTicketDownTimeController)
                              //         .imagesSelected!);

                              String ticketNumber = ref
                                  .read(updateTicketDownTimeController)
                                  .updateTicketDownCallResponse!
                                  .ticketNumber!;
                              String atmid = ref
                                  .read(updateTicketDownTimeController)
                                  .updateTicketDownCallResponse!
                                  .atmNo!;
                              String owner = ref
                                          .read(updateTicketDownTimeController)
                                          .selectedCategory !=
                                      null
                                  ? ref
                                      .read(updateTicketDownTimeController)
                                      .selectedCategory!
                                  : '';
                              String subCallType = ref
                                          .read(updateTicketDownTimeController)
                                          .selectedSubCallType !=
                                      null
                                  ? ref
                                      .read(updateTicketDownTimeController)
                                      .selectedSubCallType!
                                  : '';
                              String customerRemark = ref
                                          .read(updateTicketDownTimeController)
                                          .selectedCustomerRemark !=
                                      null
                                  ? ref
                                      .read(updateTicketDownTimeController)
                                      .selectedCustomerRemark!
                                  : '';
                              String internalRemark = ref
                                  .read(updateTicketDownTimeController)
                                  .internalController
                                  .text;

                              String etaDateTime =
                                  '${ref.read(updateTicketDownTimeController).eat} ${ref.read(updateTicketDownTimeController).selectTime}';

                              // String documentname = '';
                              // ref
                              //             .read(updateTicketDownTimeController)
                              //             .imagesSelected !=
                              //         null
                              //     ? ref
                              //         .read(updateTicketDownTimeController)
                              //         .imagesSelected!
                              //         .name
                              //     : '';

                              // String document = base64Image!;

                              String createdBy =
                                  await SharedPrefUtils.getString('name') ?? '';

                              DialogUtils.showLoader(NavigationService
                                  .navigatorKey.currentState!.context);
                              print("show loader");
                              int? temp = await ref
                                  .watch(updateTicketDownTimeController)
                                  .addRemark(
                                      ticketNumber,
                                      atmid,
                                      owner,
                                      subCallType,
                                      customerRemark,
                                      internalRemark,
                                      etaDateTime,
                                      ref
                                          .read(updateTicketDownTimeController)
                                          .selectedDocs,
                                      createdBy,
                                      ref);

                              print("temp ${temp}");
                              if (temp == 1) {
                                Navigator.of(NavigationService
                                        .navigatorKey.currentState!.context)
                                    .pop();
                                ref
                                    .watch(updateTicketDownTimeController)
                                    .reset();

                                ref
                                    .watch(updateTicketDownTimeController)
                                    .notifyListeners();

                                DialogUtils.showCustomDialogRemarkUpdateSuccess(
                                    NavigationService
                                        .navigatorKey.currentContext!,
                                    ref,
                                    ticketNumber);
                                // ScaffoldMessenger.of(context).showSnackBar(
                                //   SnackBar(
                                //     backgroundColor: Colors.green,
                                //     content: Text('Remark And ETA Updated'),
                                //   ),
                                // );
                              } else {
                                Navigator.of(NavigationService
                                        .navigatorKey.currentState!.context)
                                    .pop();

                                DialogUtils
                                    .showCustomDialogRemarkUpdateErrorApi(
                                        NavigationService
                                            .navigatorKey.currentContext!,
                                        ref,
                                        ticketNumber);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    backgroundColor: Colors.red,
                                    content:
                                        Text('Something Went Wrong in api!!!'),
                                  ),
                                );
                              }
                            } catch (e) {
                              Navigator.of(NavigationService
                                      .navigatorKey.currentState!.context)
                                  .pop();

                              DialogUtils.showCustomDialogCreatTicketError(
                                  NavigationService
                                      .navigatorKey.currentContext!,
                                  ref,
                                  ref
                                      .read(updateTicketDownTimeController)
                                      .updateTicketDownCallResponse!
                                      .ticketNumber!);

                              // ScaffoldMessenger.of(context).showSnackBar(
                              //   SnackBar(
                              //     backgroundColor: Colors.red,
                              //     content: Text('Something Went Wrong!!!'),
                              //   ),
                              // );
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                ],
              ),
            ]),
      ),
    );
  }

  void uploadGalleryBottomSheet() {
    showModalBottomSheet(
        context: context,
        builder: (builder) {
          return new Container(
            height: 250.0,
            color: Colors.transparent, //could change this to Color(0xFF737373),
            //so you don't have to change MaterialApp canvasColor
            child: SingleChildScrollView(
              child: new Container(
                  height: 250.0,
                  padding: EdgeInsets.all(10),
                  decoration: new BoxDecoration(
                      color: Colors.white,
                      borderRadius: new BorderRadius.only(
                          topLeft: const Radius.circular(10.0),
                          topRight: const Radius.circular(10.0))),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Upload Attachment",
                              style: GoogleFonts.lato(
                                textStyle: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0XFF737373),
                                ),
                              ),
                            ),
                            InkWell(
                                onTap: () {
                                  Navigator.pop(context);
                                },
                                child: Icon(Icons.close))
                          ],
                        ),
                      ),
                      Divider(),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 10),
                        child: InkWell(
                          onTap: () async {
                            Navigator.pop(context);
                            DialogUtils.showLoader(NavigationService
                                .navigatorKey.currentState!.context);
                            await ref
                                .watch(updateTicketDownTimeController)
                                .requestPermissions(2);

                            Navigator.of(NavigationService
                                    .navigatorKey.currentState!.context)
                                .pop();
                          },
                          child: Text(
                            "Camera",
                            style: GoogleFonts.lato(
                              textStyle: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w400,
                                color: Color(0XFF737373),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 10),
                        child: InkWell(
                          onTap: () async {
                            Navigator.pop(context);
                            DialogUtils.showLoader(NavigationService
                                .navigatorKey.currentState!.context);
                            await ref
                                .watch(updateTicketDownTimeController)
                                .requestPermissions(1);

                            Navigator.of(NavigationService
                                    .navigatorKey.currentState!.context)
                                .pop();
                          },
                          child: Text(
                            "Gallery",
                            style: GoogleFonts.lato(
                              textStyle: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w400,
                                color: Color(0XFF737373),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 10),
                        child: InkWell(
                          onTap: () async {
                            Navigator.pop(context);
                            DialogUtils.showLoader(NavigationService
                                .navigatorKey.currentState!.context);
                            await ref
                                .watch(updateTicketDownTimeController)
                                .requestPermissions(3);

                            Navigator.of(NavigationService
                                    .navigatorKey.currentState!.context)
                                .pop();
                          },
                          child: Text(
                            "Document",
                            style: GoogleFonts.lato(
                              textStyle: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w400,
                                color: Color(0XFF737373),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  )),
            ),
          );
        });
  }

  Widget getCustomImageCard(FileModel? selectedImages) {
    return Container(
      decoration: BoxDecoration(
          border: Border.all(
              color: selectedImages!.fileSizeType == FileSizeEnum.MB
                  ? CeColors.redColor
                  : CeColors.borderColor),
          borderRadius: BorderRadius.all(
            Radius.circular(8),
          ),
          color: selectedImages!.isValid ? Colors.grey[100] : Colors.red[100]),
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () {
                if (selectedImages.fileTypeEnum != FileTypeEnum.Doc) {
                  DialogUtils.showCustomDialogImage(
                      context, ref, selectedImages);
                }
              },
              child: Row(
                children: [
                  Container(
                      height: 50,
                      width: 50,
                      child: selectedImages.fileTypeEnum == FileTypeEnum.Doc
                          ? Icon(Icons.file_copy)
                          : Image.file(File(selectedImages?.file.path ?? ''))),
                ],
              ),
            ),
            SizedBox(
              width: 5,
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${selectedImages?.file.name ?? ""}',
                      maxLines: 3,
                      style: TextStyleWrapper.textStyle600(
                          color: CeColors.blackColor, fontSize: 16.sp)),
                  Text(
                      '${selectedImages?.fileSize ?? ""} ${selectedImages.fileSizeType.name}',
                      style: TextStyleWrapper.textStyle600(
                        color: selectedImages.fileSizeType == FileSizeEnum.MB
                            ? CeColors.redColor
                            : CeColors.grayColor,
                      )),
                ],
              ),
            ),
            SizedBox(
              width: 20,
            ),
            InkWell(
              onTap: () {
                ref
                    .watch(updateTicketDownTimeController)
                    .removeImageFromList(selectedImages?.file.name ?? "");
              },
              child: SvgPicture.asset(
                "assets/images/close_round_icon.svg",
                color: selectedImages!.fileSizeType == FileSizeEnum.MB
                    ? CeColors.redColor
                    : CeColors.grayColor,
              ),
            ),
            SizedBox(
              width: 10,
            )
          ],
        ),
      ),
    );
  }

  validateField() {
    if (ref.read(updateTicketDownTimeController).selectedCategory == null ||
        ref.read(updateTicketDownTimeController).selectedCategory!.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text('Please select Owner !!!'),
        ),
      );

      return 0;
    }

    if (ref.read(updateTicketDownTimeController).selectedSubCallType == null ||
        ref.read(updateTicketDownTimeController).selectedSubCallType!.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text('Please select Owner !!!'),
        ),
      );

      return 0;
    }

    if (ref.read(updateTicketDownTimeController).selectedCustomerRemark ==
        null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text('Please Select Customer !!!'),
        ),
      );

      return 0;
    }

    if (ref
            .read(updateTicketDownTimeController)
            .internalController
            .text
            .length <
        5) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text('internal remark must be greater than 5 characters'),
        ),
      );

      return 0;
    }

    if (ref.read(updateTicketDownTimeController).enableETA &&
        ref.read(updateTicketDownTimeController).selectedDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text('Please Select Date !!!'),
        ),
      );

      return 0;
    }

    if (ref.read(updateTicketDownTimeController).enableETA &&
        ref.read(updateTicketDownTimeController).selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text('Please Select Time !!!'),
        ),
      );

      return 0;
    }

    return 1;
  }

  String formatTime(TimeOfDay time) {
    final now = DateTime.now();
    final DateTime dateTime =
        DateTime(now.year, now.month, now.day, time.hour, time.minute);
    // return DateFormat.jm().format(dateTime);
    return DateFormat('hh:mm a').format(dateTime).toUpperCase();
  }
}
