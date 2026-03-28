import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/Data/Remote/Network/retrofit/api_calls.dart';
import 'package:ops360/Utils/Constants/constants.dart';
import 'package:ops360/Utils/Constants/size.dart';
import 'package:ops360/Utils/navigation_service.dart';
import 'package:ops360/View/CM/riverpod_controllers.dart';

import '../../../../../Utils/Constants/colors.dart';
import '../../../Controllers/side_bar_controller.dart';
import '../../../tickets/approvals/ui/pages/ticket_approval_page.dart';
import '../../Sidebar/cm_sidebar_widget.dart';

class ViewRaisedTicketsScreen extends ConsumerStatefulWidget {
  static const String route = '/cm_view_raised_tickets';

  ViewRaisedTicketsScreen({super.key});

  @override
  _ViewRaisedTicketsScreenState createState() =>
      _ViewRaisedTicketsScreenState();
}

class _ViewRaisedTicketsScreenState
    extends ConsumerState<ViewRaisedTicketsScreen> {
  List raisedTickets = [];
  @override
  void initState() {
    getRaisedTicketData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    raisedTickets = ref.watch(raisedTicketsController).raisedTickets;
    // String dashBoardDetailsMain = raisedTickets;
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
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(
                                  left: 20, right: 20, top: 20),
                              child: SingleChildScrollView(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    // Row(
                                    //   children: [
                                    //     Expanded(
                                    //       child: Row(
                                    //         crossAxisAlignment: CrossAxisAlignment.start,
                                    //         mainAxisAlignment: MainAxisAlignment.start,
                                    //         children: [
                                    //           const SizedBox(
                                    //             width: 20,
                                    //           ),
                                    //           GestureDetector(
                                    //             onTap: () {
                                    //               Navigator.of(context).pop();
                                    //             },
                                    //             child: Container(
                                    //                 decoration: BoxDecoration(
                                    //                   color: Colors.white,
                                    //                   boxShadow: [
                                    //                     BoxShadow(
                                    //                         color: Colors.black.withOpacity(0.1),
                                    //                         blurRadius: 3.0,
                                    //                         offset: const Offset(0.0, 1.0)),
                                    //                   ],
                                    //                   borderRadius: const BorderRadius.all(
                                    //                     Radius.circular(100),
                                    //                   ),
                                    //                 ),
                                    //                 child: const Padding(
                                    //                   padding: EdgeInsets.all(8.0),
                                    //                   child: Icon(
                                    //                     Icons.arrow_back_ios_new_rounded,
                                    //                     color: Colors.red,
                                    //                     size: 13,
                                    //                   ),
                                    //                 )),
                                    //           ),
                                    //           const SizedBox(
                                    //             width: 10,
                                    //           ),
                                    //         ],
                                    //       ),
                                    //     ),
                                    //   ],
                                    // ),
                                    // const SizedBox(
                                    //   height: 20,
                                    // ),
                                    const SizedBox(
                                      height: 18,
                                    ),
                                    Text(
                                      'Raised Tickets',
                                      textAlign: TextAlign.center,
                                      style: GoogleFonts.lato(
                                        textStyle: const TextStyle(
                                          fontSize: 20,
                                          fontWeight: AppSize.fw600,
                                          color: AppColor.blackColor,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 2,
                                    ),
                                    Text(
                                      '',
                                      textAlign: TextAlign.center,
                                      style: GoogleFonts.lato(
                                        textStyle: const TextStyle(
                                          fontSize: 15,
                                          fontWeight: AppSize.fw400,
                                          color: Color(0XFF737373),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    getListOfRaisedTickets(),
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

  getListOfRaisedTickets() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 3.0,
              offset: const Offset(0.0, 1.0)),
        ],
        borderRadius: const BorderRadius.all(
          Radius.circular(2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            color: const Color(0XFFD9D9D9),
            child: Padding(
              padding:
                  const EdgeInsets.only(left: 20, right: 10, top: 5, bottom: 5),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Expanded(flex: 2, child: getHeaderText("Ticket Number")),
                  Expanded(flex: 2, child: getHeaderText("ATMId")),
                  Expanded(flex: 3, child: getHeaderText("Comment")),
                  Expanded(flex: 2, child: getHeaderText("Created By")),
                  Expanded(flex: 2, child: getHeaderText("Reason")),
                  Expanded(flex: 2, child: getHeaderText("Status")),
                ],
              ),
            ),
          ),
          raisedTickets.isEmpty
              ? Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Center(child: SmallCircularLoader()),
                )
              : ListView.builder(
                  shrinkWrap: true,
                  itemCount: raisedTickets.length,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (BuildContext context, int index) {
                    return Container(
                      color: AppColor.whiteColor,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                                left: 20, right: 10, top: 10, bottom: 10),
                            child: InkWell(
                              onTap: () {
                                if ((raisedTickets[index]['status'] ?? "")
                                    .toString()
                                    .contains('OPEN'))
                                  navState?.pushNamed(TicketApprovalPage.route,
                                      arguments: raisedTickets[index]);
                                else
                                  Fluttertoast.showToast(
                                      msg:
                                          'Ticket is ${raisedTickets[index]['status'] ?? ""}');
                                // Navigator.of(context).push(MaterialPageRoute(
                                //     builder: (context) =>  CeDetailsScreen(name: cmsynopsisList[index]['nameOfChannelExecutive']??"")));
                              },
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Expanded(
                                      flex: 2,
                                      child: getSubHeaderText(
                                          "${raisedTickets[index]['ticketNumber'] ?? ""} ${(raisedTickets[index]['refNo'] == null || raisedTickets[index]['refNo'] == "") ? "" : "/"} ${raisedTickets[index]['refNo'] ?? ""}  ")),
                                  Expanded(
                                      flex: 2,
                                      child: getSubHeaderText(
                                          raisedTickets[index]['atmId'] ?? "")),
                                  Expanded(
                                      flex: 3,
                                      child: getSubHeaderText(
                                          raisedTickets[index]['comment'] ??
                                              "")),
                                  Expanded(
                                      flex: 2,
                                      child: getSubHeaderText(
                                          "${raisedTickets[index]['createdBy'] ?? ""}")),
                                  Expanded(
                                      flex: 2,
                                      child: getSubHeaderText(
                                          "${raisedTickets[index]['reason'] ?? ""}")),
                                  Expanded(
                                      flex: 2,
                                      child: getSubHeaderText(
                                          "${raisedTickets[index]['status'] ?? ""}")),
                                ],
                              ),
                            ),
                          ),
                          Container(
                            height: 0.5,
                            color: const Color(0XFFB3B3B3),
                          )
                        ],
                      ),
                    );
                  },
                )
        ],
      ),
    );
  }

  Widget getHeaderText(String title) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Expanded(
          child: Text(
            '$title',
            textAlign: TextAlign.start,
            style: GoogleFonts.lato(
              textStyle: const TextStyle(
                fontSize: 15,
                fontWeight: AppSize.fw600,
                color: AppColor.blackColor,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget getSubHeaderColor(Widget icon) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [icon],
        ),
      ],
    );
  }

  Widget getSubHeaderText(String title, {Color color = AppColor.blackColor}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Expanded(
          child: Text(
            '$title',
            textAlign: TextAlign.start,
            style: GoogleFonts.lato(
              textStyle: TextStyle(
                fontSize: 15,
                fontWeight: AppSize.fw400,
                color: color,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> getRaisedTicketData() async {
    final raisedTicketsTemp = await RaisedTicket.apiCall();
    if (raisedTicketsTemp == null) {
      Fluttertoast.showToast(msg: 'Something went wrong');
      return;
    }
    //   final raisedTicketsTemp = '''
    //   [
    //     {
    //         "atmId": "12345",
    //         "comment": "test comments",
    //         "createdBy": "Namit",
    //         "diagnosis": "your_diagnosis_value",
    //         "document": "your_document_value",
    //         "documentName": "your_document_name_value",
    //         "reason": "technical issue",
    //         "status": "Pending",
    //         "ticketNumber": "ID1234"
    //     },
    //     {
    //         "atmId": "12345",
    //         "comment": "test comments",
    //         "createdBy": "Namit",
    //         "diagnosis": "your_diagnosis_value",
    //         "document": "your_document_value",
    //         "documentName": "your_document_name_value",
    //         "reason": "technical issue",
    //         "status": "Pending",
    //         "ticketNumber": "ID1234"
    //     },
    //     {
    //         "atmId": "12345",
    //         "comment": "test comments",
    //         "createdBy": "Namit",
    //         "diagnosis": "your_diagnosis_value",
    //         "document": "your_document_value",
    //         "documentName": "your_document_name_value",
    //         "reason": "technical issue",
    //         "status": "Pending",
    //         "ticketNumber": "ID1234"
    //     },
    //     {
    //         "atmId": "12345",
    //         "comment": "test comments",
    //         "createdBy": "Namit",
    //         "diagnosis": "your_diagnosis_value",
    //         "document": "your_document_value",
    //         "documentName": "your_document_name_value",
    //         "reason": "technical issue",
    //         "status": "Pending",
    //         "ticketNumber": "ID1234"
    //     }
    //   ]
    // ''';

    List raisedTickets = [];

    if (raisedTicketsTemp.isNotEmpty) {
      raisedTickets = jsonDecode(raisedTicketsTemp);
      // setState(() {
      // this.raisedTickets = raisedTickets;
      ref.watch(raisedTicketsController).raisedTickets = raisedTickets;
      ref.watch(raisedTicketsController).notifyListeners();

      // });
    }

    print(raisedTickets);
  }
}
