import 'dart:convert';
import 'dart:developer';
import 'dart:html' as html;
import 'dart:typed_data';

import 'package:auto_route/auto_route.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ops360/Utils/Constants/size.dart';
import 'package:ops360/Utils/dialog_utils.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';
import 'package:ops360/app/core/routing/route_names.dart';
import 'package:ops360/Utils/sidebar_stack_container/sidebar_stack_container.dart';
import 'package:ops360/models/download_file_model.dart';

import '../../../../../../Data/Remote/Network/retrofit/api_calls.dart';
import '../../../../../../Utils/Constants/colors.dart';
import '../../../../Controllers/side_bar_controller.dart';
import '../../../../riverpod_controllers.dart';
import '../../../Sidebar/cm_sidebar_widget.dart';

@RoutePage()
class TicketForCmApprovalScreen extends ConsumerStatefulWidget {
  final dynamic raisedTicket;
  const TicketForCmApprovalScreen({
    super.key,
    this.raisedTicket,
  });

  @override
  _TicketForCmApprovalScreenState createState() => _TicketForCmApprovalScreenState();
}

class _TicketForCmApprovalScreenState extends ConsumerState<TicketForCmApprovalScreen> {
  // if((raisedTickets[index]['status']??"").toString().contains('OPEN'))
  String _atmId = 'ATM001';
  String _requestedBy = 'John Doe';
  String _reason = 'Replacement';
  List<String> rejectectionReasons = ['Other'];
  List<dynamic> documentList = [];
  TextEditingController commentController = TextEditingController(text: '');
  //var dcoName;
  String responseApprovedRefNo = '';
  String _dateTime = "";
  String _userName = "";

  @override
  void initState() {
    if (widget.raisedTicket == null) {
      print("raised ticket is null");
      context.router.navigate(const DashboardRoute());
    }
    fetchRaisedTicketRejectectionReasons();
    super.initState();
  }

  void _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();
    if (result != null) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    _atmId = widget.raisedTicket['atmId'] ?? "";
    _requestedBy = widget.raisedTicket['createdBy'] ?? "";
    _reason = widget.raisedTicket['reason'] ?? "";
    commentController.text = widget.raisedTicket['comment'];
    documentList = widget.raisedTicket['documents'] ?? [];
    _dateTime = widget.raisedTicket['createdDate'] ?? "";
    _userName = widget.raisedTicket['username'] ?? "";
    return ResponsiveSizer(
        context: context,
        builder: (context, s, t) {
          return Scaffold(
            backgroundColor: const Color(0XFFF2F2F2),
            body: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.only(left: 20, top: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap: () {
                            context.router.navigate(const DashboardRoute());
                          },
                          child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                boxShadow: [
                                  BoxShadow(
                                      color: Colors.black.withOpacity(0.1),
                                      blurRadius: 3.0,
                                      offset: const Offset(0.0, 1.0)),
                                ],
                                borderRadius: const BorderRadius.all(
                                  Radius.circular(100),
                                ),
                              ),
                              child: const Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Icon(
                                  Icons.arrow_back_ios_new_rounded,
                                  size: 13,
                                ),
                              )),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text("Ticket Number: ${widget.raisedTicket['ticketNumber'] ?? ""}",
                                style:
                                    TextStyleWrapper.textStyle600(color: ColorWrapper.onLayerPrimary, fontSize: 20.px)),
                            Text(
                              "Created by $_userName | Date: $_dateTime",
                              style: GoogleFonts.lato(
                                  textStyle:
                                      TextStyleWrapper.textStyle400(color: ColorWrapper.greyColor, fontSize: 15.px)),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Container(
                      decoration: BoxDecoration(
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                                color: Colors.black.withOpacity(0.1), blurRadius: 3.0, offset: const Offset(0.0, 1.0)),
                          ],
                          borderRadius: const BorderRadius.all(
                            Radius.circular(10),
                          ),
                          border: Border.all(color: AppColor.blackColor, width: 0.2)),
                      width: 722,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text("Below are the ticket details for approval.",
                                style: TextStyleWrapper.textStyle400(
                                    color: ColorWrapper.greyColor, fontSize: 16.px, fontStyle: FontStyle.italic)),
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      Text(
                                        'ATM ID',
                                        style: TextStyleWrapper.textStyle600(
                                            color: ColorWrapper.onLayerPrimary, fontSize: 15.px),
                                      ),
                                      const SizedBox(
                                        height: 8,
                                      ),
                                      contentData(data: _atmId)
                                      // AbsorbPointer(
                                      //   absorbing: true,
                                      //   child: Container(
                                      //     height: 50.0,
                                      //     decoration: BoxDecoration(
                                      //         borderRadius:
                                      //             BorderRadius.circular(7.0),
                                      //         border: Border.all(
                                      //             color: Colors.grey)),
                                      //     child: DropdownButtonHideUnderline(
                                      //       child:
                                      //           DropdownButtonFormField<String>(
                                      //         icon: const SizedBox.shrink(),
                                      //         value: _atmId,
                                      //         onChanged: (value) {
                                      //           setState(() {
                                      //             _atmId = value!;
                                      //           });
                                      //         },
                                      //         isExpanded: true,
                                      //         items: <String>[
                                      //           _atmId,
                                      //           'ATM001',
                                      //           'ATM002',
                                      //           'ATM003',
                                      //           // Add more ATM IDs as needed
                                      //         ].map((id) {
                                      //           return DropdownMenuItem<String>(
                                      //             value: id,
                                      //             child: Text(id),
                                      //           );
                                      //         }).toList(),
                                      //         decoration: const InputDecoration(
                                      //             border: InputBorder.none,
                                      //             contentPadding:
                                      //                 EdgeInsets.only(
                                      //                     left: 15,
                                      //                     right: 15,
                                      //                     top: 8,
                                      //                     bottom: 8)),
                                      //       ),
                                      //     ),
                                      //   ),
                                      // ),
                                    ],
                                  ),
                                ),
                                const SizedBox(
                                  width: 10,
                                ),
                                Expanded(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      Text('Requested By',
                                          style: TextStyleWrapper.textStyle600(
                                              color: ColorWrapper.onLayerPrimary, fontSize: 15.px)),
                                      const SizedBox(
                                        height: 8,
                                      ),
                                      // ExpansionTile(title: _requestedBy)
                                      contentData(data: _requestedBy)
                                      //  Container(
                                      //       width: MediaQuery.of(context).size.width*0.25,
                                      //      //constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width*0.21),
                                      //      child: ExpandableTextTile(data: _requestedBy,),)
                                      // AbsorbPointer(
                                      //   absorbing: true,
                                      //   child: Container(
                                      //     height: 50.0,
                                      //     decoration: BoxDecoration(
                                      //         borderRadius:
                                      //             BorderRadius.circular(7.0),
                                      //         border: Border.all(
                                      //             color: Colors.grey)),
                                      //     child: DropdownButtonHideUnderline(
                                      //       child:
                                      //           DropdownButtonFormField<String>(
                                      //         icon: const Icon(
                                      //             Icons.keyboard_arrow_down),
                                      //         value: _requestedBy,
                                      //         onChanged: (value) {
                                      //           setState(() {
                                      //             _requestedBy = value!;
                                      //           });
                                      //         },
                                      //         items: <String>[
                                      //           _requestedBy,
                                      //           'John Doe',
                                      //           'Jane Smith',
                                      //           'Alice Johnson',
                                      //           // Add more names as needed
                                      //         ].map((name) {
                                      //           return DropdownMenuItem<String>(
                                      //             value: name,
                                      //             child: Container(
                                      //                 constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width*0.21),
                                      //                 child: Text(name,maxLines: 2,overflow: TextOverflow.ellipsis,)),
                                      //           );
                                      //         }).toList(),
                                      //         decoration: const InputDecoration(
                                      //             border: InputBorder.none,
                                      //             contentPadding:
                                      //                 EdgeInsets.only(
                                      //                     left: 15,
                                      //                     right: 15,
                                      //                     top: 8,
                                      //                     bottom: 8)),
                                      //       ),
                                      //     ),
                                      //   ),
                                      // ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 20,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text('Reason',
                                    style: TextStyleWrapper.textStyle600(
                                        color: ColorWrapper.onLayerPrimary, fontSize: 15.px)),
                                const SizedBox(
                                  height: 8,
                                ),
                                contentData(data: _reason)
                                // AbsorbPointer(
                                //   absorbing: true,
                                //   child: Container(
                                //     height: 50.0,
                                //     decoration: BoxDecoration(
                                //         borderRadius:
                                //             BorderRadius.circular(7.0),
                                //         border: Border.all(color: Colors.grey)),
                                //     child: DropdownButtonHideUnderline(
                                //       child: DropdownButtonFormField<String>(
                                //         icon: const SizedBox.shrink(),
                                //         value: _reason,
                                //         onChanged: (value) {
                                //           setState(() {
                                //             _reason = value!;
                                //           });
                                //         },
                                //         items: <String>[
                                //           _reason,
                                //           'Replacement',
                                //           'Repair',
                                //           'Maintenance',
                                //           'Other',
                                //         ].map((reason) {
                                //           return DropdownMenuItem<String>(
                                //             value: reason,
                                //             child: Text(reason),
                                //           );
                                //         }).toList(),
                                //         decoration: const InputDecoration(
                                //             border: InputBorder.none,
                                //             contentPadding: EdgeInsets.only(
                                //                 left: 15,
                                //                 right: 15,
                                //                 top: 8,
                                //                 bottom: 8)),
                                //       ),
                                //     ),
                                //   ),
                                // ),
                              ],
                            ),
                            const SizedBox(height: 20.0),
                            Text('Attach Document(Optional)',
                                style:
                                    TextStyleWrapper.textStyle600(color: ColorWrapper.onLayerPrimary, fontSize: 15.px)),
                            documentList.isEmpty
                                ? Text('No attached document',
                                    style: TextStyleWrapper.textStyle600(
                                        color: ColorWrapper.onLayerPrimary, fontSize: 15.px))
                                : Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const SizedBox(height: 8.0),
                                      GridView.count(
                                        crossAxisCount: 3, // Number of columns
                                        shrinkWrap: true,
                                        crossAxisSpacing: 15,
                                        childAspectRatio: 18 / 7,
                                        mainAxisSpacing: 20, // Prevents GridView from taking up infinite height
                                        physics: AlwaysScrollableScrollPhysics(), // Disable scrolling in the grid
                                        children: documentList.map((element) {
                                          int index = documentList.indexOf(element);
                                          return DottedBorder(
                                            color: Colors.black,
                                            strokeWidth: 0.2,
                                            dashPattern: [6, 3],
                                            radius: Radius.circular(60),
                                            stackFit: StackFit.passthrough,
                                            strokeCap: StrokeCap.round,
                                            child: Container(
                                              width: MediaQuery.of(context).size.width * 0.16,
                                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                                              // margin: const EdgeInsets.symmetric(
                                              //     vertical: 12),
                                              //decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
                                              // decoration: const BoxDecoration(
                                              //     color: Colors.transparent,
                                              //     borderRadius: BorderRadius.all(
                                              //         Radius.circular(8.0)),
                                              //     border: Border(
                                              //         right: BorderSide(
                                              //             color: AppColor
                                              //                 .greyExtraLightColor,
                                              //             style:
                                              //                 BorderStyle.solid,
                                              //             width: 1),
                                              //         left: BorderSide(
                                              //             color: AppColor
                                              //                 .greyExtraLightColor,
                                              //             style:
                                              //                 BorderStyle.solid,
                                              //             width: 1),
                                              //         bottom: BorderSide(
                                              //             color: AppColor
                                              //                 .greyExtraLightColor,
                                              //             style:
                                              //                 BorderStyle.solid,
                                              //             width: 1),
                                              //         top: BorderSide(
                                              //             color: AppColor
                                              //                 .greyExtraLightColor,
                                              //             style:
                                              //                 BorderStyle.solid,
                                              //             width: 1))),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                children: [
                                                  const Image(
                                                    image: Svg('assets/images/image_svg.svg'),
                                                    width: 24,
                                                    height: 24,
                                                  ),
                                                  const SizedBox(width: 16),
                                                  Flexible(
                                                    child: Text(documentList[index],
                                                        overflow: TextOverflow.ellipsis,
                                                        maxLines: 3,
                                                        style: GoogleFonts.lato(
                                                            textStyle: const TextStyle(
                                                                color: AppColor.blackColor,
                                                                letterSpacing: -0.4,
                                                                fontSize: 13))),
                                                  ),
                                                  const SizedBox(width: 16),
                                                  // Container(
                                                  //   child: Column(
                                                  //     mainAxisSize:
                                                  //         MainAxisSize.min,
                                                  //     mainAxisAlignment:
                                                  //         MainAxisAlignment
                                                  //             .center,
                                                  //     crossAxisAlignment:
                                                  //         CrossAxisAlignment
                                                  //             .start,
                                                  //     children: [
                                                  //
                                                  //
                                                  //       // Padding(
                                                  //       //   padding: const EdgeInsets.only(top: 4.0),
                                                  //       //   child: Text('',
                                                  //       //       style: GoogleFonts.lato(
                                                  //       //           textStyle: TextStyle(
                                                  //       //               color: AppColor.greyLightColor,
                                                  //       //               fontSize: 14
                                                  //       //           )
                                                  //       //       )),
                                                  //       // )
                                                  //     ],
                                                  //   ),
                                                  // ),
                                                  GestureDetector(
                                                    onTap: () {
                                                      ///File Download Method is Here
                                                      //downloadTicketDocument(widget.raisedTicket);
                                                      downloadFile(widget.raisedTicket, index);
                                                    },
                                                    child: Image(
                                                      image: Svg('assets/images/download.svg'),
                                                      width: 24,
                                                      height: 24,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          );
                                        }).toList(),
                                      ),
                                      // Row(
                                      //   children: documentList.map((element) {
                                      //     int index =
                                      //         documentList.indexOf(element);
                                      //     return DottedBorder(
                                      //       color: Colors.black,
                                      //       strokeWidth: 0.2,
                                      //       dashPattern: [6, 3],
                                      //       radius: Radius.circular(60),
                                      //       stackFit: StackFit.passthrough,
                                      //       strokeCap: StrokeCap.round,
                                      //       child: Container(
                                      //         width: MediaQuery.of(context).size.width*0.16,
                                      //         padding: const EdgeInsets.symmetric(
                                      //             horizontal: 8, vertical: 12),
                                      //         // margin: const EdgeInsets.symmetric(
                                      //         //     vertical: 12),
                                      //         //decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
                                      //         // decoration: const BoxDecoration(
                                      //         //     color: Colors.transparent,
                                      //         //     borderRadius: BorderRadius.all(
                                      //         //         Radius.circular(8.0)),
                                      //         //     border: Border(
                                      //         //         right: BorderSide(
                                      //         //             color: AppColor
                                      //         //                 .greyExtraLightColor,
                                      //         //             style:
                                      //         //                 BorderStyle.solid,
                                      //         //             width: 1),
                                      //         //         left: BorderSide(
                                      //         //             color: AppColor
                                      //         //                 .greyExtraLightColor,
                                      //         //             style:
                                      //         //                 BorderStyle.solid,
                                      //         //             width: 1),
                                      //         //         bottom: BorderSide(
                                      //         //             color: AppColor
                                      //         //                 .greyExtraLightColor,
                                      //         //             style:
                                      //         //                 BorderStyle.solid,
                                      //         //             width: 1),
                                      //         //         top: BorderSide(
                                      //         //             color: AppColor
                                      //         //                 .greyExtraLightColor,
                                      //         //             style:
                                      //         //                 BorderStyle.solid,
                                      //         //             width: 1))),
                                      //         child: Row(
                                      //           mainAxisSize: MainAxisSize.min,
                                      //           mainAxisAlignment:
                                      //               MainAxisAlignment.center,
                                      //           crossAxisAlignment:
                                      //               CrossAxisAlignment.center,
                                      //           children: [
                                      //             const Image(
                                      //               image: Svg(
                                      //                   'assets/images/image_svg.svg'),
                                      //               width: 24,
                                      //               height: 24,
                                      //             ),
                                      //             const SizedBox(width: 16),
                                      //             Flexible(
                                      //               child: Text(documentList[index],
                                      //                   overflow: TextOverflow.ellipsis,
                                      //                   maxLines: 6,
                                      //                   style: GoogleFonts.lato(
                                      //                       textStyle: const TextStyle(
                                      //                           color: AppColor
                                      //                               .blackColor,
                                      //                           fontSize:
                                      //                           15))),
                                      //             ),
                                      //             const SizedBox(width: 16),
                                      //             // Container(
                                      //             //   child: Column(
                                      //             //     mainAxisSize:
                                      //             //         MainAxisSize.min,
                                      //             //     mainAxisAlignment:
                                      //             //         MainAxisAlignment
                                      //             //             .center,
                                      //             //     crossAxisAlignment:
                                      //             //         CrossAxisAlignment
                                      //             //             .start,
                                      //             //     children: [
                                      //             //
                                      //             //
                                      //             //       // Padding(
                                      //             //       //   padding: const EdgeInsets.only(top: 4.0),
                                      //             //       //   child: Text('',
                                      //             //       //       style: GoogleFonts.lato(
                                      //             //       //           textStyle: TextStyle(
                                      //             //       //               color: AppColor.greyLightColor,
                                      //             //       //               fontSize: 14
                                      //             //       //           )
                                      //             //       //       )),
                                      //             //       // )
                                      //             //     ],
                                      //             //   ),
                                      //             // ),
                                      //             GestureDetector(
                                      //               onTap: () {
                                      //                 ///File Download Method is Here
                                      //                 //downloadTicketDocument(widget.raisedTicket);
                                      //                 downloadFile(widget.raisedTicket, index);
                                      //               },
                                      //               child: Image(
                                      //                 image: Svg(
                                      //                     'assets/images/download.svg'),
                                      //                 width: 24,
                                      //                 height: 24,
                                      //               ),
                                      //             ),
                                      //           ],
                                      //         ),
                                      //       ),
                                      //     );
                                      //   }).toList(),
                                      // ),
                                      const SizedBox(
                                        height: 20,
                                      ),
                                    ],
                                  ),
                            // const SizedBox(height: 10),
                            // Container(
                            //   height: 187,
                            //   decoration: BoxDecoration(
                            //     color: Colors.white,
                            //     border: Border.all(
                            //         width: 1, color: const Color(0XFFD9D9D9)),
                            //     borderRadius: const BorderRadius.all(
                            //       Radius.circular(10),
                            //     ),
                            //   ),
                            //   child: Column(
                            //     crossAxisAlignment: CrossAxisAlignment.center,
                            //     mainAxisAlignment: MainAxisAlignment.center,
                            //     children: [
                            //       Expanded(
                            //         child: Column(
                            //           crossAxisAlignment: CrossAxisAlignment.center,
                            //           mainAxisAlignment: MainAxisAlignment.center,
                            //           children: [
                            //             Row(
                            //               crossAxisAlignment:
                            //                   CrossAxisAlignment.center,
                            //               mainAxisAlignment: MainAxisAlignment.center,
                            //               children: [
                            //                 Text(
                            //                   'Choose a file or drag & drop it here',
                            //                   style: GoogleFonts.lato(
                            //                     textStyle: const TextStyle(
                            //                       fontSize: 17,
                            //                       fontWeight: FontWeight.w600,
                            //                       color: Colors.black,
                            //                     ),
                            //                   ),
                            //                 ),
                            //               ],
                            //             ),
                            //             Text(
                            //               'JPEG, PNG, PDF, and MP4 formats (Max 20 MB)',
                            //               style: GoogleFonts.lato(
                            //                 textStyle: const TextStyle(
                            //                   fontSize: 15,
                            //                   fontWeight: FontWeight.w400,
                            //                   color: Color(0XFF737373),
                            //                 ),
                            //               ),
                            //             ),
                            //           ],
                            //         ),
                            //       ),
                            //       OutlinedButton(
                            //         style: OutlinedButton.styleFrom(
                            //             side: const BorderSide(
                            //               width: 1.0,
                            //               color: Color(0XFFFF0026),
                            //               style: BorderStyle.solid,
                            //             ),
                            //             foregroundColor: Colors.white,
                            //             backgroundColor: const Color(0XFFFF0026),
                            //             textStyle: GoogleFonts.lato(
                            //               textStyle: const TextStyle(
                            //                 fontSize: 16,
                            //                 fontWeight: AppSize.fw600,
                            //                 color: Color(0XFF2D2D2D),
                            //               ),
                            //             ),
                            //             shape: const RoundedRectangleBorder(
                            //                 borderRadius: BorderRadius.all(
                            //                     Radius.circular(10)))),
                            //         onPressed: _pickFile,
                            //         child: const Text('Browse'),
                            //       ),
                            //       const SizedBox(
                            //         height: 10,
                            //       )
                            //     ],
                            //   ),
                            // ),

                            Text('Comment',
                                style:
                                    TextStyleWrapper.textStyle600(color: ColorWrapper.onLayerPrimary, fontSize: 15.px)),
                            const SizedBox(
                              height: 8,
                            ),
                            Container(
                              decoration:
                                  BoxDecoration(color: AppColor.greyColor, borderRadius: BorderRadius.circular(8)),
                              child: TextField(
                                controller: commentController,
                                decoration: InputDecoration(
                                  border: InputBorder.none,
                                  fillColor: AppColor.greyColor,
                                  contentPadding: const EdgeInsets.all(16),
                                  hintText: 'Enter Remark Here',
                                  hintStyle: GoogleFonts.lato(
                                    textStyle: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400,
                                      color: Color(0XFF737373),
                                    ),
                                  ),
                                ),
                                readOnly: true,
                                maxLines: 5,
                              ),
                            ),
                            const SizedBox(
                              height: 26,
                            ),
                            Row(
                              children: [
                                SizedBox(
                                  height: 37.px,
                                  width: 140.px,
                                  child: OutlinedButton(
                                    style: OutlinedButton.styleFrom(
                                        side: const BorderSide(
                                          width: 1.0,
                                          color: Color(0XFFFF0026),
                                          style: BorderStyle.solid,
                                        ),
                                        //padding: EdgeInsets.symmetric(horizontal: 46,vertical: 16),
                                        foregroundColor: const Color(0XFFFF0026),
                                        textStyle: TextStyleWrapper.textStyle500(
                                            color: ColorWrapper.primaryColor, fontSize: 16.px),
                                        shape: const RoundedRectangleBorder(
                                            borderRadius: BorderRadius.all(Radius.circular(8)))),
                                    onPressed: () {
                                      rejectTicket(widget.raisedTicket);
                                      // Navigator.of(context).push(
                                      //   MaterialPageRoute(builder: (context) => const NewScreen()));
                                    },
                                    child: const Text('Reject'),
                                  ),
                                ),
                                const SizedBox(
                                  width: 20,
                                ),
                                SizedBox(
                                  width: 140.px,
                                  height: 37.px,
                                  child: OutlinedButton(
                                    style: OutlinedButton.styleFrom(
                                        side: const BorderSide(
                                          width: 1.0,
                                          color: Color(0XFFFF0026),
                                          style: BorderStyle.solid,
                                        ),
                                        // padding: EdgeInsets.symmetric(horizontal: 46,vertical: 16),
                                        foregroundColor: Colors.white,
                                        backgroundColor: const Color(0XFFFF0026),
                                        textStyle: TextStyleWrapper.textStyle500(
                                            color: ColorWrapper.whiteColor, fontSize: 16.px),
                                        shape: const RoundedRectangleBorder(
                                            borderRadius: BorderRadius.all(Radius.circular(8)))),
                                    onPressed: () {
                                      // Navigator.of(context).push(
                                      //   MaterialPageRoute(builder: (context) => const NewScreen()));

                                      // DialogUtils.showCustomDialog(context,
                                      //     iconName: "green_tick",
                                      //     title: "Success!",
                                      //     subtitle:
                                      //         "You have successfully approved the ticket number XXXXXXX.This ticket has been moved to today’s ticket list.",
                                      //     buttonName: "Okay",
                                      //     showHome: false,
                                      //     onPressedHome: () {}, onPressed: () {
                                      //   Navigator.pop(context);
                                      // });
                                      approveTicket(widget.raisedTicket);
                                    },
                                    child: const Text('Approve'),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10.0),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          );
        });
  }

  ///File Download
// Define a function to download a file
  void downloadFile(Map<String, dynamic> ticketData, int index) async {
    try {
      Fluttertoast.showToast(msg: 'File Downloading...');
      // Create the request body
      Map<String, dynamic> requestBody = {
        'ticketNumber': ticketData['ticketNumber'],
        'createdBy': ticketData['createdBy'],
        'atmId': ticketData['atmId'],
        'index': index,
      };

      var res = await DownloadTicketDocument.apiCall(requestBody: requestBody);
      log("res ${res}");
      // if(res.statusCode == 200){
      //   print("file downloaded");
      // }

      // Make an API call to get the file bytes
      // Convert bytes to Blob

      DownloadFileModel downloadFileModel = downloadFileModelFromJson(res);
      setState(() {
        log("fileDownLoaded   ${downloadFileModel.fileName}");
        // dcoName = downloadFileModel.fileName;
        // dcoName = downloadFileModel.fileName;
      });

      Uint8List bytes = base64Decode(downloadFileModel.data);

      final blob = html.Blob([bytes]);

      // Create a URL from Blob
      final url = html.Url.createObjectUrlFromBlob(blob);

      // Create an anchor element to trigger the download
      final anchor = html.AnchorElement(href: url)
        ..setAttribute("download", downloadFileModel.fileName)
        ..dir
        ..baseUri
        ..click();

      // Revoke the URL to free up memory
      html.Url.revokeObjectUrl(url);
      Fluttertoast.showToast(msg: 'File Download Completed');
    } catch (e) {
      print('Error downloading file: $e');
    }
  }

  ///
  /*Future<void> downloadTicketDocument(ticketData) async {
    Map<String, dynamic> requestBody = {
      'ticketNumber': ticketData['ticketNumber'],
      'createdBy': ticketData['createdBy'],
      'atmId': ticketData['atmId']
    };
    final bytes =
        await DownloadTicketDocument.apiCall(requestBody: requestBody);
    try {
      final blob = html.Blob([bytes]);
      final url = html.Url.createObjectUrlFromBlob(blob);
      final anchor = html.AnchorElement(href: url)
        ..setAttribute("download", "image.jpg")
        ..click();
      html.Url.revokeObjectUrl(url);

      // // Get the response body as a Uint8List
      // Uint8List data = bytes.bodyBytes;
      //
      // // Create a Blob from the data
      // var blob = html.Blob([data]);
      //
      // // Create an anchor element
      // var url = html.Url.createObjectUrlFromBlob(blob);
      // var anchor = html.AnchorElement(href: url)
      //   ..setAttribute("download", "downloadedFile.jpg");
      //
      // // Programmatically click the anchor to start download
      // anchor.click();
      //
      // // Revoke the object URL to release memory resources
      // html.Url.revokeObjectUrl(url);
      // // html.AnchorElement anchorElement = html.AnchorElement(href: bytes);
      // // // Set the download attribute and trigger a click event to start the download
      // // anchorElement.download = "downloadedFile.jpg";
      // // anchorElement.click();
      // //
    } catch (e) {
      print('Error while downloading  $e');
      Fluttertoast.showToast(
          msg: 'Error while downloading file please try again ');
    }
  }*/

  void fetchRaisedTicketRejectectionReasons() async {
    final raisedTicketRejectectionReasonsTemp = await RaisedTicketRejectectionReason.apiCall();
    if (raisedTicketRejectectionReasonsTemp == null) {
      Fluttertoast.showToast(msg: 'Something went wrong');
      return;
    }

    List<dynamic> raisedTicketRejectectionReasonsJson = jsonDecode(raisedTicketRejectectionReasonsTemp);
    List<String> reasons =
        raisedTicketRejectectionReasonsJson.map((item) => item['rejectionReason'].toString()).toList();
    print('reasons $reasons');

    reasons.add('Other');
    rejectectionReasons = reasons;
  }

  String? extractString(String response) {
    RegExp regex = RegExp(r'OPS-\d+\/\d+');
    RegExpMatch? match = regex.firstMatch(response);
    if (match != null) {
      return match.group(0);
    } else {
      return 'No match found';
    }
  }

  approveTicket(ticketData) async {
    Map<String, dynamic> requestBody = {
      "atmId": "${ticketData['atmId']}",
      "status": "approved",
      "ticketNumber": "${ticketData['ticketNumber']}",
      // "refNo": null,//currently empty update once we got this value by API
      "userName": "${ticketData['createdBy']}",
      // "checkerName": await SharedPrefUtils.getString(UserDetails.userFirstName)?? "",
      "checkerRejectReason": null,
      "checkerComment": commentController.text
    };

    // Map<String, dynamic> requestBody = {
    //
    // };
    print('approveTicket requestBody $requestBody');
    final approveTicketResponseTemp = await ApproveTicket.apiCall(requestBody: requestBody);
    print('approveTicketResponseTemp------> $approveTicketResponseTemp');
    if (approveTicketResponseTemp == null) {
      DialogUtils.showFailureAlert(context,
          title: "Failed!", subtitle: "Failed to approved the ticket number ${ticketData['ticketNumber']}. ");
      return;
    } else if (approveTicketResponseTemp.contains('approved')) {
      responseApprovedRefNo = extractString(approveTicketResponseTemp) ?? '';
      print('Abhishek >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>${extractString(responseApprovedRefNo)}');
      print('Abhishek >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>$responseApprovedRefNo');
      final raisedTicketsTemp = await RaisedTicket.apiCall();
      if (raisedTicketsTemp == null) {
        Fluttertoast.showToast(msg: 'Something went wrong');
        return;
      }
      List raisedTickets = [];

      if (raisedTicketsTemp.isNotEmpty) {
        raisedTickets = jsonDecode(raisedTicketsTemp);
        // setState(() {
        // this.raisedTickets = raisedTickets;
        ref.watch(raisedTicketsController).raisedTickets = raisedTickets;
        ref.watch(raisedTicketsController).notifyListeners();

        raisedTickets.map((e) {
          e.call['refNo'];
          print('Testing >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>${e.call['refNo']}');
        });

        // });
      }
      DialogUtils.showSuccessAlert(
        context,
        title: "Success!",
        subtitle:
            "You have successfully approved the ticket number ${ticketData['ticketNumber']}. This ticket has been moved to today’s ticket list.\nReference Number $responseApprovedRefNo",
        onPressedPositiveButton: (ctx) {
          // pop the dialog
          Navigator.of(ctx).pop();

          // navigate to the dashboard screen
          context.router.navigate(const DashboardRoute());
        },
      );
    } else {
      DialogUtils.showFailureAlert(context,
          title: "Failed!", subtitle: "Failed to approved the ticket number ${ticketData['ticketNumber']}. ");
    }
  }

  void rejectTicket(ticketData) async {
    var result = await showDialog<String>(
        context: context,
        builder: (_) => RejectAlertDialog(
              ticketData: ticketData,
              reasons: rejectectionReasons,
              onPressedPositiveButton: (BuildContext ctx) {
                // pop the dialog
                Navigator.of(ctx).pop();

                // navigate to the dashboard screen
                context.router.navigate(const DashboardRoute());
              },
            ));

    if (result == "sachin") {
      final raisedTicketsTemp = await RaisedTicket.apiCall();
      if (raisedTicketsTemp == null) {
        Fluttertoast.showToast(msg: 'Something went wrong');
        return;
      }
      List raisedTickets = [];

      if (raisedTicketsTemp.isNotEmpty) {
        raisedTickets = jsonDecode(raisedTicketsTemp);
        if (mounted) {
          setState(() {
            // this.raisedTickets = raisedTickets;
            ref.watch(raisedTicketsController).raisedTickets = raisedTickets;
            ref.watch(raisedTicketsController).notifyListeners();
          });
        }
      }
    }
  }

  Widget contentData({required String data}) {
    return Container(
      //height: ,
      alignment: Alignment.centerLeft,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Text(data, style: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerPrimary, fontSize: 16.px)),
      decoration: BoxDecoration(color: const Color(0XFFF2F2F2), borderRadius: BorderRadius.circular(8)),
    );
  }
}

class ExpandableTextTile extends StatefulWidget {
  final String data;

  ExpandableTextTile({
    required this.data,
  });

  @override
  _ExpandableTextTileState createState() => _ExpandableTextTileState();
}

class _ExpandableTextTileState extends State<ExpandableTextTile> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          border: Border.all(width: 1, color: AppColor.blackColor.withOpacity(0.5)),
          borderRadius: BorderRadius.circular(8)),
      child: Theme(
        data: ThemeData().copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
            title:
                //_isExpanded ? Text("Show less",style: TextStyleWrapper.textStyle200(fontSize: 12,color: AppColor.blackColor),) :
                Text(_isExpanded ? "" : widget.data,
                    maxLines: _isExpanded ? null : 1, overflow: _isExpanded ? null : TextOverflow.ellipsis),
            collapsedShape: Border.all(color: Colors.transparent),
            children: [
              Padding(
                  padding: EdgeInsets.symmetric(horizontal: 6),
                  child: Text(
                    widget.data,
                    style: TextStyle(fontSize: 16),
                  ))
            ],
            onExpansionChanged: (expanded) {
              setState(() {
                _isExpanded = !_isExpanded;
              });
            },
            trailing: SizedBox.shrink()
            //!_isExpanded ? Text("Show \n more",style: TextStyleWrapper.textStyle200(fontSize: 12,color: AppColor.blackColor)) : SizedBox.shrink(),
            ),
      ),
    );
  }
}
