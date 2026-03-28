import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/Utils/sidebar_stack_container/sidebar_stack_container.dart';

import '../../../../../../Common_Widgets/dual_buttons.dart';
import '../../../../../../Data/Remote/Network/retrofit/api_calls.dart';
import '../../../../../../Utils/Constants/size.dart';
import '../../../../Controllers/side_bar_controller.dart';
import '../../../Sidebar/cm_sidebar_widget.dart';
import '../../Home/Widget/Charts_Card_Widgets/current_uptime_widget.dart';
import '../../Home/Widget/Charts_Card_Widgets/machines_widget.dart';
import '../../Home/Widget/Charts_Card_Widgets/ticket_raised_widget.dart';

class TicketHistoryScreen extends ConsumerStatefulWidget {
  const TicketHistoryScreen({super.key});

  @override
  ConsumerState<TicketHistoryScreen> createState() => _TicketHistoryScreenState();
}

class _TicketHistoryScreenState extends ConsumerState<TicketHistoryScreen> {
  bool isTicketDataFetched = false;

  TextEditingController commentController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // final breakDownTicket = jsonDecode(breakDownTicketResponse);

    return Scaffold(
      backgroundColor: const Color(0XFFF2F2F2),
      body: SidebarStackContainer(
        child: isTicketDataFetched
            ? const Center(child: SmallCircularLoader())
            : SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
                  child: Column(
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
                                      "Ticket Number: widget.ticketNo",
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
                                          "Logged by userName | Date: ",
                                          style: GoogleFonts.lato(
                                            textStyle: const TextStyle(
                                              fontSize: 13,
                                              fontWeight: AppSize.fw400,
                                              color: Color(0XFF2D2D2D),
                                            ),
                                          ),
                                        ),
                                        Text(
                                          "loginTime",
                                          style: GoogleFonts.lato(
                                            textStyle: const TextStyle(
                                              fontSize: 13,
                                              fontWeight: AppSize.fw400,
                                              color: Color(0XFFFF0026),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const Divider(),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Text(
                            "Below are the ticket details:",
                            style: GoogleFonts.lato(
                              textStyle: const TextStyle(
                                fontSize: 15,
                                fontWeight: AppSize.fw400,
                                color: Color(0XFF2D2D2D),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                // add all
                                Container(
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
                                    padding: const EdgeInsets.all(8.0),
                                    child: Column(
                                      children: [
                                        Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Ticket Details",
                                              style: GoogleFonts.lato(
                                                textStyle: const TextStyle(
                                                  fontSize: 17,
                                                  fontWeight: AppSize.fw600,
                                                  color: Color(0XFF2D2D2D),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(
                                          height: 10,
                                        ),
                                        Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          children: [
                                            Expanded(
                                              child: getCountcard(
                                                  'Problem',
                                                  'breakDownTicket['
                                                      '] ?? "NA"'),
                                            ),
                                            Expanded(
                                              child: getCountcard(
                                                  'Start Time',
                                                  'breakDownTicket['
                                                      '] ?? "NA"'),
                                            ),
                                            Expanded(
                                              child: getCountcard(
                                                  'Expected TAT',
                                                  'breakDownTicket['
                                                      '] ?? "NA"'),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  height: 20,
                                ),

                                Row(
                                  children: [
                                    Expanded(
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
                                            Radius.circular(10),
                                          ),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Column(
                                            children: [
                                              Row(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                children: [
                                                  Expanded(
                                                    child: Text(
                                                      "ATM Details",
                                                      style: GoogleFonts.lato(
                                                        textStyle: const TextStyle(
                                                          fontSize: 17,
                                                          fontWeight: AppSize.fw600,
                                                          color: Color(0XFF2D2D2D),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Row(
                                                    children: [
                                                      InkWell(
                                                        onTap: () {
                                                          /*Navigator.of(context).push(
                                                                    MaterialPageRoute(
                                                                        builder:
                                                                            (context) =>
                                                                                TicketHistoryScreen(
                                                                                  widget
                                                                                      .ticketNo,
                                                                                  widget
                                                                                      .atmId,
                                                                                )));*/
                                                        },
                                                        child: Padding(
                                                          padding: const EdgeInsets.all(5),
                                                          child: Text(
                                                            "History",
                                                            style: GoogleFonts.lato(
                                                              textStyle: const TextStyle(
                                                                fontSize: 16,
                                                                fontWeight: AppSize.fw600,
                                                                color: Color(0XFFFF0026),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                              const SizedBox(
                                                height: 5,
                                              ),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    "ATM ID: ",
                                                    style: GoogleFonts.lato(
                                                      textStyle: const TextStyle(
                                                        fontSize: 17,
                                                        fontWeight: AppSize.fw600,
                                                        color: Color(0XFF2D2D2D),
                                                      ),
                                                    ),
                                                  ),
                                                  Text(
                                                    "widget.atmId",
                                                    style: GoogleFonts.lato(
                                                      textStyle: const TextStyle(
                                                        fontSize: 17,
                                                        fontWeight: AppSize.fw400,
                                                        color: Color(0XFF2D2D2D),
                                                      ),
                                                    ),
                                                  ),
                                                  Expanded(child: Container())
                                                ],
                                              ),
                                              const SizedBox(
                                                height: 5,
                                              ),
                                              Row(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                children: [
                                                  Expanded(
                                                    child: getCountcard(
                                                        'Address',
                                                        'breakDownTicket['
                                                            '] ?? "NA"'),
                                                  ),
                                                ],
                                              ),
                                              const SizedBox(
                                                height: 5,
                                              ),
                                              Row(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                children: [
                                                  getCountcard(
                                                      'MTD Uptime',
                                                      'breakDownTicket['
                                                          '] ?? ""%'),
                                                  const SizedBox(
                                                    width: 10,
                                                  ),
                                                  Expanded(
                                                    child: getCountcard(
                                                        'CRA',
                                                        'breakDownTicket['
                                                            '] ?? "NA"'),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 20,
                                    ),
                                    Expanded(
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
                                            Radius.circular(10),
                                          ),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Column(
                                            children: [
                                              Row(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                children: [
                                                  Expanded(
                                                    child: Text(
                                                      "Vendor Details",
                                                      style: GoogleFonts.lato(
                                                        textStyle: const TextStyle(
                                                          fontSize: 17,
                                                          fontWeight: AppSize.fw600,
                                                          color: Color(0XFF2D2D2D),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Row(
                                                    children: [
                                                      Text(
                                                        "ATM ID: widget.atmId",
                                                        style: GoogleFonts.lato(
                                                          textStyle: const TextStyle(
                                                            fontSize: 17,
                                                            fontWeight: AppSize.fw600,
                                                            color: Color(0XFF2D2D2D),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                              const SizedBox(
                                                height: 5,
                                              ),
                                              Row(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                children: [
                                                  Expanded(
                                                    child: getCountcard(
                                                        'breakDownTicket['
                                                            '][0]['
                                                            '] ?? "NA"',
                                                        'breakDownTicket['
                                                            '][0]['
                                                            '] ?? "NA"'),
                                                  ),
                                                  // Expanded(
                                                  //   child: getCountcard('UPS',
                                                  //       'PowerGuard Technologies'),
                                                  // ),
                                                ],
                                              ),
                                              // const SizedBox(
                                              //   height: 5,
                                              // ),
                                              // Row(
                                              //   crossAxisAlignment:
                                              //       CrossAxisAlignment.start,
                                              //   mainAxisAlignment:
                                              //       MainAxisAlignment.start,
                                              //   children: [
                                              //     Expanded(
                                              //       child: getCountcard('Network',
                                              //           'TechConnect Solutions'),
                                              //     ),
                                              //   ],
                                              // ),
                                            ],
                                          ),
                                        ),
                                      ),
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
                                          color: Colors.black.withOpacity(0.1),
                                          blurRadius: 3.0,
                                          offset: const Offset(0.0, 1.0)),
                                    ],
                                    borderRadius: const BorderRadius.all(
                                      Radius.circular(10),
                                    ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Column(
                                      children: [
                                        Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          children: [
                                            Expanded(
                                              child: Text(
                                                "Channel Executives Remarks",
                                                style: GoogleFonts.lato(
                                                  textStyle: const TextStyle(
                                                    fontSize: 17,
                                                    fontWeight: AppSize.fw600,
                                                    color: Color(0XFF2D2D2D),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Row(
                                              children: [
                                                GestureDetector(
                                                  onTap: () {
                                                    /* Navigator.push(
                                                              context,
                                                              MaterialPageRoute(
                                                                  builder: (context) =>
                                                                      RemarkHistoryScreen(
                                                                        widget.ticketNo,
                                                                        widget.atmId,
                                                                      )));*/
                                                  },
                                                  child: Padding(
                                                    padding: const EdgeInsets.all(5),
                                                    child: Text(
                                                      "Remarks History",
                                                      style: GoogleFonts.lato(
                                                        textStyle: const TextStyle(
                                                          fontSize: 16,
                                                          fontWeight: AppSize.fw600,
                                                          color: Color(0XFFFF0026),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                        const SizedBox(
                                          height: 5,
                                        ),
                                        Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          children: [
                                            Expanded(
                                              child: getCountcard('Owner', 'NA'),
                                            ),
                                            Expanded(
                                              child: getCountcard('Customer Remark', 'NA'),
                                            ),
                                            Expanded(
                                              child: getCountcard('Internal Remark', 'NA'),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),

                                const SizedBox(
                                  height: 20,
                                ),

                                Row(
                                  children: [
                                    Expanded(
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
                                            Radius.circular(10),
                                          ),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Column(
                                            children: [
                                              Row(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                children: [
                                                  Expanded(
                                                    child: Text(
                                                      "ETA for Travel",
                                                      style: GoogleFonts.lato(
                                                        textStyle: const TextStyle(
                                                          fontSize: 17,
                                                          fontWeight: AppSize.fw600,
                                                          color: Color(0XFF2D2D2D),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              const SizedBox(
                                                height: 5,
                                              ),
                                              Row(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                children: [
                                                  Expanded(
                                                    child: getCountcard('Date', ''),
                                                  ),
                                                  Expanded(
                                                    child: getCountcard('MTD Uptime', ''),
                                                  ),
                                                  Expanded(
                                                    child: getCountcard('CRA', ''),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 20,
                                    ),
                                    Expanded(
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
                                            Radius.circular(10),
                                          ),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Column(
                                            children: [
                                              Row(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                children: [
                                                  Expanded(
                                                    child: Text(
                                                      "ETA for Above Resolution ",
                                                      style: GoogleFonts.lato(
                                                        textStyle: const TextStyle(
                                                          fontSize: 17,
                                                          fontWeight: AppSize.fw600,
                                                          color: Color(0XFF2D2D2D),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              const SizedBox(
                                                height: 5,
                                              ),
                                              Row(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                children: [
                                                  Expanded(
                                                    child: getCountcard('Date', ''),
                                                  ),
                                                  Expanded(
                                                    child: getCountcard('Resolved By', ''),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(
                                  height: 20,
                                ),

                                Text(
                                  "Add Comment",
                                  style: GoogleFonts.lato(
                                    textStyle: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: AppSize.fw600,
                                      color: Color(0XFF2D2D2D),
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  height: 10,
                                ),

                                Container(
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
                                  child: Row(
                                    children: [
                                      Expanded(
                                          child: TextField(
                                        controller: commentController,
                                        maxLines: 6,
                                      )),
                                    ],
                                  ),
                                ),

                                const SizedBox(
                                  height: 10,
                                ),
                                DualButtons(
                                  positiveButtonText: "Reset",
                                  negativeButtonText: "Submit For Remark",
                                  onPressedPositiveButton: () {
                                    commentController.text = "";
                                  },
                                  onPressedNegativeButton: () async {
                                    if (commentController.text.isNotEmpty) {
                                      String? data = await SubmitComment.submitComment(requestBody: {
                                        "ticketNo": '' /*widget.ticketNo*/,
                                        "atmId": '' /*widget.atmId*/,
                                        "comments": commentController.text
                                      });
                                      if (data != null) {
                                        var commentResponseModel = await jsonDecode(data);
                                        if (commentResponseModel != null &&
                                            commentResponseModel["statusCode"] == "Success") {
                                          _showDialog(context);
                                        }
                                      }
                                    }
                                  },
                                ),
                                const SizedBox(
                                  height: 20,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 20),
                          Container(
                            width: 300,
                            // height: 800,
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
                              padding: const EdgeInsets.only(top: 4, bottom: 4, left: 10, right: 10),
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        "Documents Attached",
                                        style: GoogleFonts.lato(
                                          textStyle: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: AppSize.fw600,
                                            color: Color(0XFF2D2D2D),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(
                                    height: 20,
                                  ),
                                  Text(
                                    "NA",
                                    style: GoogleFonts.lato(
                                      textStyle: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: AppSize.fw400,
                                        color: Color(0XFF2D2D2D),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
      ),
    );
  }

  Widget getTitleCard(String title, String subtitle) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.lato(
              textStyle: const TextStyle(
                fontSize: 13,
                fontWeight: AppSize.fw400,
                color: Color(0XFF4D4D4D),
              ),
            ),
          ),
          Text(
            subtitle,
            style: GoogleFonts.lato(
              textStyle: const TextStyle(
                fontSize: 16,
                fontWeight: AppSize.fw600,
                color: Color(0XFF2D2D2D),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget getHeaderText(String title) {
    return Text(
      title,
      style: GoogleFonts.lato(
        textStyle: const TextStyle(
          fontSize: 15,
          fontWeight: AppSize.fw600,
          color: Color(0XFF2D2D2D),
        ),
      ),
    );
  }

  Widget chartsWidgets() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        CurrentUpTimeWidget(
          percentage: 10,
          upTime: "",
          atmCount: 5,
        ),
        const SizedBox(
          width: 20,
        ),
        TicketRaisedsWidget(
          breakDown: 10,
          service: 24,
          updated: 45,
        ),
        const SizedBox(
          width: 20,
        ),
        MachinesWidget(upMachines: 0, downMachines: 0),
        const SizedBox(
          width: 20,
        ),
        Expanded(
          child: Container(),
        )
      ],
    );
  }

  Widget getCustomecard(String icon, String title) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 3.0, offset: const Offset(0.0, 1.0)),
        ],
        borderRadius: const BorderRadius.all(
          Radius.circular(10),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: 4, bottom: 4, left: 10, right: 10),
        child: Row(
          children: [
            Image(
              // width: 32,
              // height: 32,
              image: Svg('assets/images/$icon.svg'),
            ),
            const SizedBox(width: 5),
            Text(
              title,
              style: GoogleFonts.lato(
                textStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: AppSize.fw600,
                  color: Color(0XFF2D2D2D),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget getCountcard(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.lato(
            textStyle: const TextStyle(
              fontSize: 15,
              fontWeight: AppSize.fw400,
              color: Color(0XFF737373),
            ),
          ),
        ),
        Text(
          subtitle,
          style: GoogleFonts.lato(
            textStyle: const TextStyle(
              fontSize: 17,
              fontWeight: AppSize.fw600,
              color: Color(0XFF2D2D2D),
            ),
          ),
        ),
      ],
    );
  }

  Widget getCustomeListTile() {
    return Container(
      color: const Color(0XFF23A36D),
      child: Row(
        children: [
          const SizedBox(
            width: 5,
          ),
          Expanded(
            child: Container(
              color: const Color(0XFFF1FFF9),
              child: Row(
                children: [
                  getListTile('Ticket Number', 'TCKT-758'),
                  getListTile('Owner', 'FLM'),
                  getListTile('Vendor', 'HCMS'),
                  getListTile('Error', ''),
                  getListTile('ETA for Travel', 'Started @ 09:30 AM Duration : 2 hrs '),
                  Container(
                    decoration: const BoxDecoration(
                      color: Color(0XFFFFEBEE),
                      borderRadius: BorderRadius.all(
                        Radius.circular(10),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(4),
                      child: Column(
                        children: [
                          const Icon(
                            Icons.timelapse_rounded,
                            size: 16,
                          ),
                          Text(
                            '02 HRS',
                            style: GoogleFonts.lato(
                              textStyle: const TextStyle(
                                fontSize: 12,
                                fontWeight: AppSize.fw400,
                                color: Color(0XFF2D2D2D),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 5,
                  ),
                  Container(
                      decoration: const BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.all(
                          Radius.circular(40),
                        ),
                      ),
                      child: const Padding(
                        padding: EdgeInsets.all(4),
                        child: Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: Colors.red,
                          size: 22,
                        ),
                      ))
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget getListTile(String title, String subtitle) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              title,
              style: GoogleFonts.lato(
                textStyle: const TextStyle(
                  fontSize: 15,
                  fontWeight: AppSize.fw400,
                  color: Color(0XFF2D2D2D),
                ),
              ),
            ),
            Text(
              subtitle,
              style: GoogleFonts.lato(
                textStyle: const TextStyle(
                  fontSize: 17,
                  fontWeight: AppSize.fw600,
                  color: Color(0XFF2D2D2D),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return SizedBox(
          height: 170,
          child: AlertDialog(
            content: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Image(
                  image: Svg('assets/images/success_icon.svg'),
                  width: 54,
                  height: 54,
                ),
                const SizedBox(
                  height: 16,
                ),
                Text(
                  "Ticket ID - widget.ticketNo ?? "
                  "} has\nbeen successfully Submitted.",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.lato(
                    textStyle: const TextStyle(
                      fontSize: 17,
                      fontWeight: AppSize.fw600,
                      color: Color(0XFF2D2D2D),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 24,
                ),
                GestureDetector(
                  onTap: () {
                    /*navState!.pushNamedAndRemoveUntil(
                        CMDashboardScreen.route, (route) => false);*/
                  },
                  child: Container(
                    width: 150,
                    height: 46,
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      'Okay',
                      style: GoogleFonts.lato(
                        textStyle: const TextStyle(
                          fontSize: 17,
                          fontWeight: AppSize.fw600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
