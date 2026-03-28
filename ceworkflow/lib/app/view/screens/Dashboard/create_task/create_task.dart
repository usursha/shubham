import 'dart:io';
import 'package:ceworkflow/app/data/enums/filter_type_enum.dart';
import 'package:ceworkflow/app/data/exception_handler.dart';
import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/dialog_utils.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/utils/values.dart';
import 'package:ceworkflow/app/view/shared/app_version_widget.dart';
import 'package:ceworkflow/app/view/shared/card_widget.dart';
import 'package:ceworkflow/app/view/shared/dropdown_widget.dart';
import 'package:ceworkflow/app/view/shared/loaders.dart';
import 'package:ceworkflow/app/view/shared/searchable_dropdown_widget.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/Creat_Task_Controllers/create_task_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/home_screen_controller.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../../models/telemetry/telemetry_model.dart';



class CreateTaskScreen extends ConsumerStatefulWidget {
  const CreateTaskScreen({super.key});

  @override
  _CreateTaskScreenState createState() => _CreateTaskScreenState();
}

class _CreateTaskScreenState extends ConsumerState<CreateTaskScreen> {
  // List<String> items = [];
  // String? selectedItem;
  // List<String> filteredItems = [];

  final TextEditingController atmController = TextEditingController();

  @override
  void initState() {
    //-------- hide keyboard ------------
    SystemChannels.textInput.invokeMethod('TextInput.hide');

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      ref.watch(createTaskController).getAtmIdList();
      ref.watch(createTaskController).getReasonList();
      if (ref.watch(homeScreenController).apiCallStart != false) {
        ref.watch(homeScreenController).stopTimer();
      }
      getName();
    });

    super.initState();
  }

  getName() async {
    // ref.read(createTaskController).textEditingControllerReuestedBy.text =
    //     await SharedPrefUtils.getString('name') ?? '';
    //ref.read(createTaskController).textEditingControllerRequestedBy.text = '';

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final lpc = ref.watch(languageProvider);
    final ticketScreenLtResponse = lpc.ticketScreenLtResponse;
    return Scaffold(
      backgroundColor: Color(0XFFF2F2F2),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        leading: GestureDetector(
          onTap: ()
          {
            // ref.watch(bottomNavigationBarViewModelProvider).selectedIndex = 0;
            // ref.watch(bottomNavigationBarViewModelProvider).notifyListeners();
            ref.read(telemetryServiceController).collectEvent(CollectEvents(
                screen: "Create new task",
                action: "Taped on screen back button"
            ));
            DialogUtils.showCustomDialogDiscardCreateTicket(context, ref);
          },
          child: SizedBox(
              height: 24,
              width: 24,
              child: Center(
                child: SvgPicture.asset("assets/images/back_icon.svg",
                  height: 24,
                  width: 24,),
              )),
          // child: Icon(Icons.arrow_back_ios,size: 17,),
        ),
        title: Text(
            '${lpc.getTickLang(ticketScreenLtResponse, ticketScreenLtResponse?.ticketCreateNewTask, 'Create New Task')}',
            style: TextStyleWrapper.textStyle600(fontSize: 17.sp)
        ),
      ),
      body: GestureDetector(
        onTap: () {
          ref.read(telemetryServiceController).collectEvent(CollectEvents(
              screen: "Create new task",
              action: "Taped on Create task screen."
          ));
          FocusScopeNode currentFocus = FocusScope.of(context);
          if (!currentFocus.hasPrimaryFocus &&
              currentFocus.focusedChild != null) {
            currentFocus.focusedChild!.unfocus();
          }
        },
        child: Container(
          color: CeColors.backgroundColor,
          child: ref.watch(createTaskController).isLoading ?
             Center(
               child: SmallCircularLoader(),
             ) :
          Column(
            children: [
              SizedBox(
                height: 7,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15, right: 15),
                child: AppVersionWidget(),
              ),
              SizedBox(
                height: 7,
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 3.w),
                    child: Column(
                      children: [
                        CardWidget(
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 3.w,vertical: 2.h),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text(
                                    '${lpc.getTickLang(ticketScreenLtResponse, ticketScreenLtResponse?.ticketAtmId, 'ATM ID')}' +' *',
                                    style: TextStyleWrapper.textStyle400(color: CeColors.headingColor,fontSize: 16.sp)
                                  ),
                                  SizedBox(height: 5,),

                                  // CustomSearchDropdown(
                                  //     width: 88.w,
                                  //     hintText: '${lpc.getTickLang(ticketScreenLtResponse, ticketScreenLtResponse?.ticketAtmId, 'Select ATM ID')}',
                                  //     items: ref.watch(createTaskController).filteredItems!.map((item){
                                  //       return CustomDropdownModel(title: item.atmId!, value: item.atmId!);
                                  //     }).toList(),
                                  //     controller: atmController,
                                  //   selectedItem: CustomDropdownModel(title: ref.watch(createTaskController).selectedAtmid!, value: ref.watch(createTaskController).selectedAtmid!),
                                  //   onChanged: (CustomDropdownModel? value)
                                  //   {
                                  //     ref.watch(createTaskController).selectedAtmid = value!.value;
                                  //     ref.watch(createTaskController).notifyListeners();
                                  //   },
                                  // ),
                                  //
                                  // SizedBox(height: 5,),



                                  ref.watch(createTaskController).createTaskAtmidListResponse != null ?
                                  SearchableDropdownWidget(
                                    ref: ref,
                                    items: ref.watch(createTaskController).filteredItems!.map((item) => item.atmId!).toList(),
                                    dropdownTitle: "ATM Id",
                                    selectedValue: ref.watch(createTaskController).selectedAtmid ==
                                        "" ? "${lpc.getTickLang(ticketScreenLtResponse, ticketScreenLtResponse?.ticketAtmId, 'Select ATM ID')}" : ref.watch(createTaskController).selectedAtmid ??
                                        "",
                                    onChange: (value) async
                                    {
                                      ref.watch(createTaskController).selectedAtmid = value;
                                      ref.watch(createTaskController).notifyListeners();
                                    },
                                  )
                                      : const SizedBox(),

                                  // ref.watch(createTaskController).createTaskAtmidListResponse != null
                                  //     ? GestureDetector(
                                  //     onTap: _showSearchableDropdown,
                                  //     child: Container(
                                  //       decoration: BoxDecoration(
                                  //           borderRadius:
                                  //           BorderRadius.circular(15),
                                  //           border:
                                  //           Border.all(color: CeColors.borderColor)),
                                  //       child: AbsorbPointer(
                                  //         child: TextField(
                                  //           readOnly: true,
                                  //           decoration: InputDecoration(
                                  //               border: InputBorder.none,
                                  //               contentPadding: EdgeInsets.only(
                                  //                   left: 15,
                                  //                   right: 15,
                                  //                   top: 12,
                                  //                   bottom: 0),
                                  //               hintText: '${lpc.getTickLang(ticketScreenLtResponse, ticketScreenLtResponse?.ticketAtmId, 'Select ATM ID')}',
                                  //               hintStyle: GoogleFonts.lato(
                                  //                 textStyle: TextStyle(
                                  //                   fontSize: 15,
                                  //                   fontWeight: FontWeight.normal,
                                  //                   color: CeColors.hintTextColor,
                                  //                 ),
                                  //               ),
                                  //               label: Text(
                                  //                 ref
                                  //                     .watch(
                                  //                     createTaskController)
                                  //                     .selectedAtmid ==
                                  //                     ""
                                  //                     ? "${lpc.getTickLang(ticketScreenLtResponse, ticketScreenLtResponse?.ticketAtmId, 'Select ATM ID')}"
                                  //                     : ref
                                  //                     .watch(
                                  //                     createTaskController)
                                  //                     .selectedAtmid ??
                                  //                     "",
                                  //                 style: TextStyleWrapper.textStyle400(fontSize: 16.sp,color: ref
                                  //                     .watch(
                                  //                     createTaskController)
                                  //                     .selectedAtmid == null || ref
                                  //                     .watch(
                                  //                     createTaskController)
                                  //                     .selectedAtmid!.isEmpty ? Colors.grey :Color(0XFF2D2D2D))
                                  //               ),
                                  //               suffixIcon: Icon(
                                  //                 Icons
                                  //                     .keyboard_arrow_down_rounded,
                                  //                 color: Colors.black54,
                                  //               )),
                                  //         ),
                                  //       ),
                                  //     ))
                                  // ? Container(
                                  //     height: 50.0,
                                  //     decoration: BoxDecoration(
                                  //         borderRadius:
                                  //             BorderRadius.circular(7.0),
                                  //         border:
                                  //             Border.all(color: Colors.grey)),
                                  //     child: DropdownButtonHideUnderline(
                                  //       child: DropdownButtonFormField<
                                  //           CreateTaskAtmidListResponse>(
                                  //         icon: Icon(Icons.keyboard_arrow_down),
                                  //         value: ref
                                  //             .watch(createTaskController)
                                  //             .selectedAtmid,
                                  //         onChanged: (newValue) {
                                  //           ref
                                  //               .watch(createTaskController)
                                  //               .selectedAtmid = newValue;

                                  //         },
                                  //         isExpanded: true,
                                  //         items: ref
                                  //             .watch(createTaskController)
                                  //             .createTaskAtmidListResponse!
                                  //             .map<
                                  //                     DropdownMenuItem<
                                  //                         CreateTaskAtmidListResponse>>(
                                  //                 (value) {
                                  //           return DropdownMenuItem<
                                  //               CreateTaskAtmidListResponse>(
                                  //             value: value,
                                  //             child: Text(
                                  //               value.atmId!,
                                  //               style: GoogleFonts.lato(
                                  //                 textStyle: const TextStyle(
                                  //                   fontSize: 16,
                                  //                   fontWeight: AppSize.fw400,
                                  //                   color: Color(0XFF2D2D2D),
                                  //                 ),
                                  //               ),
                                  //             ),
                                  //           );
                                  //         }).toList(),
                                  //         hint: Text(
                                  //           "${lpc.getTickLang(ticketScreenLtResponse, ticketScreenLtResponse?.ticketAtmId, 'Select ATM ID')}",
                                  //           style: TextStyle(
                                  //               color: Colors.grey,
                                  //               fontSize: 16,
                                  //               fontWeight: FontWeight.w600),
                                  //         ),
                                  //         decoration: InputDecoration(
                                  //             border: InputBorder.none,
                                  //             contentPadding: EdgeInsets.only(
                                  //                 left: 15,
                                  //                 right: 15,
                                  //                 top: 8,
                                  //                 bottom: 8)),
                                  //       ),
                                  //     ),
                                  //   )
                                  //     : Container(
                                  //   child: Text("unable to load ATM List"),
                                  // ),
                                  SizedBox(height: 15),
                                  Text(
                                    '${lpc.getTickLang(ticketScreenLtResponse, ticketScreenLtResponse?.ticketRequestedBy, 'Requested By')}' +' *',
                                      style: TextStyleWrapper.textStyle400(color: CeColors.headingColor,fontSize: 16.sp)
                                  ),
                                  SizedBox(
                                    height: 5,
                                  ),

                                  Container(
                                    height: CeValues.controlsHeight,
                                    width: 90.w,
                                    alignment: Alignment.centerLeft,
                                    // padding: EdgeInsets.symmetric(horizontal: 16),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(8.0),
                                        border: Border.all(color: CeColors.borderColor)),
                                    child: TextField(
                                      // readOnly: true,
                                      controller: ref
                                          .watch(createTaskController)
                                          .textEditingControllerRequestedBy,
                                      onTap: (){
                                        ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                            screen: "Create task screen",
                                            action: "Taped on requested by textFiled with text ${ref
                                                .watch(createTaskController)
                                                .textEditingControllerRequestedBy.text}"
                                        ));
                                      },
                                      decoration: InputDecoration(
                                        border: InputBorder.none,
                                        isDense: true,
                                        contentPadding: EdgeInsets.only(
                                            left: 15, right: 15, top: 8, bottom: 8),
                                        hintText:
                                        '${lpc.getTickLang(ticketScreenLtResponse, ticketScreenLtResponse?.ticketRequestedBy, 'Requested By')}',
                                        hintStyle: TextStyleWrapper.textStyle400(color: CeColors.hintTextColor,fontSize: 16.sp)
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 15),
                                  Text(
                                    '${lpc.getTickLang(ticketScreenLtResponse, ticketScreenLtResponse?.ticketReason, 'Reason')}' +' *',
                                      style: TextStyleWrapper.textStyle400(color: CeColors.headingColor,fontSize: 16.sp)
                                  ),
                                  SizedBox(
                                    height: 5,
                                  ),
                                  ref
                                      .watch(createTaskController)
                                      .createTaskReasonsList.isNotEmpty || ref
                                      .watch(createTaskController)
                                      .createTaskReasonsList != null
                                      ?
                                  DropdownWidget(
                                    items: ref
                                        .watch(createTaskController)
                                        .createTaskReasonsList.map((item) => item.reason!).toList(),
                                    dropdownTitle: "Reason",
                                    selectedValue: ref
                                        .watch(createTaskController)
                                        .selectedReason,
                                    onChange: (value) async
                                    {
                                      ref.watch(createTaskController).selectedReason = value;
                                      ref.watch(createTaskController).notifyListeners();
                                    },
                                  ) : const SizedBox(),

                                  // ref
                                  //     .watch(createTaskController)
                                  //     .createTaskReasonsList.isNotEmpty || ref
                                  //     .watch(createTaskController)
                                  //     .createTaskReasonsList != null
                                  //     ? Container(
                                  //   height: 50.0,
                                  //   decoration: BoxDecoration(
                                  //       borderRadius:
                                  //       BorderRadius.circular(15),
                                  //       border:
                                  //       Border.all(color: CeColors.borderColor)),
                                  //   child: DropdownButtonHideUnderline(
                                  //     child: DropdownButtonFormField<
                                  //         String>(
                                  //       icon: Icon(Icons.keyboard_arrow_down),
                                  //       value: ref
                                  //           .watch(createTaskController)
                                  //           .selectedReason,
                                  //       onChanged: (newValue) {
                                  //         ref
                                  //             .watch(createTaskController)
                                  //             .selectedReason = newValue;
                                  //       },
                                  //       isExpanded: true,
                                  //       items: ref
                                  //           .watch(createTaskController)
                                  //           .createTaskReasonsList
                                  //           .map<
                                  //           DropdownMenuItem<
                                  //               String>>(
                                  //               (value) {
                                  //             return DropdownMenuItem<
                                  //                 String>(
                                  //               value: value.reason,
                                  //               child: Text(
                                  //                 value.reason!,
                                  //                 style: GoogleFonts.lato(
                                  //                   textStyle: const TextStyle(
                                  //                     fontSize: 16,
                                  //                     fontWeight: AppSize.fw400,
                                  //                     color: Color(0XFF2D2D2D),
                                  //                   ),
                                  //                 ),
                                  //               ),
                                  //             );
                                  //           }).toList(),
                                  //       hint: Text(
                                  //         "${lpc.getTickLang(ticketScreenLtResponse, ticketScreenLtResponse?.ticketReason, 'Select Reason')}",
                                  //           style: TextStyleWrapper.textStyle400(color: CeColors.hintTextColor,fontSize: 16.sp)
                                  //       ),
                                  //       decoration: InputDecoration(
                                  //           border: InputBorder.none,
                                  //           contentPadding: EdgeInsets.only(
                                  //               left: 15,
                                  //               right: 15,
                                  //               top: 8,
                                  //               bottom: 8)),
                                  //     ),
                                  //   ),
                                  // )
                                  //     : Container(),
                                  SizedBox(height: 15),
                                  Text(
                                    '${lpc.getTickLang(ticketScreenLtResponse, ticketScreenLtResponse?.ticketAttachDocumentOptional, 'Attach Document (Optional)')}',
                                      style: TextStyleWrapper.textStyle400(color: CeColors.headingColor,fontSize: 16.sp)
                                  ),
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
                                              ),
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
                                                  borderRadius: BorderRadius.all(
                                                      Radius.circular(10)))),
                                          onPressed: ref.watch(createTaskController).selectedDocs.length >= 5 ? () {
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(
                                              SnackBar(
                                                backgroundColor: Colors.red,
                                                content: Text(
                                                    'Maximum 5 photo can be selected'),
                                              ),
                                            );
                                          }
                                              : () async {
                                            DialogUtils.showLoader(
                                                NavigationService.navigatorKey
                                                    .currentState!.context);
                                            await ref
                                                .watch(createTaskController)
                                                .requestPermissions(2);

                                            Navigator.of(NavigationService
                                                .navigatorKey
                                                .currentState!
                                                .context)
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

                                              SvgPicture.asset("assets/images/attachment_icon.svg"),
                                              SizedBox(
                                                width: 5,
                                              ),
                                              Text(
                                                '${lpc.getTickLang(ticketScreenLtResponse, ticketScreenLtResponse?.ticketUpload, 'Upload')}',
                                              ),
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
                                                  borderRadius: BorderRadius.all(
                                                      Radius.circular(10)))),
                                          onPressed:
                                          ref.watch(createTaskController).selectedDocs.length >= 5 ?
                                              () {
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(
                                              SnackBar(
                                                backgroundColor: Colors.red,
                                                content: Text(
                                                    'Maximum 5 photo can be selected'),
                                              ),
                                            );
                                          }
                                              :
                                              () async {
                                                ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                                    screen: "Create new task",
                                                    action: "Taped on upload icon"
                                                ));
                                            uploadGalleryBottomSheet();
                                            // DialogUtils.showLoader(
                                            //     NavigationService.navigatorKey
                                            //         .currentState!.context);
                                            // await ref
                                            //     .watch(createTaskController)
                                            //     .requestPermissions(1);
                                            //
                                            // Navigator.of(NavigationService
                                            //         .navigatorKey
                                            //         .currentState!
                                            //         .context)
                                            //     .pop();
                                            // Navigator.of(context).push(
                                            //   MaterialPageRoute(builder: (context) => const NewScreen()));
                                          },
                                        ),
                                      ),
                                    ],
                                  ),

                                  SizedBox(height: 1.h,),

                                  Text(
                                      'Note: Documents must be under 1 MB',
                                      style: TextStyleWrapper.textStyle600(color: CeColors.redColor)
                                  ),

                                  if (ref.watch(createTaskController).selectedDocs?.length != 0)
                                    Column(
                                      children: [
                                        SizedBox(
                                          height: 1.h,
                                        ),
                                        Text(
                                            '${lpc.getTickLang(ticketScreenLtResponse, ticketScreenLtResponse?.ticketUploadedDocuments, 'Uploaded Documents')} : ${ref.watch(createTaskController).selectedDocs.length} ',
                                            style: TextStyleWrapper.textStyle600(color: CeColors.titleColor)
                                        ),
                                      ],
                                    ),
                                  SizedBox(
                                    height: 1.h,
                                  ),

                                  ListView.builder(
                                      shrinkWrap: true,
                                      physics: NeverScrollableScrollPhysics(),
                                      itemCount: ref.watch(createTaskController).selectedDocs?.length ?? 0,
                                      itemBuilder: (BuildContext context, int index) {
                                        return Padding(
                                          padding: const EdgeInsets.symmetric(vertical: 3),
                                          child: getCustomImageCard(ref
                                              .watch(createTaskController)
                                              .selectedDocs![index]),
                                        );
                                      }),
                                  SizedBox(
                                    height: 15,
                                  ),
                                  Text(
                                    '${lpc.getTickLang(ticketScreenLtResponse, ticketScreenLtResponse?.ticketComment, 'Comment')}' +' *',
                                      style: TextStyleWrapper.textStyle400(color: CeColors.headingColor,fontSize: 16.sp)
                                  ),
                                  SizedBox(
                                    height: 5,
                                  ),
                                  Container(
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(15),
                                        border: Border.all(color: CeColors.borderColor)),
                                    child: TextField(
                                      controller: ref
                                          .watch(createTaskController)
                                          .textEditingControllerComments,
                                      decoration: InputDecoration(
                                        border: InputBorder.none,
                                        contentPadding: EdgeInsets.only(
                                            left: 15, right: 15, top: 8, bottom: 8),
                                        hintText:
                                        '${lpc.getTickLang(ticketScreenLtResponse, ticketScreenLtResponse?.ticketEnterRemarkHere, 'Enter Remark Here')}',
                                          hintStyle: TextStyleWrapper.textStyle400(color: CeColors.hintTextColor,fontSize: 16.sp)
                                      ),
                                      maxLines: 3,
                                    ),
                                  ),
                                  SizedBox(
                                    height: 15,
                                  ),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: OutlinedButton(
                                          child: Text(
                                              '${lpc.getTickLang(ticketScreenLtResponse, ticketScreenLtResponse?.ticketReset, 'Reset')}'),
                                          style: OutlinedButton.styleFrom(
                                              side: BorderSide(
                                                width: 1.0,
                                                color: Color(0XFFFF0026),
                                                style: BorderStyle.solid,
                                              ),
                                              foregroundColor: Color(0XFFFF0026),
                                              textStyle: GoogleFonts.lato(
                                                textStyle: const TextStyle(
                                                  fontSize: 14,
                                                  fontWeight: AppSize.fw600,
                                                  color: Color(0XFF2D2D2D),
                                                ),
                                              ),
                                              shape: RoundedRectangleBorder(
                                                  borderRadius: BorderRadius.all(
                                                      Radius.circular(10)))),
                                          onPressed: () {
                                            ref.watch(createTaskController).reset();

                                            ref
                                                .watch(createTaskController)
                                                .notifyListeners();
                                            // Navigator.of(context).push(
                                            //   MaterialPageRoute(builder: (context) => const NewScreen()));
                                          },
                                        ),
                                      ),
                                      SizedBox(
                                        width: 5,
                                      ),
                                      Expanded(
                                        child: OutlinedButton(
                                          child: Text(
                                              '${lpc.getTickLang(ticketScreenLtResponse, ticketScreenLtResponse?.ticketSubmit, 'Submit')}'),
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
                                                  borderRadius: BorderRadius.all(
                                                      Radius.circular(10)))),
                                          onPressed: () async {
                                            List<FileModel> selectedDocs = ref.read(createTaskController).selectedDocs.where((item) => item.fileSizeType == FileSizeEnum.MB).toList();
                                            if(selectedDocs.length != 0)
                                              {
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(
                                                  SnackBar(
                                                    backgroundColor: Colors.red,
                                                    content: Text(
                                                        'Documents must be under 1 MB'),
                                                  ),
                                                );
                                                return;

                                              }else if (ref.read(createTaskController).selectedAtmid!.isEmpty || ref.read(createTaskController).selectedAtmid! == null) {
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                SnackBar(
                                                  backgroundColor: Colors.red,
                                                  content: Text(
                                                      'Please select ATM Id'),
                                                ),
                                              );

                                              return;
                                            }else if (ref
                                                .read(createTaskController)
                                                .textEditingControllerRequestedBy.text.isEmpty) {
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                SnackBar(
                                                  backgroundColor: Colors.red,
                                                  content: Text(
                                                      'Please enter Requested By'),
                                                ),
                                              );

                                              return;
                                            }else if (ref
                                                .read(createTaskController)
                                                .selectedReason == null) {
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                SnackBar(
                                                  backgroundColor: Colors.red,
                                                  content: Text(
                                                      'Please select reason'),
                                                ),
                                              );

                                              return;
                                            }else if (ref
                                                .read(createTaskController)
                                                .textEditingControllerComments
                                                .text
                                                .length <
                                                5) {
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                SnackBar(
                                                  backgroundColor: Colors.red,
                                                  content: Text(
                                                      'Comment must be greater than 5 character'),
                                                ),
                                              );

                                              return;
                                            }

                                            try {
                                              DialogUtils.showLoader(
                                                  NavigationService.navigatorKey
                                                      .currentState!.context);
                                              // String? base64Image = ref
                                              //             .read(
                                              //                 createTaskController)
                                              //             .imagesSelected ==
                                              //         null
                                              //     ? ''
                                              //     : await convertImageToBase64(ref
                                              //         .read(createTaskController)
                                              //         .imagesSelected!);

                                              String atmid = ref
                                                  .read(createTaskController)
                                                  .selectedAtmid!;
                                              String createdBy = ref
                                                  .read(createTaskController)
                                                  .textEditingControllerRequestedBy
                                                  .text;
                                              String reason = ref
                                                  .read(createTaskController)
                                                  .selectedReason!;
                                              // String documentname = ref
                                              //             .read(
                                              //                 createTaskController)
                                              //             .imagesSelected !=
                                              //         null
                                              //     ? ref
                                              //         .read(createTaskController)
                                              //         .imagesSelected!
                                              //         .name
                                              //     : '';
                                              // String document = base64Image!;
                                              String comment = ref
                                                  .read(createTaskController)
                                                  .textEditingControllerComments
                                                  .text;


                                              int? temp = await ref.watch(createTaskController).createTicket(
                                                  atmId: atmid,
                                                  createdBy: createdBy,
                                                  reason: reason,
                                                  ref: ref,
                                                  documentList: ref.read(createTaskController).selectedDocs,
                                                  comment: comment);


                                              if (temp == 1) {
                                                // Navigator.of(NavigationService.navigatorKey.currentState!.context).pop();
                                                // ref.watch(createTaskController).reset();
                                                //
                                                // ref.watch(createTaskController).notifyListeners();

                                                // DialogUtils.showCustomDialogCreatTicketSuccess(
                                                //     NavigationService.navigatorKey.currentContext!, ref, atmid);
                                                // ScaffoldMessenger.of(context)
                                                //     .showSnackBar(
                                                //   SnackBar(
                                                //     backgroundColor: Colors.green,
                                                //     content:
                                                //         Text('New Ticket Created'),
                                                //   ),
                                                // );
                                              } else {
                                                Navigator.of(NavigationService
                                                    .navigatorKey
                                                    .currentState!
                                                    .context)
                                                    .pop();

                                                DialogUtils
                                                    .showCustomDialogCreatTicketErrorApi(
                                                    NavigationService
                                                        .navigatorKey
                                                        .currentContext!,
                                                    ref,
                                                    atmid);
                                                // ScaffoldMessenger.of(context)
                                                //     .showSnackBar(
                                                //   SnackBar(
                                                //     backgroundColor: Colors.red,
                                                //     content: Text(
                                                //         'Something Went Wrong in api!!!'),
                                                //   ),
                                                // );
                                              }
                                            } catch (e) {
                                              ExceptionHandler().exceptionLog(msg: "Create ticket catch error $e");
                                              Navigator.of(NavigationService
                                                  .navigatorKey
                                                  .currentState!
                                                  .context)
                                                  .pop();

                                              DialogUtils
                                                  .showCustomDialogCreatTicketError(
                                                  NavigationService.navigatorKey
                                                      .currentContext!,
                                                  ref,
                                                  ref
                                                      .read(
                                                      createTaskController)
                                                      .selectedAtmid!);

                                              // ScaffoldMessenger.of(context)
                                              //     .showSnackBar(
                                              //   SnackBar(
                                              //     backgroundColor: Colors.red,
                                              //     content: Text(
                                              //         'Something Went Wrong!!!'),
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
                            )),
                        SizedBox(
                          height: 30,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void uploadGalleryBottomSheet(){
    showModalBottomSheet(
        context: context,
        builder: (builder){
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
                        padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 10),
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
                              onTap: ()
                                {
                                  ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                      screen: "Create new task",
                                      action: "Taped on upload attachments cross icon."
                                  ));
                                  Navigator.pop(context);
                                },
                                child: Icon(Icons.close))
                          ],
                        ),
                      ),
              
                      Divider(),
              
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 10),
                        child: InkWell(
                          onTap: () async
                          {
                            ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                screen: "Create new task",
                                action: "Taped on camera icon"
                            ));
                            Navigator.pop(context);
                            DialogUtils.showLoader(
                                NavigationService.navigatorKey
                                    .currentState!.context);
                            await ref
                                .watch(createTaskController)
                                .requestPermissions(2);

                            Navigator.of(NavigationService
                                .navigatorKey
                                .currentState!
                                .context)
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
              
                      const SizedBox(height: 10,),
              
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 10),
                        child: InkWell(
                          onTap: () async
                          {
                            ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                screen: "Create new task",
                                action: "Taped on Gallery button"
                            ));
                            Navigator.pop(context);
                            DialogUtils.showLoader(
                                NavigationService.navigatorKey
                                    .currentState!.context);
                            await ref
                                .watch(createTaskController)
                                .requestPermissions(1);

                            Navigator.of(NavigationService
                                .navigatorKey
                                .currentState!
                                .context)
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
              
                      const SizedBox(height: 10,),
              
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 10),
                        child: InkWell(
                          onTap: () async
                          {
                            ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                screen: "Create new task",
                                action: "Taped on document button"
                            ));
                            Navigator.pop(context);
                            DialogUtils.showLoader(
                                NavigationService.navigatorKey
                                    .currentState!.context);
                            await ref
                                .watch(createTaskController)
                                .requestPermissions(3);

                            Navigator.of(NavigationService
                                .navigatorKey
                                .currentState!
                                .context)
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
        }
    );
  }

  Widget getCustomImageCard(FileModel? selectedImages) {
    return Container(
      decoration: BoxDecoration(
          border: Border.all(color: selectedImages!.fileSizeType == FileSizeEnum.MB ? CeColors.redColor : CeColors.borderColor),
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
                ref.read(telemetryServiceController).collectEvent(CollectEvents(
                    screen: "Create new task",
                    action: "Taped on Selected images card"
                ));
                if(selectedImages.fileTypeEnum != FileTypeEnum.Doc)
                {
                  DialogUtils.showCustomDialogImage(context, ref, selectedImages);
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
                  Text(
                    '${selectedImages?.file.name ?? ""}',
                    maxLines: 3,
                    style: TextStyleWrapper.textStyle600(
                      color: CeColors.blackColor,
                      fontSize: 16.sp
                    )
                  ),
                  Text(
                    '${selectedImages?.fileSize ?? ""} ${selectedImages.fileSizeType.name}',
                      style: TextStyleWrapper.textStyle600(
                        color: selectedImages.fileSizeType == FileSizeEnum.MB ? CeColors.redColor : CeColors.grayColor,
                      )
                  ),
                ],
              ),
            ),
            SizedBox(
              width: 20,
            ),
            InkWell(
              onTap: ()
              {
                ref.read(telemetryServiceController).collectEvent(CollectEvents(
                    screen: "Create new task",
                    action: "Taped on close icon picked images"
                ));
                ref.watch(createTaskController).removeImageFromList(selectedImages?.file.name ?? "");
              },
              child: SvgPicture.asset("assets/images/close_round_icon.svg",color: selectedImages!.fileSizeType == FileSizeEnum.MB ? CeColors.redColor : CeColors.grayColor,),
            ),
            SizedBox(width: 10,)
          ],
        ),
      ),
    );
  }

  void _showSearchableDropdown() {
    ref.watch(createTaskController).resetSearchFilter();
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: Text('Select a atmid'),
              content: Consumer(builder: (context, ref, child) {
                final controller = ref.watch(createTaskController);
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      decoration: InputDecoration(hintText: 'Search'),
                      onChanged: (value) {
                        // ref.watch(createTaskController).filteredItems = ref
                        //     .watch(createTaskController)
                        //     .createTaskAtmidListResponse!
                        //     .where((item) => item.atmId!
                        //         .toLowerCase()
                        //         .contains(value.toLowerCase()))
                        //     .toList();

                        controller.searchFilter(value);

                        // ref.watch(createTaskController).notifyListeners();
                      },
                    ),
                    Expanded(
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: controller.filteredItems?.length ?? 0,
                        itemBuilder: (context, index) {
                          return ListTile(
                            title:
                                Text(controller.filteredItems![index].atmId!),
                            onTap: () {
                              controller.selectedAtmid =
                                  controller.filteredItems![index].atmId!;
                              controller.notifyListeners();

                              Navigator.of(context).pop();
                            },
                          );
                        },
                      ),
                    ),
                  ],
                );
              }),
            );
          },
        );
      },
    );
  }
}
