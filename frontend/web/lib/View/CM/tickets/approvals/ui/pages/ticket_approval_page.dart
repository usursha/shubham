import 'dart:convert';
import 'dart:io';
import 'dart:html' as html;
import 'dart:typed_data';
import 'package:dio/dio.dart';
import 'package:file_saver/file_saver.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ops360/Common_Widgets/dual_buttons.dart';
import 'package:ops360/Common_Widgets/outlined_dropdown.dart';
import 'package:ops360/Common_Widgets/outlined_text_field.dart';
import 'package:ops360/Data/Local/shared_preference.dart';
import 'package:ops360/Utils/Constants/colors.dart';
import 'package:ops360/Utils/Constants/constants.dart';
import 'package:ops360/Utils/Constants/size.dart';
import 'package:ops360/Utils/dialog_utils.dart';
import 'package:ops360/Utils/navigation_service.dart';
import 'package:ops360/View/CM/tickets/approvals/ui/comps/document_list.dart';
import 'package:path_provider/path_provider.dart';

import '../../../../../../Data/Remote/Network/retrofit/api_calls.dart';
import '../../../../Controllers/side_bar_controller.dart';
import '../../../../View/Sidebar/cm_sidebar_widget.dart';
import '../../../../riverpod_controllers.dart';

class TicketApprovalPage extends ConsumerStatefulWidget {
  static const String route = '/ticketApprovalPage';

  TicketApprovalPage({
    super.key,
  });

  @override
  _TicketApprovalPageState createState() => _TicketApprovalPageState();
}

class _TicketApprovalPageState extends ConsumerState<TicketApprovalPage> {
  bool isFetchTicketData = false;
  TextEditingController commentController = TextEditingController(text: '');
  List<String> rejectectionReasons = ['Other'];

  @override
  void initState() {
    fetchRaisedTicketRejectectionReasons();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // Retrieve arguments from the ModalRoute
    // fetchTicketData(context);
    final args = ModalRoute.of(context)?.settings.arguments;
    // if();
    print('args $args');
    final ticketData = args != null
        ? args as dynamic
        : {
            "srNo": 0,
            "atmId": "NA",
            "comment": "NA",
            "createdBy": "NA",
            "diagnosis": "NA",
            "document": "NA",
            "documentName": "NA",
            "reason": "NA",
            "status": "NA",
            "ticketNumber": "NA"
          };
    commentController.text = ticketData['comment'];

    print('ticketData $ticketData');
    // ticketData = ticketDataTemp;
    return Scaffold(
      backgroundColor: const Color(0XFFF2F2F2),
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                Column(
                  children: [
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          // SizedBox(
                          //   width: ref.watch(sideBarController).isExpanded
                          //       ? 230
                          //       : 72,
                          // ),
                          Container(
                            margin: const EdgeInsets.fromLTRB(8, 8, 8, 8),
                            padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
                            constraints: BoxConstraints(
                              maxWidth: MediaQuery.of(context).size.width * 0.6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              boxShadow: [
                                BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 3.0,
                                    offset: const Offset(0.0, 1.0)),
                              ],
                              borderRadius: const BorderRadius.all(
                                Radius.circular(10),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(10),
                              child: SingleChildScrollView(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        GestureDetector(
                                          onTap: () {
                                            Navigator.of(context).pop();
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
                                                  color: AppColor.redColor,
                                                ),
                                              )),
                                        ),

                                        const SizedBox(
                                          width: 10,
                                        ),

                                        // Column(
                                        //   mainAxisSize: MainAxisSize.min,
                                        //   crossAxisAlignment: CrossAxisAlignment.start,
                                        //   mainAxisAlignment: MainAxisAlignment.start,
                                        //   children: [
                                        //     Row(
                                        //       mainAxisAlignment: MainAxisAlignment.start,
                                        //       crossAxisAlignment: CrossAxisAlignment.center,
                                        //       children: [
                                        //         Expanded(
                                        //           child: Text(
                                        //             "Ticket Number: 44561234",
                                        //             style: GoogleFonts.lato(
                                        //               textStyle: const TextStyle(
                                        //                 fontSize: 20,
                                        //                 fontWeight: AppSize.fw600,
                                        //                 color: Color(0XFF2D2D2D),
                                        //               ),
                                        //             ),
                                        //           ),
                                        //         ),
                                        //       ],
                                        //     ),
                                        //
                                        //     Row(
                                        //       mainAxisAlignment: MainAxisAlignment.start,
                                        //       crossAxisAlignment: CrossAxisAlignment.center,
                                        //       children: [
                                        //         Expanded(
                                        //           child: Text(
                                        //             "Created by Anand Kumar | Date: 02 February 2024, 11:15 PM",
                                        //             style: GoogleFonts.lato(
                                        //               textStyle: const TextStyle(
                                        //                 fontSize: 15,
                                        //                 fontWeight: AppSize.fw400,
                                        //                 color: Color(0XFF2D2D2D),
                                        //               ),
                                        //             ),
                                        //           ),
                                        //         ),
                                        //       ],
                                        //     ),
                                        //   ],
                                        // ),
                                      ],
                                    ),

                                    const SizedBox(
                                      height: 20,
                                    ),

                                    Text(
                                      "Below are the ticket details for approval.",
                                      style: GoogleFonts.lato(
                                        textStyle: const TextStyle(
                                          fontSize: 16,
                                          fontStyle: FontStyle.italic,
                                          fontWeight: AppSize.fw400,
                                          color: Color(0XFF2D2D2D),
                                        ),
                                      ),
                                    ),

                                    Row(
                                      children: [
                                        Expanded(child: contentData(data: ticketData['atmId'])
                                            // OutlinedDropdown(
                                            //     items: [
                                            //       ticketData['atmId'],
                                            //       'ATM-002',
                                            //       'ATM-003',
                                            //       'ATM-004',
                                            //       'ATM-005',
                                            //       'ATM-006',
                                            //       'ATM-007'
                                            //     ],
                                            //     onChanged: (val) {
                                            //       debugPrint('val = $val');
                                            //     },
                                            //     selectedValue: ticketData['atmId'],
                                            //     enabled: false,
                                            //     label: 'ATM ID'
                                            // ),
                                            ),
                                        const SizedBox(width: 10),
                                        Expanded(
                                            child: OutlinedDropdown(
                                                items: [
                                              ticketData['createdBy'],
                                              'Mr. Avinash Singh',
                                              'Mr. Rupesh Patel',
                                              'Mr. Rajesh Shah',
                                            ],
                                                onChanged: (val) {
                                                  debugPrint('val = $val');
                                                },
                                                selectedValue: ticketData['createdBy'],
                                                enabled: false,
                                                label: 'Requested By')),
                                      ],
                                    ),

                                    const SizedBox(height: 20),

                                    OutlinedDropdown(
                                        items: [
                                          ticketData['reason'],
                                          'Anti Skimming',
                                          'ABC',
                                          'DEF',
                                        ],
                                        onChanged: (val) {
                                          debugPrint('val = $val');
                                        },
                                        selectedValue: ticketData['reason'],
                                        enabled: false,
                                        label: 'Reason'),

                                    const SizedBox(height: 20.0),
                                    Container(
                                      padding: const EdgeInsets.only(left: 12, right: 12),
                                      decoration: const BoxDecoration(
                                          color: Colors.transparent,
                                          borderRadius: BorderRadius.all(Radius.circular(8.0)),
                                          border: Border(
                                              right: BorderSide(
                                                  color: AppColor.greyExtraLightColor,
                                                  style: BorderStyle.solid,
                                                  width: 1),
                                              left: BorderSide(
                                                  color: AppColor.greyExtraLightColor,
                                                  style: BorderStyle.solid,
                                                  width: 1),
                                              bottom: BorderSide(
                                                  color: AppColor.greyExtraLightColor,
                                                  style: BorderStyle.solid,
                                                  width: 1),
                                              top: BorderSide(
                                                  color: AppColor.greyExtraLightColor,
                                                  style: BorderStyle.solid,
                                                  width: 1))),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          const Image(
                                            image: Svg('assets/images/doc_pdf.svg'),
                                            width: 24,
                                            height: 24,
                                          ),
                                          const SizedBox(width: 8),
                                          const SizedBox(width: 8),
                                          Container(
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text('document',
                                                    style: GoogleFonts.lato(
                                                        textStyle:
                                                            TextStyle(color: AppColor.blackColor, fontSize: 15))),

                                                // Padding(
                                                //   padding: const EdgeInsets.only(top: 4.0),
                                                //   child: Text('',
                                                //       style: GoogleFonts.lato(
                                                //           textStyle: TextStyle(
                                                //               color: AppColor.greyLightColor,
                                                //               fontSize: 14
                                                //           )
                                                //       )),
                                                // )
                                              ],
                                            ),
                                          ),
                                          GestureDetector(
                                            onTap: () {
                                              downloadTicketDocument(ticketData);
                                            },
                                            child: Padding(
                                              padding: const EdgeInsets.all(8.0),
                                              child: const Image(
                                                image: Svg('assets/images/download.svg'),
                                                width: 24,
                                                height: 24,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    // DocumentList(ticketData: ticketData['document']),

                                    const SizedBox(height: 20),

                                    OutlinedTextField(
                                      controller: commentController,
                                      label: 'Comments',
                                      maxlines: 4,
                                      enabled: false,
                                    ),

                                    const SizedBox(height: 32),

                                    DualButtons(
                                      positiveButtonText: 'Approve',
                                      negativeButtonText: 'Reject',
                                      onPressedPositiveButton: () async {
                                        print("onPressedPositiveButton");
                                        approveTicket(ticketData);
                                      },
                                      onPressedNegativeButton: () {
                                        print("onPressedNegativeButton");
                                        rejectTicket(ticketData);
                                        // DialogUtils
                                        // DialogUtils.showFailureAlert(context, title: "Failed!", subtitle: "Failed to rejected the ticket number XXXXXXX. ");

                                        // DialogUtils.showRejectAlert(context, reason: ["reason1reason1reason1reason1reason1reason1reason1reason1", "reason2", "Other"]);
                                      },
                                    ),

                                    const SizedBox(height: 10.0),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                // CMSideBarWidget(),
              ],
            ),
          ),
        ],
      ),
    );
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
    } else if (approveTicketResponseTemp.contains('approved Successfully')) {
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

        // });
      }
      DialogUtils.showSuccessAlert(context,
          title: "Success!",
          subtitle:
              "You have successfully approved the ticket number ${ticketData['ticketNumber']}. This ticket has been moved to today’s ticket list.");
    } else {
      DialogUtils.showFailureAlert(context,
          title: "Failed!", subtitle: "Failed to approved the ticket number ${ticketData['ticketNumber']}. ");
    }
  }

  void rejectTicket(ticketData) {
    showDialog(
        context: context,
        builder: (_) => RejectAlertDialog(
              ticketData: ticketData,
              reasons: rejectectionReasons,
              //Todo: add/configure auto route here
              // onPressedPositiveButton: (dialogCtx) {},
            ));
  }

  Future<void> downloadTicketDocument(ticketData) async {
    Map<String, dynamic> requestBody = {
      'ticketNumber': ticketData['ticketNumber'],
      'createdBy': ticketData['createdBy'],
      'atmId': ticketData['atmId']
    };
    final bytes = await DownloadTicketDocument.apiCall(requestBody: requestBody);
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
      Fluttertoast.showToast(msg: 'Error while downloading file please try again ');
    }
  }

  void fetchRaisedTicketRejectectionReasons() async {
    final raisedTicketRejectectionReasonsTemp = await RaisedTicketRejectectionReason.apiCall();
    if (raisedTicketRejectectionReasonsTemp == null) {
      Fluttertoast.showToast(msg: 'Something went wrong');
      return;
    }

    List<dynamic> raisedTicketRejectectionReasonsJson = jsonDecode(raisedTicketRejectectionReasonsTemp);
    List<String> reasons =
        raisedTicketRejectectionReasonsJson.map((item) => item['RejectionReason'].toString()).toList();
    print('reasons $reasons');

    reasons.add('Other');
    rejectectionReasons = reasons;
  }

  Widget contentData({required String data}) {
    return Container(
      height: 10,
      alignment: Alignment.centerLeft,
      padding: EdgeInsets.all(6),
      child: Text(
        data,
        style: GoogleFonts.lato(
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: AppSize.fw500,
            color: Color(0XFF2D2D2D),
          ),
        ),
      ),
      decoration: BoxDecoration(color: const Color(0XFFF2F2F2), borderRadius: BorderRadius.circular(8)),
    );
  }
}
