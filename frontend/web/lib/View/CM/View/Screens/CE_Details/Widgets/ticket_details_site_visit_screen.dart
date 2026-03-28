import 'package:flutter/material.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ops360/Utils/Constants/size.dart';
import 'package:ops360/View/CM/View/Screens/Home/Widget/Charts_Card_Widgets/current_uptime_widget.dart';
import 'package:ops360/View/CM/View/Screens/Home/Widget/Charts_Card_Widgets/machines_widget.dart';
import 'package:ops360/View/CM/View/Screens/Home/Widget/Charts_Card_Widgets/ticket_raised_widget.dart';

class TicketDetailsSiteVisitScreen extends StatefulWidget {
  TicketDetailsSiteVisitScreen(this.ticketNo, {super.key});
  String ticketNo;
  @override
  State<TicketDetailsSiteVisitScreen> createState() =>
      _TicketDetailsSiteVisitScreenState();
}

class _TicketDetailsSiteVisitScreenState
    extends State<TicketDetailsSiteVisitScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0XFFF2F2F2),
      body: SingleChildScrollView(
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
                              "Ticket Number: ${widget.ticketNo}",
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
                                  "Logged by ABC | Date: ",
                                  style: GoogleFonts.lato(
                                    textStyle: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: AppSize.fw400,
                                      color: Color(0XFF2D2D2D),
                                    ),
                                  ),
                                ),
                                Text(
                                  "12-03-2024,  11:15 PM ",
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
                                    Text(
                                      "ATM ID: INATM56789",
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
                                      child: getCountcard('Address',
                                          '45, Krishna Nagar, Sector 22, Noida, Uttar Pradesh, India'),
                                    ),
                                    Expanded(
                                      child: getCountcard('MTD Uptime', '98%'),
                                    ),
                                    Expanded(
                                      child: getCountcard('Last Visited',
                                          '15 Feb ‘24, 2:03 PM'),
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
                          child: Column(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  color: Color(0XFFB3B3B3),
                                  boxShadow: [
                                    BoxShadow(
                                        color: Colors.black.withOpacity(0.1),
                                        blurRadius: 3.0,
                                        offset: const Offset(0.0, 1.0)),
                                  ],
                                  borderRadius: const BorderRadius.only(
                                    topLeft: Radius.circular(10),
                                    topRight: Radius.circular(10),
                                  ),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          "Category",
                                          style: GoogleFonts.lato(
                                            textStyle: const TextStyle(
                                              fontSize: 15,
                                              fontWeight: AppSize.fw400,
                                              color: Color(0XFF2D2D2D),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        child: Text(
                                          "Last Month",
                                          style: GoogleFonts.lato(
                                            textStyle: const TextStyle(
                                              fontSize: 15,
                                              fontWeight: AppSize.fw400,
                                              color: Color(0XFF2D2D2D),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        child: Text(
                                          "Current Month",
                                          style: GoogleFonts.lato(
                                            textStyle: const TextStyle(
                                              fontSize: 15,
                                              fontWeight: AppSize.fw400,
                                              color: Color(0XFF2D2D2D),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  children: [
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        getHeaderText('Uptime'),
                                        getHeaderText('90%'),
                                        getHeaderText('85%'),
                                      ],
                                    ),
                                    Divider(),
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        getHeaderText('Transaction Category'),
                                        getHeaderText('DIP'),
                                        getHeaderText('DIP'),
                                      ],
                                    ),
                                    Divider(),
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        getHeaderText('Count of FLM'),
                                        getHeaderText('14'),
                                        getHeaderText('5%'),
                                      ],
                                    ),
                                    Divider(),
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        getHeaderText('Comms'),
                                        getHeaderText('7'),
                                        getHeaderText('4'),
                                      ],
                                    ),
                                    Divider(),
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        getHeaderText('Dispenser'),
                                        getHeaderText('6'),
                                        getHeaderText('3'),
                                      ],
                                    ),
                                    Divider(),
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        getHeaderText('Card Reader'),
                                        getHeaderText('1'),
                                        getHeaderText('0'),
                                      ],
                                    ),
                                    Divider(),
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        getHeaderText('Cost Incurred'),
                                        getHeaderText('8000'),
                                        getHeaderText('0'),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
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
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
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
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            child: getCountcard(
                                                'Date', '03 Match ‘24'),
                                          ),
                                          Expanded(
                                            child: getCountcard(
                                                'Start Time', '10:00 PM'),
                                          ),
                                          Expanded(
                                            child: getCountcard(
                                                'Travel Duration', '02:00 hrs'),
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
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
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
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            child: getCountcard(
                                                'Date', '03 Mar ‘24'),
                                          ),
                                          Expanded(
                                            child: getCountcard(
                                                'Resolved By', '02:00 PM'),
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
                      ],
                    ),
                  ),
                  const SizedBox(width: 20),
                  Container(
                    width: 300,
                    height: 650,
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
                      padding: const EdgeInsets.only(
                          top: 4, bottom: 4, left: 10, right: 10),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Text(
                                "Survey Title#1",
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
    return Expanded(
      child: Text(
        title,
        style: GoogleFonts.lato(
          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: AppSize.fw400,
            color: Color(0XFF2D2D2D),
          ),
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
                  getListTile(
                      'ETA for Travel', 'Started @ 09:30 AM Duration : 2 hrs '),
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
}
