import 'dart:convert';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';
import 'package:ops360/Utils/sidebar_stack_container/sidebar_stack_container.dart';

import '../../../../../../Common_Widgets/loaders.dart';
import '../../../../../../Data/Remote/Network/retrofit/api_calls.dart';
import '../../../../../../Utils/Constants/colors.dart';
import '../../../../../../Utils/Constants/size.dart';
import '../../../../Controllers/side_bar_controller.dart';
import '../../../Sidebar/cm_sidebar_widget.dart';

@RoutePage()
class TicketHistoryScreen extends ConsumerStatefulWidget {
  TicketHistoryScreen({
    super.key,
    @queryParam this.ticketNo = '',
    @queryParam this.atmId = '',
    @queryParam this.userId = '',
    @queryParam this.ceName = '',
    @queryParam this.lastUpdatedDate = '',
    @queryParam this.isFromTicketDetails = false,
    @queryParam this.valueData = '',
    @queryParam this.flagStatus = 0,
    @queryParam this.enableFlagIcon = false,
  });

  String ticketNo;
  String atmId;

  // params used for back navigation
  final String userId;
  final String ceName;
  final String lastUpdatedDate;
  final bool isFromTicketDetails;
  final String valueData;
  final int flagStatus;
  final bool enableFlagIcon;

  @override
  ConsumerState<TicketHistoryScreen> createState() => _TicketHistoryScreenState();
}

class _TicketHistoryScreenState extends ConsumerState<TicketHistoryScreen> {
  bool isTicketHistoryfetched = false;
  List ticketATMHistory = [];
  @override
  void initState() {
    fetchTicketHistoryData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0XFFF2F2F2),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
          child: !isTicketHistoryfetched
              ? const Center(child: SmallCircularLoader())
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  context.router.navigate(TicketDetailsBreakdownRoute(
                                      isFromTicketDetails: widget.isFromTicketDetails,
                                      ticketNo: widget.ticketNo,
                                      atmId: widget.atmId,
                                      valueData: widget.valueData,
                                      flagStatus: widget.flagStatus,
                                      userId: widget.userId,
                                      lastUpdatedDate: widget.lastUpdatedDate,
                                      ceName: widget.ceName,
                                      enableFlagIcon: widget.enableFlagIcon));
                                  // context.router.back();
                                  // Navigator.of(context).pop();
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
                                  Text(
                                    "Ticket History",
                                    style: GoogleFonts.lato(
                                      textStyle: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: AppSize.fw600,
                                        color: Color(0XFF2D2D2D),
                                      ),
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      Text(
                                        "Total : ${ticketATMHistory.length}",
                                        style: GoogleFonts.lato(
                                          textStyle: const TextStyle(
                                            fontSize: 13,
                                            fontWeight: AppSize.fw400,
                                            color: Color(0XFF2D2D2D),
                                          ),
                                        ),
                                      ),
                                      // Text(
                                      //   "${remarkHistoryTicket.length}",
                                      //   style: GoogleFonts.lato(
                                      //     textStyle: const TextStyle(
                                      //       fontSize: 13,
                                      //       fontWeight: AppSize.fw400,
                                      //       color: Color(0XFFFF0026),
                                      //     ),
                                      //   ),
                                      // ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          "Ticket Number: ${widget.ticketNo}",
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 20,
                              fontWeight: AppSize.fw600,
                              color: Color(0XFF2D2D2D),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    ticketATMHistory.isEmpty
                        ? const Center(child: Text('Ticket History NA'))
                        : getListOfRaisedTickets(),
                    // ListView.builder(
                    //     shrinkWrap: true,
                    //     physics: const NeverScrollableScrollPhysics(),
                    //     itemCount: ticketATMHistory.length,
                    //     itemBuilder: (BuildContext context, int index) {
                    //       return GestureDetector(
                    //           onTap: () {
                    //             // Navigator.push(
                    //             //     context,
                    //             //     MaterialPageRoute(
                    //             //         builder: (context) =>
                    //             //             TicketDetailsSiteVisitScreen(
                    //             //                 widget.ticketNo)));
                    //           },
                    //           child:
                    //     }),
                    const SizedBox(height: 30),
                  ],
                ),
        ),
      ),
    );
  }

  // getCustomeListTile() {
  //   return Column(
  //     children: [
  //       Row(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         mainAxisAlignment: MainAxisAlignment.start,
  //         children: [
  //           Expanded(
  //             child: getCountcard('User ID', '${ticketATMHistory[index]['username']}'),
  //           ),
  //           Expanded(
  //             child: getCountcard('Time', '${ticketATMHistory[index]['date'].split(' ')[1]}'),
  //           ),
  //           // Expanded(
  //           //   child: getCountcard('Owner', 'HW:SLM:CMS'),
  //           // ),
  //           Expanded(
  //             child: getCountcard('Remark',
  //                 '${ticketATMHistory[index]['comment']}'),
  //           ),
  //         ],
  //       ),
  //       if(index>0)
  //         SizedBox(
  //           height: 10,
  //         ),
  //     ],
  //   );
  // }

  getListOfRaisedTickets() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 3.0, offset: const Offset(0.0, 1.0)),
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
              padding: const EdgeInsets.only(left: 20, right: 10, top: 5, bottom: 5),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Expanded(flex: 2, child: getHeaderText("Owner")),
                  Expanded(flex: 3, child: getHeaderText("Issue")),
                  Expanded(flex: 2, child: getHeaderText("Calldate")),
                  Expanded(flex: 2, child: getHeaderText("DownTime")),
                ],
              ),
            ),
          ),
          ticketATMHistory.isEmpty
              ? Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Center(child: SmallCircularLoader()),
                )
              : ListView.builder(
                  shrinkWrap: true,
                  itemCount: ticketATMHistory.length,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (BuildContext context, int index) {
                    return Container(
                      color: AppColor.whiteColor,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 20, right: 10, top: 10, bottom: 10),
                            child: Container(
                              // onTap: () {
                              //   if((raisedTickets[index]['status']??"").toString().contains('OPEN'))
                              //     navState?.pushNamed(TicketApprovalPage.route,
                              //         arguments: raisedTickets[index]);
                              //   else
                              //     Fluttertoast.showToast(msg: 'Ticket is ${raisedTickets[index]['status']??""}');
                              //   // Navigator.of(context).push(MaterialPageRoute(
                              //   //     builder: (context) =>  CeDetailsScreen(name: cmsynopsisList[index]['nameOfChannelExecutive']??"")));
                              // },
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Expanded(flex: 2, child: getSubHeaderText(ticketATMHistory[index]['owner'] ?? "")),
                                  Expanded(
                                      flex: 3, child: getSubHeaderText("${ticketATMHistory[index]['issue'] ?? ""}")),
                                  Expanded(
                                      flex: 2, child: getSubHeaderText("${ticketATMHistory[index]['calldate'] ?? ""}")),
                                  Expanded(
                                      flex: 2, child: getSubHeaderText("${ticketATMHistory[index]['downTime'] ?? ""}")),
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

  fetchTicketHistoryData() async {
    Map<String, dynamic> requestBody = {"atmid": widget.atmId, "nticket": 5};
    print('ticketHistoryDataResponse requestBody ------> $requestBody');
    final ticketHistoryDataResponse = await TicketHistoryData.apiCall(requestBody: requestBody);
    if (ticketHistoryDataResponse == null) {
      Fluttertoast.showToast(msg: 'Something went wrong');
      isTicketHistoryfetched = true;
      return;
    }
    setState(() {
      ticketATMHistory = jsonDecode('$ticketHistoryDataResponse');
      isTicketHistoryfetched = true;
    });
  }
}
