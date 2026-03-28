import 'dart:convert';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/Utils/Constants/size.dart';
import 'package:ops360/Utils/sidebar_stack_container/sidebar_stack_container.dart';
import 'package:ops360/View/CM/View/Screens/Home/Widget/Charts_Card_Widgets/current_uptime_widget.dart';
import 'package:ops360/View/CM/View/Screens/Home/Widget/Charts_Card_Widgets/machines_widget.dart';
import 'package:ops360/View/CM/View/Screens/Home/Widget/Charts_Card_Widgets/ticket_raised_widget.dart';
import 'package:ops360/Data/Remote/Network/retrofit/api_calls.dart';
import 'package:ops360/Utils/Constants/colors.dart';
import 'package:ops360/View/CM/Controllers/side_bar_controller.dart';
import 'package:ops360/View/CM/model/remark_history_response.dart';
import 'package:ops360/View/CM/View/Sidebar/cm_sidebar_widget.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';

@RoutePage()
class RemarkHistoryScreen extends ConsumerStatefulWidget {
  const RemarkHistoryScreen({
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

  final String ticketNo;
  final String atmId;

  // params used for back navigation
  final String userId;
  final String ceName;
  final String lastUpdatedDate;
  final bool isFromTicketDetails;
  final String valueData;
  final int flagStatus;
  final bool enableFlagIcon;

  ConsumerState<RemarkHistoryScreen> createState() => _RemarkHistoryScreenState();
}

class _RemarkHistoryScreenState extends ConsumerState<RemarkHistoryScreen> {
  List remarkHistoryTicket = [];
  //List<List<Map<String, dynamic>>> sortedRemarkHistoryTicket = [];
  bool isRemarkHistoryTicket = false;
  List<RemarkHistoryResponse>? remarkHistoryResponse;
  ScrollController scrollController = ScrollController(initialScrollOffset: -1, keepScrollOffset: true);

  String time = "NA";
  @override
  void initState() {
    fetchRemarkHistoryData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0XFFF2F2F2),
      body: RawScrollbar(
        controller: scrollController,
        thumbVisibility: true,
        thumbColor: Colors.grey[800],
        child: SingleChildScrollView(
          controller: scrollController,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
                child: isRemarkHistoryTicket
                    ? Container(
                        height: MediaQuery.of(context).size.height * 0.9,
                        alignment: Alignment.center,
                        child: SmallCircularLoader())
                    : (remarkHistoryResponse != null && remarkHistoryResponse!.isEmpty)
                        ? Center(
                            child: Text('No data available'),
                          )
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
                                                  color: AppColor.redColor,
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
                                              "Remarks History",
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
                                                  "Total Remarks:",
                                                  style: GoogleFonts.lato(
                                                    textStyle: const TextStyle(
                                                      fontSize: 13,
                                                      fontWeight: AppSize.fw400,
                                                      color: Color(0XFF2D2D2D),
                                                    ),
                                                  ),
                                                ),
                                                Text(
                                                  "${remarkHistoryResponse?.fold(0, (prev, next) => prev + next.data.length)}",
                                                  style: GoogleFonts.lato(
                                                    textStyle: const TextStyle(
                                                      fontSize: 13,
                                                      fontWeight: AppSize.fw400,
                                                      color: AppColor.redColor,
                                                    ),
                                                  ),
                                                )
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
                              // Row(
                              //   crossAxisAlignment: CrossAxisAlignment.start,
                              //   mainAxisAlignment: MainAxisAlignment.start,
                              //   children: [
                              //     Text(
                              //       "Ticket Number: ${widget.ticketNo}",
                              //       style: GoogleFonts.lato(
                              //         textStyle: const TextStyle(
                              //           fontSize: 20,
                              //           fontWeight: AppSize.fw600,
                              //           color: Color(0XFF2D2D2D),
                              //         ),
                              //       ),
                              //     ),
                              //   ],
                              // ),
                              // const SizedBox(height: 20),
                              // sortedRemarkHistoryTicket.isEmpty
                              //     ? Center(
                              //         child: Text('No data available'),
                              //       )
                              //     :
                              ListView.builder(
                                  shrinkWrap: true,

                                  // physics:
                                  //     const NeverScrollableScrollPhysics(),
                                  itemCount: remarkHistoryResponse!.length,
                                  itemBuilder: (BuildContext context, int index) {
                                    return GestureDetector(
                                        onTap: () {
                                          // Navigator.push(
                                          //     context,
                                          //     MaterialPageRoute(
                                          //         builder: (context) =>
                                          //             TicketDetailsSiteVisitScreen(
                                          //                 widget.ticketNo)));
                                        },
                                        child: getCustomeListTile(index));
                                  }),
                              const SizedBox(height: 30),
                            ],
                          ),
              ),
            ],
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
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          title,
          style: GoogleFonts.lato(
            textStyle: TextStyle(
              fontSize: 14,
              letterSpacing: -0.4.px,
              fontWeight: AppSize.fw400,
              color: Color(0XFF737373),
            ),
          ),
        ),
        Container(
          constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.3),
          child: Text(
            subtitle,
            maxLines:
                // title == "Remark" ?
                200,
            //     : 1,
            //overflow: TextOverflow.ellipsis,
            style: GoogleFonts.lato(
              textStyle: TextStyle(
                fontSize: 16,
                letterSpacing: -0.4.px,
                fontWeight: AppSize.fw600,
                color: Color(0XFF2D2D2D),
              ),
            ),
          ),
        ),
      ],
    );
  }

  String date = "NA";
  Widget getCustomeListTile(int index) {
    //String dateTime = '${sortedRemarkHistoryTicket[index][0]['date']}';
    // Converting the date string into DateTime object

    // for (int i = 0;
    // i < sortedRemarkHistoryTicket[index].length;
    // i++){
    //
    //   String rawDate = sortedRemarkHistoryTicket[index][i]['date'];
    //   try {
    //     DateTime parsedDateTime = DateFormat("dd MMM 'yy, hh:mm a").parse(rawDate);
    //     time = DateFormat("hh:mm a").format(parsedDateTime);
    //     date = DateFormat("dd MMM ''yy").format(parsedDateTime);
    //     print("Time: $time");
    //   } catch (e) {
    //     print("Error parsing date: $e");
    //   }
    //   // DateTime parsedDateTime = DateTime.parse(sortedRemarkHistoryTicket[index][i]['date']);
    //   // time = DateFormat("hh:mm a").format(parsedDateTime);
    //   // print("Time$time");
    // }
    // Formatting the date part
    // String formattedDate = date;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "${remarkHistoryResponse?[index].date}",
          style: GoogleFonts.lato(
            textStyle: const TextStyle(
              fontSize: 15,
              fontWeight: AppSize.fw600,
              color: Color(0XFF4D4D4D),
            ),
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(
              height: 10,
            ),
            Container(
              width: 1252.px,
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
                padding: EdgeInsets.all(16.px),
                child: Column(
                  children: [
                    for (int i = 0; i < remarkHistoryResponse![index].data.length; i++)
                      Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                flex: 2,
                                child: Container(
                                  width: 156.px,
                                  //height: 46.px,
                                  child: getCountcard(
                                      'User ID', '${remarkHistoryResponse?[index].data[i].username ?? 'N/A'}'),
                                ),
                              ),
                              SizedBox(
                                width: 24.px,
                              ),
                              Expanded(
                                flex: 2,
                                child: Container(
                                  width: 156.px,
                                  //height: 46.px,
                                  child: getCountcard(
                                      'Time', remarkHistoryResponse?[index].data[i].date.split(',').last ?? 'N/A'),
                                ),
                              ),
                              // Expanded(
                              //   child: getCountcard('Owner', '${sortedRemarkHistoryTicket[index][i]['owner']}'),
                              // ),
                              SizedBox(
                                width: 24.px,
                              ),
                              Expanded(
                                flex: 2,
                                child: Container(
                                  width: 156.px,
                                  //height: 46.px,
                                  child:
                                      getCountcard('Owner', '${remarkHistoryResponse?[index].data[i].owner ?? "N/A"}'),
                                ),
                              ),
                              SizedBox(
                                width: 24.px,
                              ),
                              Expanded(
                                flex: 3,
                                child: Container(
                                  width: 156.px,
                                  // height: 46.px,
                                  child: getCountcard(
                                      'Sub Call Type', '${remarkHistoryResponse?[index].data[i].subcallType ?? "N/A"}'),
                                ),
                              ),
                              SizedBox(
                                width: 24.px,
                              ),
                              Expanded(
                                flex: 5,
                                child:
                                    getCountcard('Remark', '${remarkHistoryResponse?[index].data[i].comment ?? 'N/A'}'),
                              ),
                              SizedBox(
                                width: 24.px,
                              ),
                              // Container(
                              //   width: 150,
                              //   height: 46.px,
                              //   child: getCountcard('SubCallType',
                              //       '${sortedRemarkHistoryTicket[index][i]['subcallType']}'),
                              // ),
                              // SizedBox(width: 24.px,),
                              (remarkHistoryResponse?[index].data[i].etaTime == null ||
                                      remarkHistoryResponse?[index].data[i].etaTime == "")
                                  ? Container(
                                      width: 150.px,
                                      // width: 160.px,height: 46.px,
                                      child: getCountcard(
                                          'Resolution By', "${remarkHistoryResponse?[index].data[i].etaTime ?? 'N/A'}"),
                                    )
                                  : Container(
                                      width: 150.px,
                                      // width: 160.px,height: 46.px,
                                      child: getCountcard(
                                          'Resolution By', "${remarkHistoryResponse?[index].data[i].etaTime ?? 'N/A'}"),
                                    ),
                              // Expanded(
                              //   flex : 1,
                              //   child: getCountcard('Owner',
                              //       '${sortedRemarkHistoryTicket[index][i]['owner']}'),
                              // ),
                              // Expanded(
                              //   flex : 1,
                              //   child: getCountcard('SubCallType',
                              //       '${sortedRemarkHistoryTicket[index][i]['subcallType']}'),
                              // ),
                              // Expanded(
                              //   flex : 1,
                              //   child: getCountcard('Resolution By',
                              //       '${sortedRemarkHistoryTicket[index][i]['date']}'),
                              // ),
                            ],
                          ),
                          if ((remarkHistoryResponse![index].data.length > 1) &&
                              i >= 0 &&
                              i < remarkHistoryResponse![index].data.length - 1)
                            Divider(
                              thickness: 1.0,
                            ),
                          //   SizedBox(
                          //   height: 50,
                          // ),
                        ],
                      ),
                    // SizedBox(
                    //   height: 20,
                    // ),
                    // Row(
                    //   crossAxisAlignment: CrossAxisAlignment.start,
                    //   mainAxisAlignment: MainAxisAlignment.start,
                    //   children: [
                    //     Expanded(
                    //       child: getCountcard('User ID', 'CMS_API'),
                    //     ),
                    //     Expanded(
                    //       child: getCountcard('Time', '02:30 PM'),
                    //     ),
                    //     Expanded(
                    //       child: getCountcard('Owner', 'FLM'),
                    //     ),
                    //     Expanded(
                    //       child:
                    //           getCountcard('Remark', 'Ramesh revised ETA to 4 PM'),
                    //     ),
                    //   ],
                    // ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 20,
            ),
          ],
        ),
      ],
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

  fetchRemarkHistoryData() async {
    try {
      setState(() {
        isRemarkHistoryTicket = true;
      });

      Map<String, String> requestBody = {"atmid": widget.atmId ?? '', "ticketno": widget.ticketNo ?? ''};
      print('fetchRemarkHistoryData requestBody ------> $requestBody');
      final remarkHistoryTicketDataResponse = await RemarkHistoryTicketData.apiCall(requestBody: requestBody);
      print('remarkHistoryTicketDataResponse----> $remarkHistoryTicketDataResponse');
      if (remarkHistoryTicketDataResponse == null) {
        Fluttertoast.showToast(msg: 'Something went wrong');
        return;
      }

      remarkHistoryResponse = List<RemarkHistoryResponse>.from(
          json.decode(remarkHistoryTicketDataResponse).map((x) => RemarkHistoryResponse.fromJson(x)));

      print('remarkHistoryTicketDataResponse----> $remarkHistoryResponse');
      setState(() {
        isRemarkHistoryTicket = false;
      });
    } catch (e) {
      setState(() {
        isRemarkHistoryTicket = false;
      });
      if (kDebugMode) {
        print(e.toString());
      }
    }
  }
}
