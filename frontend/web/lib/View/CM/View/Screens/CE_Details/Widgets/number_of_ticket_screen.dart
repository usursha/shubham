import 'package:flutter/material.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ops360/Utils/Constants/size.dart';
import 'package:ops360/View/CM/View/Screens/CE_Details/ce_details_screen.dart';
import 'package:ops360/View/CM/View/Screens/Home/Widget/Charts_Card_Widgets/current_uptime_widget.dart';
import 'package:ops360/View/CM/View/Screens/Home/Widget/Charts_Card_Widgets/machines_widget.dart';
import 'package:ops360/View/CM/View/Screens/Home/Widget/Charts_Card_Widgets/ticket_raised_widget.dart';

class NumberOfTicketScreen extends StatefulWidget {
  final BankData data;
  const NumberOfTicketScreen(this.data, {super.key});

  @override
  State<NumberOfTicketScreen> createState() => _NumberOfTicketScreenState();
}

class _NumberOfTicketScreenState extends State<NumberOfTicketScreen> {
  List breakDownTickets = [];
  List breakDownTicketsMain = [];
  List ticketCategories = [];
  bool isTicketsLoaded = false;
  TextEditingController ticketSearchController =
      TextEditingController(text: '');

  var eventGrpBGColor = Color(0XFFFF0026);
  var eventGrpTxtColor = Colors.white;
  int selectedEventGrp = 0; //for total
  String ticketCategory = "all";
  @override
  void initState() {
    super.initState();
  }

  List<String> atmId = ['TCKT-758', 'TCKT-759', 'TCKT-760'];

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
                              "ATM ID : INATM52166",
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
                                  "Number of CEs: ",
                                  style: GoogleFonts.lato(
                                    textStyle: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: AppSize.fw400,
                                      color: Color(0XFF2D2D2D),
                                    ),
                                  ),
                                ),
                                Text(
                                  "20",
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
              const SizedBox(height: 20),
              Row(
                children: [
                  Text(
                    "Comprehensive Breakdown of Ticket Categories",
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
              const SizedBox(height: 20),
              IntrinsicHeight(
                child: Row(
                  children: [
                    for (int i = 0;
                        ticketCategories.isNotEmpty &&
                            i < ticketCategories.length;
                        i++)
                      Row(children: [
                        InkWell(
                            onTap: () {
                              setState(() {
                                selectedEventGrp = i;
                                eventGroupFilterTickets(
                                    ticketCategories[i]["category"].toString());
                              });
                            },
                            child: getCountcard(
                                '${i == 0 ? "Total Ticket" : ticketCategories[i]["category"].substring(0, 1).toUpperCase() + ticketCategories[i]["category"].substring(1)}',
                                '${ticketCategories[i]["count"]}',
                                (selectedEventGrp == i),
                                col: eventGrpBGColor,
                                textCOl: eventGrpTxtColor)),
                        const SizedBox(
                          width: 8,
                        ),
                      ]),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  // getCustomecard('sort', 'Sort by'),
                  // const SizedBox(width: 10),
                  // getCustomecard('filter', 'Filter'),
                  const SizedBox(width: 10),
                  getCustomecard('Search',
                      'Search by ATM ID, Ticket No, Owner and Sub Call Type '),
                ],
              ),
              const SizedBox(height: 20),
              Container(
                color: Colors.white,
                child: breakDownTickets.isEmpty
                    ? Text('No data available')
                    : ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: breakDownTickets.length,
                        itemBuilder: (BuildContext context, int index) {
                          return Column(
                            children: [
                              GestureDetector(
                                  onTap: () {
                                    // Navigator.push(
                                    //     context,
                                    //     MaterialPageRoute(
                                    //         builder: (context) =>
                                    //             TicketDetailsBreakdownScreen(
                                    //                 true,
                                    //                 _ticketNo[index],
                                    //                 atmId[index],"",)));
                                  },
                                  child: getCustomeListTile(
                                      breakDownTickets.elementAt(index))),
                              Container(
                                height: 1.5,
                                color: Colors.grey[100],
                              )
                            ],
                          );
                        }),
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
      width: title.contains('Search by') ? 400 : 50,
      height: title.contains('Search by') ? 30 : 30,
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
            if (title.contains('Search by'))
              Expanded(
                child: TextField(
                  controller: ticketSearchController,
                  onChanged: (value) {
                    searchTickets(value);
                  },
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.symmetric(vertical: 10),
                    hintText: title, // Your hint text
                  ),
                ),
              ),
            // Text(
            //   title,
            //   style: GoogleFonts.lato(
            //     textStyle: const TextStyle(
            //       fontSize: 16,
            //       fontWeight: AppSize.fw600,
            //       color: Color(0XFF2D2D2D),
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }

  Widget getCountcard(String title, String subtitle, bool isSelected,
      {Color col = Colors.white, Color textCOl = const Color(0XFF2D2D2D)}) {
    if (!isSelected) {
      col = Colors.white;
      textCOl = Colors.black;
    }
    return Container(
        // width: 116,
        decoration: BoxDecoration(
          color: col,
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
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                title,
                style: GoogleFonts.lato(
                  textStyle: TextStyle(
                    fontSize: 20,
                    fontWeight: AppSize.fw600,
                    color: textCOl,
                  ),
                ),
              ),
              Text(
                subtitle,
                style: GoogleFonts.lato(
                  textStyle: TextStyle(
                    fontSize: 18,
                    fontWeight: AppSize.fw400,
                    color: textCOl,
                  ),
                ),
              ),
            ],
          ),
        ));
  }

  Widget getCustomeListTile(ticketData) {
    return Container(
      color: ticketData['isTravelling']! == 0
          ? const Color(0XFF23A36D)
          : const Color(0XFF23A36D),
      child: Row(
        children: [
          SizedBox(
            width: 5,
          ),
          Expanded(
            child: Container(
              color: Color(0XFFF1FFF9),
              child: Row(
                children: [
                  getListTile('Ticket Number', '${ticketData['ticketNumber']}'),
                  getListTile('Owner', '${ticketData['owner']}'),
                  getListTile('Vendor', '${ticketData['vendor']}'),
                  getListTile('Error', '${ticketData['error']}'),
                  getListTile('ETA for Travel',
                      'Started @ ${ticketData['travelTime'] ?? '-'} Duration : ${ticketData['travelEta'] ?? '-'} hrs '),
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
                  SizedBox(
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

  searchTickets(String searchText) {
    if (searchText.isEmpty) {
      breakDownTickets = breakDownTicketsMain;
    }

    setState(() {
      breakDownTickets = breakDownTicketsMain.where((ticketData) {
        String ticketNumber =
            ticketData['ticketNumber'].toString().toLowerCase();
        String owner = ticketData['owner'].toString().toLowerCase();
        String vendor = ticketData['vendor'].toString().toLowerCase();
        String atmId = ticketData['atmId'].toString().toLowerCase();

        return ticketNumber.contains(searchText.toLowerCase()) ||
            owner.contains(searchText.toLowerCase()) ||
            vendor.contains(searchText.toLowerCase()) ||
            atmId.contains(searchText.toLowerCase());
      }).toList();

      print('breakDownTickets');
    });
  }

  // Define a function to filter tickets by eventGroup
  eventGroupFilterTickets(String eventGroupName) {
    print("222222222222222222222222");
    if (eventGroupName.isEmpty) {
      breakDownTickets = [];
    } else if (eventGroupName == 'total') {
      breakDownTickets = breakDownTicketsMain;
    } else {
      setState(() {
        breakDownTickets = breakDownTicketsMain.where((ticketData) {
          String eventGroup = ticketData['eventGroup'].toString().toLowerCase();
          eventGroupName = eventGroupName.replaceAll(' ', '');
          return eventGroup.contains(eventGroupName.toLowerCase());
        }).toList();
        print('eventGroupFilterTickets');
      });
    }
  }

  // fetchTicketData() async{
  //   Map<String, String> requestBody = {
  //     "atmid": widget.data.atmId,
  //     "ticketno": widget.data.tick
  //   };
  //   final breakDownTicketResponse = await BreakDownTicketData.apiCall(requestBody: requestBody);
  //   if(breakDownTicketResponse == null){
  //     Fluttertoast.showToast(msg: 'Something went wrong');
  //     return;
  //   }
  //
  //
  //
  //   print('breakDownTicketResponse----> $breakDownTicketResponse');
  //   String userName =  await SharedPrefUtils.getString(UserDetails.userFirstName) ?? "test";
  //   String loginTime = await SharedPrefUtils.getString(UserDetails.userLoginTime) ?? DateTime.now().toString();
  //   setState(() {
  //     breakDownTicket = jsonDecode(breakDownTicketResponse);
  //     this.userName = userName;
  //     this.loginTime = loginTime;
  //     isTicketDataFetched = true;
  //   });
  // }
}
