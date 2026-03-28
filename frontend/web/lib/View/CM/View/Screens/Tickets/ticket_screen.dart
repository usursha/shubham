import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/Common_Widgets/no_data_found_widget.dart';
import 'package:ops360/Common_Widgets/responsive_sizer_wrapper.dart';
import 'package:ops360/View/CM/View/Screens/Tickets/flagged_ticket_list_widget.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';
import 'package:ops360/app/feature/ticket_details_tab/presentation/widgets/tab_tile_widget.dart';
import 'package:ops360/Data/Local/shared_preference.dart';
import 'package:ops360/Utils/Constants/size.dart';
import 'package:ops360/View/CM/View/Screens/CE_Details/Widgets/ticket_details_breakdown_screen.dart';
import 'package:ops360/View/CM/View/Screens/Home/Widget/Charts_Card_Widgets/current_uptime_widget.dart';
import 'package:ops360/View/CM/View/Screens/Home/Widget/Charts_Card_Widgets/machines_widget.dart';
import 'package:ops360/View/CM/View/Screens/Home/Widget/Charts_Card_Widgets/ticket_raised_widget.dart';
import 'package:ops360/commons/extensions/string_extensions.dart';
import 'package:ops360/models/parent_tab_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../Data/Remote/Network/retrofit/api_calls.dart';
import '../../../../../Utils/Constants/colors.dart';
import '../../../../../Utils/utils.dart';
import '../../../../../app/feature/ticket_details_tab/presentation/pages/ticket_details_tab.dart';
import '../../../../../models/get_all_ticket_count_model.dart';
import '../../../../../models/get_all_ticket_model.dart';
import '../atm_details/miltiselect_dropdown.dart';

@RoutePage(name: 'AllTicketsRoute')
class TicketScreen extends StatefulWidget {
  static const String route = "ticket/screen";
  @override
  State<TicketScreen> createState() => _TicketScreenState();
}

class _TicketScreenState extends State<TicketScreen> {
  int allTicketCount = 0, openTicketCount = 0, updatedTicketCount = 0, timedOutCount = 0, closedCount = 0;
  // List breakDownTickets = [],
  //     breakDownTicketsMain = [],
  //     filteredTickets = [],
  //     ticketCategories = [];
  // List flaggedTickets =[];
  // List otherTickets = [];
  // List allTicketList = [],
  //     openTicketList = [],
  //     updatedTicketsList = [],
  //     timeOutTicketList = [];
  bool isTicketsLoaded = false;
  bool isFilteredTicketsLoaded = true;
  //bool isTicketApiLoader = true;
  TextEditingController ticketSearchController = TextEditingController(text: '');
  late GetAllTicketModel getAllTicketModel;
  var eventGrpBGColor = Color(0XFFFF0026);
  var eventGrpTxtColor = Colors.white;
  int selectedEventGrp = 0; //for total
  String ticketCategory = "all";
  List<String> ceList = [];
  String? valueData;

  ///New Vars
  // List<FlagticketDatum> allFlagTicketList = [];
  // List<OtherticketDatum> allOtherTicketList = [];
  // List<FlagticketDatum> openFlagTicketList = [];
  // List<OtherticketDatum> openOtherTicketList = [];
  // List<FlagticketDatum> timeOutFlagTicketList = [];
  // List<OtherticketDatum> timeOutOtherTicketList = [];
  // List<FlagticketDatum> updatedFlagTicketList = [];
  // List<OtherticketDatum> updatedOtherTicketList = [];
  // List<FlagticketDatum> filterFlagTicketList = [];
  // List<OtherticketDatum> filterOtherTicketList = [];
  //
  // List<FlagticketDatum> searchFlagTicketList = [];
  // List<OtherticketDatum> searchOtherTicketList = [];

  List<GetAllTicketModelDatum> getAllTicketModelData = [];
  List<DatumDatum> getAllChildData = [];
  List<FlagedTicket> flagedTickets = [];
  List<FlagedTicket> filterFlagedTickets = [];

  List<FlagedTicket> otherTickets = [];
  List<FlagedTicket> filterOtherTickets = [];
  var selectedIndex;
  var selectedChildIndex;

  List<ParentTabModel> parentTabList = [];
  List<ParentTabModel> childTableList = [];

  String selectedParentTab = "all";
  String selectedChildTab = 'total';

  List<Color> ticketCategoryBgColors = [
    Colors.red,
    Colors.white,
    Colors.white,
    Colors.white,
    Colors.white,
  ];
  List<Color> ticketCategoryTextColors = [
    Colors.white,
    Colors.black,
    Colors.black,
    Colors.black,
    Colors.black,
  ];

  ScrollController scrollController = ScrollController(initialScrollOffset: -1, keepScrollOffset: true);
  //int selectedIndex = 0;
  List ticketCountList = [0, 0, 0, 0, 0, 0, 0];
  bool isSortButtonActivated = false;
  bool isFilteredButtonActivated = false;
  bool isFlagStatusLoaded = false;
  bool isGridView = false;

  ///Sorting functionality
  List sortByTitleList = ["Newest", "Oldest"];
  List sortByKeyList = ['date', 'date'];
  int isSortedItemSelected = -1;
  List breakDownListCopy = [];
  List<String> _selectedItems = [];
  final List<String> _items = ["sachin", "kumar", "upadhyay"];

  getCeList() async {
    log("ceList11${ceList.length}");
    final prefs = await SharedPreferences.getInstance();
    ceList = prefs.getStringList('ceList') ?? [];
    print("ceList Data ${ceList.length}");
    //ceList = await SharedPrefUtils.getStringList('ceList') ?? [];
    setState(() {});
  }

  Timer? _timer;
  bool _isTimerRunning = false;

  void _startTimer() {
    // Start the interval
    _isTimerRunning = true;
    _timer = Timer.periodic(const Duration(minutes: 2), (timer) {
      // This function will be called every  2 second
      fetchTickets("");
    });
    /* setState(() {*/
    setState(() {});
    /*});*/
  }

  void _stopTimer() {
    _timer?.cancel();
    setState(() {
      _isTimerRunning = false;
    });
  }

  void clearLists() {
    // allOtherTicketList.clear();
    // allFlagTicketList.clear();
    // openOtherTicketList.clear();
    // openFlagTicketList.clear();
    // timeOutFlagTicketList.clear();
    // timeOutOtherTicketList.clear();
    // updatedFlagTicketList.clear();
    // updatedOtherTicketList.clear();
    // filterFlagTicketList.clear();
    // filterOtherTicketList.clear();
  }

  // Widget sortByFilters1(){
  //   return ClipPath(
  //     clipper: TopBorderClipper(100),
  //     child: Container(
  //       padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 20),
  //       //height: 70,
  //       decoration: const BoxDecoration(
  //         color: AppColor.whiteColor,
  //         border: Border(top: BorderSide(strokeAlign: BorderSide.strokeAlignInside,color: AppColor.redColor,width: 0.8),
  //             bottom: BorderSide(strokeAlign: BorderSide.strokeAlignInside,color: AppColor.redColor,width: 0.8)
  //         ),
  //       ),
  //       child: Row(
  //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //         children: [
  //           GestureDetector(
  //               onTap: (){
  //                 onFilterTap('ticketNumber');
  //               },
  //               child: sortByTile("Ticket Number")),
  //           GestureDetector(
  //               onTap: (){
  //                 onFilterTap('owner');
  //               },
  //               child: sortByTile("Owner")),
  //           GestureDetector(
  //               onTap: (){
  //                 onFilterTap('vendor');
  //               },
  //               child: sortByTile("Vendor")),
  //           GestureDetector(
  //               onTap: (){
  //                 onFilterTap('error');
  //               },
  //               child: sortByTile("Error")),
  //           GestureDetector(
  //               onTap: (){
  //                 onFilterTap('etaTimeout');
  //               },
  //               child: sortByTile("Eta Timeout")),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  Widget sortByFilters() {
    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          //height: 70,
          width: 250.px,
          decoration: const BoxDecoration(
            color: AppColor.whiteColor,
            border: Border(
                top: BorderSide(strokeAlign: BorderSide.strokeAlignInside, color: AppColor.redColor, width: 0.8),
                bottom: BorderSide(strokeAlign: BorderSide.strokeAlignInside, color: AppColor.redColor, width: 0.8)),
          ),
          child: Row(
              //mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List<Widget>.generate(
                  2,
                  (index) => Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10,
                        ),
                        child: sortByTile(sortByTitleList[index], sortByKeyList[index], index),
                      ))),
        ),
        Positioned(
          top: 0,
          left: 0,
          child: Align(
            alignment: Alignment.topLeft,
            child: Container(height: 6, width: 100, color: Colors.white),
          ),
        ),
      ],
    );
  }

  Widget filtersWidget() {
    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          //height: 70,
          decoration: const BoxDecoration(
            color: AppColor.whiteColor,
            border: Border(
                top: BorderSide(strokeAlign: BorderSide.strokeAlignInside, color: AppColor.redColor, width: 0.8),
                bottom: BorderSide(strokeAlign: BorderSide.strokeAlignInside, color: AppColor.redColor, width: 0.8)),
          ),
          child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List<Widget>.generate(5, (index) => buildDropdownWithCheckboxes(_items, _selectedItems))),
        ),
        Positioned(
          top: 0,
          left: 100,
          child: Align(
            alignment: Alignment.topLeft,
            child: Container(height: 6, width: 100, color: Colors.white),
          ),
        ),
      ],
    );
  }

  DateTime customFormatDate(String dateStr) {
    String result = "";
    if (dateStr.contains('Today | ')) {
      result = dateStr.replaceAll('Today | ', '');
    } else if (dateStr.contains('Yesterday | ')) {
      result = dateStr.replaceAll('Yesterday | ', '');
    } else {
      result = dateStr;
    }

    print("customFormatDate $result");
    DateFormat inputFormat = DateFormat("d MMM ''yy");
    try {
      DateTime dateTime = inputFormat.parse(result.trim());
      return dateTime;
    } catch (e) {
      print("DateFormat Error : $e");
      return DateTime.now();
    }
  }

  void onFilterTap(String key, int index) {
    for (var item in filterOtherTickets) {
      print("Date: ${customFormatDate(item.date)}");
    }
    if (index == 0) {
      isFilteredTicketsLoaded = true;
      filterOtherTickets.sort((a, b) {
        // print("customFormatDate(a.date) ${customFormatDate(a.date)}");

        return customFormatDate(b.date).compareTo(customFormatDate(a.date));
      });

      filterFlagedTickets.sort((a, b) {
        // print("customFormatDate(a.date) ${customFormatDate(a.date)}");

        return customFormatDate(b.date).compareTo(customFormatDate(a.date));
      });
      isFilteredTicketsLoaded = false;
    } else if (index == 1) {
      isFilteredTicketsLoaded = true;
      filterOtherTickets.sort((a, b) => customFormatDate(a.date).compareTo(customFormatDate(b.date)));
      filterFlagedTickets.sort((a, b) => customFormatDate(a.date).compareTo(customFormatDate(b.date)));
      isFilteredTicketsLoaded = false;
    }
    isSortedItemSelected = index;
    for (var item in filterOtherTickets) {
      print("After Date: ${customFormatDate(item.date)}");
    }
    setState(() {});
  }

  Widget sortByTile(String title, String key, int index) {
    return InkWell(
      onTap: () => onFilterTap(key, index),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        decoration: BoxDecoration(
            color: (isSortedItemSelected == index && isSortedItemSelected >= 0) ? AppColor.redColor : AppColor.whiteColor,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey, width: 0.5)),
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: GoogleFonts.lato(
            textStyle: TextStyle(
              fontSize: 16,
              fontWeight: AppSize.fw400,
              color: (isSortedItemSelected == index && isSortedItemSelected >= 0) ? AppColor.whiteColor : Color(0XFF2D2D2D),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void initState() {
    //fetchTicketsCount();
    getCeList();
    //getCeFirstCeName();

    //_startTimer();

    //for initial time
    parentTabList.clear();
    childTableList.clear;
    if (getAllTicketModelData.isNotEmpty) {
      selectedIndex = getAllTicketModelData.first;
      // selectedChildIndex = getAllTicketModelData.first;

      print("Default child data: ${getAllChildData.length}");
    }

    super.initState();
  }

  updateFlagStatus({required String userName, required String ticketNumber, required int flagStatus}) async {
    Map<String, dynamic> map = {"ceUserId": userName, "ticketNumber": ticketNumber, "flagStatus": flagStatus};
    isFlagStatusLoaded = true;
    final getNumberOfCes = await TicketsApi.updateFlagStatus(requestBody: map);

    print("getNumberOfCes >>>>>>>>>>>>>>>>>>: $getNumberOfCes");
    if (getNumberOfCes == null) {
      Fluttertoast.showToast(msg: 'Something went wrong');
      return;
    }
    final result = jsonDecode(getNumberOfCes);

    setState(() {
      isFlagStatusLoaded = false;
    });

    return result["flagStatus"];
  }

  getCeFirstCeName() {
    if (ceList != null && ceList.isNotEmpty) {
      valueData = ceList[0];
    }
  }

  int value = 1;

  @override
  Widget build(BuildContext context) {
    return ResponsiveSizer(
        context: context,
        builder: (context, ori, size) {
          return Scaffold(
            backgroundColor: const Color(0XFFF2F2F2),
            body: RawScrollbar(
              thumbVisibility: true,
              controller: scrollController,
              thumbColor: Colors.grey[800],
              child: SingleChildScrollView(
                controller: scrollController,
                child: Padding(
                  padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 20,
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        Text(valueData == null ? "" : "${getCeNameFromUserName(valueData!)}'s",
                                            style: GoogleFonts.lato(
                                              textStyle: const TextStyle(
                                                fontSize: 20,
                                                fontWeight: AppSize.fw600,
                                                color: Color(0XFF2D2D2D),
                                              ),
                                            )),
                                        Text(
                                          valueData == null ? "" : " Tickets",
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
                                    Text(
                                      "Find below list of tickets.",
                                      style: GoogleFonts.lato(
                                        textStyle: const TextStyle(
                                          fontSize: 13,
                                          fontWeight: AppSize.fw400,
                                          letterSpacing: -0.4,
                                          color: Color(0XFF2D2D2D),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          // ceList.isEmpty ? SizedBox.shrink() :

                          // Row(
                          //   mainAxisSize: MainAxisSize.min,
                          //   children: [
                          //     Text("Select ce",style: GoogleFonts.lato(
                          //       textStyle: const TextStyle(
                          //         fontSize: 18,
                          //         color: Colors.black,
                          //         fontWeight: AppSize.fw500,
                          //       ),
                          //     ),),
                          //     const SizedBox(width: 5,),
                          //     const Icon(Icons.arrow_forward,color: Colors.black,size: 20,)
                          //   ],
                          // ),
                          // SizedBox(width: 10,),
                          ceList.isEmpty
                              ? const Center(
                                  child: SizedBox(
                                      height: 10,
                                      width: 10,
                                      child: SmallCircularLoader(
                                          //color: Colors.redAccent,
                                          )),
                                )
                              : const SizedBox(
                                  width: 20,
                                ),

                          ElevatedButton(
                              onPressed: (valueData == null || isTicketsLoaded)
                                  ? null
                                  : () {
                                      setState(() {
                                        fetchTickets(valueData!);
                                      });
                                    },
                              style: OutlinedButton.styleFrom(
                                backgroundColor: Colors.white,
                                side: const BorderSide(width: 1, color: Colors.black),
                              ),
                              child: Text(
                                "Refresh Ticket",
                                style: GoogleFonts.lato(
                                  textStyle: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: AppSize.fw400,
                                    letterSpacing: -0.4,
                                    color: Colors.black,
                                  ),
                                ),
                              ))
                          //----> Last updated is not available now so currently it is commented
                          // Row(
                          //   children: [
                          //     Text(
                          //       "Last Updated @ ",
                          //       style: GoogleFonts.lato(
                          //         textStyle: const TextStyle(
                          //           fontSize: 13,
                          //           fontWeight: AppSize.fw400,
                          //           color: Color(0XFF2D2D2D),
                          //         ),
                          //       ),
                          //     ),
                          //     Text(
                          //       "20 March 2024, 09:30 AM",
                          //       style: GoogleFonts.lato(
                          //         textStyle: const TextStyle(
                          //           fontSize: 13,
                          //           fontWeight: AppSize.fw400,
                          //           color: Color(0XFFFF0026),
                          //         ),
                          //       ),
                          //     ),
                          //   ],
                          // ),
                        ],
                      ),
                      dropDownWidget(),
                      const SizedBox(height: 20),
                      // widget for select multiple ticket
                      // valueData == null
                      //     ? fullEmptyInitialScreen()
                      //     :

                      isTicketsLoaded
                          ? SizedBox(
                              height: MediaQuery.of(context).size.height * 0.85,
                              child: const Center(
                                child: SmallCircularLoader(),
                              ),
                            )
                          : getAllTicketModelData.isEmpty
                              ? fullEmptyInitialScreen()
                              : Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      decoration: const BoxDecoration(
                                        borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(8),
                                          bottomLeft: Radius.circular(8),
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: getAllTicketModelData.map((item) {
                                              return Container(
                                                width: 147.px,
                                                height: 37.px,
                                                child: InkWell(
                                                  onTap: () {
                                                    setState(() {
                                                      selectedIndex = item;
                                                      selectedChildIndex = 0;
                                                      getAllChildData = item.data;
                                                      flagedTickets = item.data[0].flagedTickets;
                                                      otherTickets = item.data[0].otherTickets;
                                                      filterFlagedTickets = item.data[0].flagedTickets;
                                                      filterOtherTickets = item.data[0].otherTickets;
                                                      ticketSearchController.clear();
                                                      print("GEtALLLCHilld${getAllChildData.length}");
                                                    });
                                                    updateColor(0);
                                                    //setState(() {
                                                    //   selectedParentTab = item.value;
                                                    //   selectedChildTab = 'total';
                                                    //   if (item.value == "all") {
                                                    //     getTicketCount(allFlagTicketList,
                                                    //         allOtherTicketList);
                                                    //
                                                    //   } else if (item.value == "open") {
                                                    //     getTicketCount(openFlagTicketList,
                                                    //         openOtherTicketList);
                                                    //
                                                    //   } else if (item.value ==
                                                    //       "timeout") {
                                                    //     getTicketCount(
                                                    //         timeOutFlagTicketList,
                                                    //         timeOutOtherTicketList);
                                                    //
                                                    //   } else if (item.value ==
                                                    //       "updated") {
                                                    //     getTicketCount(
                                                    //         updatedFlagTicketList,
                                                    //         updatedOtherTicketList);
                                                    //   }
                                                    // });
                                                  },
                                                  child: Container(
                                                      decoration: BoxDecoration(
                                                        color: selectedIndex == item ? const Color(0XFFFF0026) : AppColor.whiteColor,
                                                      ),
                                                      child: Padding(
                                                        padding: const EdgeInsets.all(5),
                                                        child: Row(
                                                          crossAxisAlignment: CrossAxisAlignment.center,
                                                          mainAxisAlignment: MainAxisAlignment.center,
                                                          children: [
                                                            Text(
                                                              "${item.name} (${item.count})", //add count
                                                              style: GoogleFonts.lato(
                                                                textStyle: TextStyle(
                                                                  fontSize: 13,
                                                                  letterSpacing: -0.4,
                                                                  fontWeight: AppSize.fw400,
                                                                  color: selectedIndex == item
                                                                      ? Colors.white // Text color when selected
                                                                      : Colors.black,
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      )),
                                                ),
                                              );
                                            }).toList(),
                                          ),
                                          InkWell(
                                            onTap: () {},
                                            child: Text(
                                              "Ticket History",
                                              style: GoogleFonts.lato(
                                                letterSpacing: -0.4.px,
                                                fontWeight: AppSize.fw600,
                                                fontSize: 16.px,
                                                color: AppColor.redColor,
                                                decoration: TextDecoration.underline,
                                                decorationColor: AppColor.redColor,
                                                decorationThickness: 2.0,
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                    const SizedBox(height: 20),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            SizedBox(
                                              child: Text(
                                                "Comprehensive Breakdown of Ticket Categories",
                                                style: GoogleFonts.lato(
                                                  textStyle: const TextStyle(
                                                    fontSize: 15,
                                                    fontWeight: AppSize.fw400,
                                                    letterSpacing: -0.4,
                                                    color: Color(0XFF2D2D2D),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Row(
                                              children: [
                                                GestureDetector(
                                                  onTap: () {
                                                    setState(() {
                                                      isGridView = false;
                                                    });
                                                  },
                                                  child: Container(
                                                    height: 32.px,
                                                    width: 48.px,
                                                    color: !isGridView ? AppColor.redColor : AppColor.whiteColor,
                                                    child: Padding(
                                                      padding: EdgeInsets.symmetric(horizontal: 12.px, vertical: 4.px),
                                                      child: SvgPicture.asset(
                                                        "assets/images/list_view.svg",
                                                        color: !isGridView ? Colors.white : Colors.grey,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                GestureDetector(
                                                  onTap: () {
                                                    setState(() {
                                                      isGridView = true;
                                                    });
                                                  },
                                                  child: Container(
                                                    height: 32.px,
                                                    width: 48.px,
                                                    color: isGridView ? AppColor.redColor : AppColor.whiteColor,
                                                    child: Padding(
                                                      padding: EdgeInsets.symmetric(horizontal: 12.px, vertical: 4.px),
                                                      child: SvgPicture.asset(
                                                        "assets/images/grid_view.svg",
                                                        color: isGridView ? Colors.white : Colors.grey,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            )
                                          ],
                                        ),
                                        const SizedBox(height: 20),
                                        IntrinsicHeight(
                                          child: Row(
                                            children: [
                                              Row(
                                                children: getAllChildData.map((item) {
                                                  return Container(
                                                    width: 120.px,
                                                    height: 70.px,
                                                    child: InkWell(
                                                      onTap: () {
                                                        setState(() {
                                                          selectedChildIndex = getAllChildData.indexOf(item);
                                                          filterFlagedTickets = item.flagedTickets;
                                                          flagedTickets = item.flagedTickets;
                                                          otherTickets = item.otherTickets;
                                                          filterOtherTickets = item.otherTickets;
                                                          ticketSearchController.clear();
                                                          print("selectedChildIndex$selectedChildIndex");
                                                        });
                                                        // updateColor(0);
                                                        // setState(() {
                                                        //selectedChildTab = item.value;
                                                        // if (selectedParentTab ==
                                                        //     "all") {
                                                        //   eventGroupFilterTickets(
                                                        //       eventGroupName:
                                                        //           item.value,
                                                        //       allOtherData:
                                                        //           allOtherTicketList,
                                                        //       allFlaggedData:
                                                        //           allFlagTicketList);
                                                        //   print("Value${item.value}, flagged${openFlagTicketList}, other${openOtherTicketList}");                                                  }
                                                        // else if (selectedParentTab ==
                                                        //     "open") {
                                                        //   eventGroupFilterTickets(
                                                        //       eventGroupName:
                                                        //           item.value,
                                                        //       allFlaggedData:
                                                        //           openFlagTicketList,
                                                        //     allOtherData:
                                                        //     openOtherTicketList,
                                                        //   );
                                                        //
                                                        //   print("Value${item.value}, flagged${openFlagTicketList}, other${openOtherTicketList}");
                                                        // }
                                                        // else if (selectedParentTab ==
                                                        //     "timeout") {
                                                        //   eventGroupFilterTickets(
                                                        //       eventGroupName:
                                                        //           item.value,
                                                        //       allFlaggedData:
                                                        //           timeOutFlagTicketList,
                                                        //     allOtherData:
                                                        //     timeOutOtherTicketList,);
                                                        //   print("Value${item.value}, flagged${timeOutFlagTicketList}, other${timeOutOtherTicketList}");
                                                        // }
                                                        // else if (selectedParentTab ==
                                                        //     "updated") {
                                                        //   eventGroupFilterTickets(
                                                        //       eventGroupName:
                                                        //           item.value,
                                                        //
                                                        //       allFlaggedData:
                                                        //           updatedFlagTicketList,
                                                        //     allOtherData:
                                                        //     updatedOtherTicketList,);
                                                        //   print("Value${item.value}, flagged${updatedFlagTicketList}, other${updatedOtherTicketList}");
                                                        // }
                                                        //parentTabOnClick(value: item.value);
                                                        // selectedEventGrp = 0;
                                                        // breakDownTicketsMain =
                                                        //     allTicketList;
                                                        // breakDownTickets =
                                                        //     allTicketList;
                                                        // filteredTickets =
                                                        //     allTicketList;
                                                        // ticketSearchController
                                                        //     .clear();
                                                        // getTicketCount(
                                                        //     allTicketList);
                                                        // });
                                                        // ticketCategory = 'all';
                                                        // fetchTicketsCount();
                                                        // fetchTickets(ticketCategory);
                                                      },
                                                      child: Container(
                                                          margin: const EdgeInsets.only(right: 10),
                                                          decoration: selectedChildIndex == getAllChildData.indexOf(item)
                                                              ? BoxDecoration(
                                                                  gradient: const LinearGradient(
                                                                    begin: Alignment.topCenter,
                                                                    end: Alignment.bottomCenter,
                                                                    colors: [Color(0XFFFF0026), Color(0XFF9C0017)], // Using red and dark red
                                                                  ),
                                                                  borderRadius: BorderRadius.circular(6),
                                                                )
                                                              : BoxDecoration(
                                                                  gradient: const LinearGradient(
                                                                    begin: Alignment.topLeft,
                                                                    end: Alignment.bottomRight,
                                                                    colors: [Colors.white, Colors.white70], // Using red and dark red
                                                                  ),
                                                                  borderRadius: BorderRadius.circular(6),
                                                                ),
                                                          child: Padding(
                                                            padding: const EdgeInsets.all(5),
                                                            child: Row(
                                                              crossAxisAlignment: CrossAxisAlignment.center,
                                                              mainAxisAlignment: MainAxisAlignment.center,
                                                              children: [
                                                                Column(
                                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                                  mainAxisSize: MainAxisSize.min,
                                                                  children: [
                                                                    Text(
                                                                      ///ticketData?.ticketCategoryCount.total
                                                                      '${item.count}',
                                                                      style: GoogleFonts.lato(
                                                                        textStyle: TextStyle(
                                                                          fontSize: 20,
                                                                          fontWeight: AppSize.fw800,
                                                                          letterSpacing: -0.4,
                                                                          color: selectedChildIndex == getAllChildData.indexOf(item)
                                                                              ? Colors.white
                                                                              : ColorWrapper.onLayerPrimary,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    Text(
                                                                      item.name,
                                                                      style: GoogleFonts.lato(
                                                                        textStyle: TextStyle(
                                                                          fontSize: 12,
                                                                          letterSpacing: -0.4,
                                                                          fontWeight: AppSize.fw400,
                                                                          color: selectedChildIndex == getAllChildData.indexOf(item)
                                                                              ? Colors.white
                                                                              : ColorWrapper.greyColor,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                                SizedBox(
                                                                  width: 20,
                                                                )
                                                              ],
                                                            ),
                                                          )),
                                                    ),
                                                  );
                                                }).toList(),
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(height: 20),
                                        Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            GestureDetector(
                                                onTap: () {
                                                  setState(() {
                                                    isSortButtonActivated = !isSortButtonActivated;
                                                    if (!isSortButtonActivated) {
                                                      isSortedItemSelected = -1;
                                                    }
                                                  });
                                                },
                                                child: getCustomecard('sort', 'Sort by')),
                                            // getCustomecard('filter', 'Filter'),
                                            const SizedBox(width: 10),
                                            getCustomecard('Search', 'Search by ATM ID, Ticket No, Owner and Sub Call Type '),
                                          ],
                                        ),
                                        // const SizedBox(height: 20),
                                        Visibility(visible: isSortButtonActivated, child: sortByFilters()),
                                        // Visibility(
                                        //     visible: isFilteredButtonActivated,
                                        //     child: filtersWidget()),
                                        const SizedBox(height: 20),
                                        Container(
                                          // width: 1252.px,
                                          child: SingleChildScrollView(
                                            // scrollDirection: Axis.horizontal,
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                SizedBox(
                                                  width: MediaQuery.of(context).size.width,
                                                  child: Text(
                                                    "Flagged Tickets",
                                                    style: TextStyleWrapper.textStyle600(
                                                      fontSize: 17,
                                                      letterSpacing: -0.4,
                                                      color: const Color(0XFF2D2D2D),
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(
                                                  height: 16,
                                                ),
                                                filterFlagedTickets.isEmpty
                                                    ? const NoDataFoundWidget()
                                                    : SizedBox(
                                                        width: MediaQuery.of(context).size.width,
                                                        child: SingleChildScrollView(
                                                          scrollDirection: Axis.horizontal,
                                                          child: Column(
                                                            mainAxisAlignment: MainAxisAlignment.start,
                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                            children: filterFlagedTickets.map((item) {
                                                              return Padding(
                                                                padding: const EdgeInsets.only(bottom: 20),
                                                                child: Column(
                                                                  mainAxisAlignment: MainAxisAlignment.start,
                                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                                  children: [
                                                                    Text(
                                                                      item.date,
                                                                      style:
                                                                          TextStyleWrapper.textStyle600(fontSize: 15, color: const Color(0xFF4D4D4D)),
                                                                    ),
                                                                    const SizedBox(
                                                                      height: 8,
                                                                    ),
                                                                    isGridView
                                                                        ? SizedBox(
                                                                            width: MediaQuery.of(context).size.width,
                                                                            child: item.data.isEmpty
                                                                                ? const NoDataFoundWidget()
                                                                                : Wrap(
                                                                                    children: item.data.map((ticket) {
                                                                                      return flaggedGridTile(
                                                                                          flaggedStatus: 0,
                                                                                          ticket: ticket,
                                                                                          context: context,
                                                                                          isFlagLoader: false,
                                                                                          valueData: ticket.ceName ?? "");
                                                                                    }).toList(),
                                                                                  ),
                                                                          )
                                                                        : Column(
                                                                            children: item.data.map((e) {
                                                                              return FlaggedTicketListWidget(
                                                                                e: e,
                                                                                valueData: e.ceName ?? "",
                                                                                ctx: context,
                                                                                onTap: () async {
                                                                                  context.router
                                                                                      .push(TicketDetailsBreakdownRoute(
                                                                                    isFromTicketDetails: true,
                                                                                    ticketNo: e.ticketNumber ?? "",
                                                                                    atmId: e.atmId ?? "",
                                                                                    valueData: valueData,
                                                                                    flagStatus: e.flagStatus,
                                                                                  ))
                                                                                      .then(
                                                                                    (value) {
                                                                                      fetchTickets(
                                                                                        valueData!,
                                                                                      );
                                                                                    },
                                                                                  );

                                                                                  // final result = await Navigator
                                                                                  //         .of(context)
                                                                                  //     .push(MaterialPageRoute(
                                                                                  //         builder: (context) =>
                                                                                  //             TicketDetailsBreakdownScreen(
                                                                                  //                 isFromTicketDetails:
                                                                                  //                     true,
                                                                                  //                 ticketNo:
                                                                                  //                     '${e.ticketNumber}',
                                                                                  //                 atmId: '${e.atmId}',
                                                                                  //                 valueData:
                                                                                  //                     '$valueData',
                                                                                  //                 flagStatus:
                                                                                  //                     e.flagStatus)));
                                                                                  // if (result != null || result != "") {
                                                                                  //   setState(() {
                                                                                  //     valueData = result;
                                                                                  //     fetchTickets(
                                                                                  //       result,
                                                                                  //     );
                                                                                  //   });
                                                                                  // }
                                                                                },
                                                                                onFlagTap: () async {
                                                                                  if (e.flagStatus == 0) {
                                                                                    final result = await updateFlagStatus(
                                                                                        userName: valueData!,
                                                                                        ticketNumber: e.ticketNumber,
                                                                                        flagStatus: e.flagStatus == 1 ? 0 : 1);
                                                                                    if (result != null) {
                                                                                      // e.flagStatus = result;
                                                                                      setState(() {
                                                                                        parentTabList.clear();
                                                                                        fetchTickets(valueData!);
                                                                                      });
                                                                                    }
                                                                                  } else if (e.flagStatus == 1) {
                                                                                    final result = await updateFlagStatus(
                                                                                        userName: valueData!,
                                                                                        ticketNumber: e.ticketNumber,
                                                                                        flagStatus: e.flagStatus == 1 ? 0 : 1);
                                                                                    if (result != null) {
                                                                                      // e.flagStatus = result;
                                                                                      setState(() {
                                                                                        parentTabList.clear();
                                                                                        fetchTickets(valueData!);
                                                                                      });
                                                                                    }
                                                                                  }
                                                                                },
                                                                              );
                                                                            }).toList(),
                                                                          ),
                                                                  ],
                                                                ),
                                                              );
                                                            }).toList(),
                                                          ),
                                                        ),
                                                      ),
                                                const SizedBox(height: 16),
                                                Text(
                                                  "Other Tickets",
                                                  style: GoogleFonts.lato(letterSpacing: -0.4, fontSize: 17, fontWeight: AppSize.fw600),
                                                ),
                                                filterOtherTickets.isEmpty
                                                    ? const NoDataFoundWidget()
                                                    : SizedBox(
                                                        width: MediaQuery.of(context).size.width,
                                                        child: SingleChildScrollView(
                                                          scrollDirection: Axis.horizontal,
                                                          child: Column(
                                                            mainAxisAlignment: MainAxisAlignment.start,
                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                            children: filterOtherTickets.map((item) {
                                                              return Padding(
                                                                padding: const EdgeInsets.only(bottom: 20),
                                                                child: Column(
                                                                  mainAxisAlignment: MainAxisAlignment.start,
                                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                                  children: [
                                                                    Text(
                                                                      item.date,
                                                                      style:
                                                                          TextStyleWrapper.textStyle600(fontSize: 15, color: const Color(0xFF4D4D4D)),
                                                                    ),
                                                                    const SizedBox(
                                                                      height: 8,
                                                                    ),
                                                                    isGridView
                                                                        ? SizedBox(
                                                                            width: MediaQuery.of(context).size.width,
                                                                            child: item.data.isEmpty
                                                                                ? const NoDataFoundWidget()
                                                                                : Wrap(
                                                                                    children: item.data.map((ticket) {
                                                                                      return flaggedGridTile(
                                                                                          flaggedStatus: 0,
                                                                                          ticket: ticket,
                                                                                          context: context,
                                                                                          isFlagLoader: false,
                                                                                          valueData: ticket.ceName ?? "");
                                                                                    }).toList(),
                                                                                  ),
                                                                          )
                                                                        : Column(
                                                                            children: item.data.map((e) {
                                                                              return FlaggedTicketListWidget(
                                                                                e: e,
                                                                                valueData: e.ceName ?? "",
                                                                                ctx: context,
                                                                                onTap: () async {
                                                                                  context.router
                                                                                      .push(TicketDetailsBreakdownRoute(
                                                                                    isFromTicketDetails: true,
                                                                                    ticketNo: e.ticketNumber ?? "",
                                                                                    atmId: e.atmId ?? "",
                                                                                    valueData: valueData,
                                                                                  ))
                                                                                      .then(
                                                                                    (value) {
                                                                                      fetchTickets(
                                                                                        valueData!,
                                                                                      );
                                                                                    },
                                                                                  );

                                                                                  // final result = await Navigator
                                                                                  //         .of(context)
                                                                                  //     .push(MaterialPageRoute(
                                                                                  //         builder: (context) =>
                                                                                  //             TicketDetailsBreakdownScreen(
                                                                                  //                 isFromTicketDetails:
                                                                                  //                     true,
                                                                                  //                 ticketNo:
                                                                                  //                     '${e.ticketNumber}',
                                                                                  //                 atmId: '${e.atmId}',
                                                                                  //                 valueData:
                                                                                  //                     '$valueData',
                                                                                  //                 flagStatus:
                                                                                  //                     e.flagStatus)));
                                                                                  // if (result != null || result != "") {
                                                                                  //   setState(() {
                                                                                  //     valueData = result;
                                                                                  //     fetchTickets(
                                                                                  //       result,
                                                                                  //     );
                                                                                  //   });
                                                                                  // }
                                                                                },
                                                                                onFlagTap: () async {
                                                                                  if (e.flagStatus == 0) {
                                                                                    final result = await updateFlagStatus(
                                                                                        userName: valueData!,
                                                                                        ticketNumber: e.ticketNumber,
                                                                                        flagStatus: e.flagStatus == 1 ? 0 : 1);
                                                                                    if (result != null) {
                                                                                      // e.flagStatus = result;
                                                                                      setState(() {
                                                                                        parentTabList.clear();
                                                                                        fetchTickets(valueData!);
                                                                                      });
                                                                                    }
                                                                                  } else if (e.flagStatus == 1) {
                                                                                    final result = await updateFlagStatus(
                                                                                        userName: valueData!,
                                                                                        ticketNumber: e.ticketNumber,
                                                                                        flagStatus: e.flagStatus == 1 ? 0 : 1);
                                                                                    if (result != null) {
                                                                                      // e.flagStatus = result;
                                                                                      setState(() {
                                                                                        parentTabList.clear();
                                                                                        fetchTickets(valueData!);
                                                                                      });
                                                                                    }
                                                                                  }
                                                                                },
                                                                              );
                                                                            }).toList(),
                                                                          ),
                                                                  ],
                                                                ),
                                                              );
                                                            }).toList(),
                                                          ),
                                                        ),
                                                      ),
                                              ],
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                  ],
                                ),

                      //      MulitSelectSearchableDropDown()
                    ],
                  ),
                ),
              ),
            ),
          );
        });
  }

  Widget flaggedGridTile(
      {required int flaggedStatus,
      required FlagedTicketDatum ticket,
      required BuildContext context,
      required bool isFlagLoader,
      required String valueData}) {
    return Container(
      width: 412,
      margin: const EdgeInsets.only(bottom: 10, right: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.0),
        border: Border(
          top: BorderSide(color: Color(int.parse("${ticket.color!.border}")), width: 4), // Top border color
        ),
        color: Color(int.parse("${ticket.color!.fill}")).withOpacity(0.9),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: 250,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Ticket No: ",
                            style:
                                GoogleFonts.lato(fontSize: 15.px, fontWeight: AppSize.fw400, color: AppColor.greyLightColor, letterSpacing: -0.4.px),
                          ),
                          Tooltip(
                              message: "double tap to copy",
                              textAlign: TextAlign.right,
                              preferBelow: false,
                              excludeFromSemantics: false,
                              verticalOffset: 10,
                              child: InkWell(
                                onTap: () {
                                  context.router
                                      .push(TicketDetailsBreakdownRoute(
                                    isFromTicketDetails: true,
                                    ticketNo: ticket.ticketNumber ?? "",
                                    atmId: ticket.atmId ?? "",
                                    valueData: valueData,
                                    flagStatus: ticket.flagStatus,
                                  ))
                                      .then(
                                    (value) {
                                      setState(() {
                                        parentTabList.clear();
                                        fetchTickets(valueData);
                                      });
                                    },
                                  );

                                  // Navigator.push(
                                  //     context,
                                  //     MaterialPageRoute(
                                  //         builder: (context) => TicketDetailsBreakdownScreen(
                                  //             isFromTicketDetails: true,
                                  //             ticketNo: ticket.ticketNumber,
                                  //             atmId: ticket.atmId,
                                  //             valueData: valueData,
                                  //             flagStatus: ticket.flagStatus))).then((value) {
                                  //   setState(() {
                                  //     parentTabList.clear();
                                  //     fetchTickets(valueData!);
                                  //   });
                                  // });
                                },
                                onDoubleTap: () {
                                  Clipboard.setData(ClipboardData(text: ticket.ticketNumber));
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('Copied to clipboard')),
                                  );
                                },
                                child: Text(ticket.ticketNumber == null || ticket.ticketNumber.isEmpty ? "N/A" : ticket.ticketNumber,
                                    // maxLines: 1,
                                    // overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.lato(
                                        fontSize: 15.px, fontWeight: AppSize.fw600, letterSpacing: -0.4.px, color: Color(0XFF2D2D2D))),
                              )),
                        ],
                      ),
                    ),
                    isFlagLoader
                        ? const SmallCircularLoader()
                        : GestureDetector(
                            onTap: () async {
                              if (ticket.flagStatus == 0) {
                                final result = await updateFlagStatus(
                                    userName: valueData!, ticketNumber: ticket.ticketNumber, flagStatus: ticket.flagStatus == 1 ? 0 : 1);
                                if (result != null) {
                                  // ticket.flagStatus = result;
                                  setState(() {
                                    parentTabList.clear();
                                    fetchTickets(valueData!);
                                  });
                                }
                              } else if (ticket.flagStatus == 1) {
                                final result = await updateFlagStatus(
                                    userName: valueData!, ticketNumber: ticket.ticketNumber, flagStatus: ticket.flagStatus == 1 ? 0 : 1);
                                if (result != null) {
                                  // ticket.flagStatus = result;
                                  setState(() {
                                    parentTabList.clear();
                                    fetchTickets(valueData!);
                                  });
                                }
                              }
                            },
                            child: ticket.flagStatus == 1
                                ? SvgPicture.asset('assets/images/flag_red.svg')
                                : SvgPicture.asset('assets/images/flag_grey.svg'),
                          ), //Flag List
                  ],
                ),
                const SizedBox(
                  height: 8,
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: 180,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "CE Name",
                            style:
                                GoogleFonts.lato(fontSize: 15.px, fontWeight: AppSize.fw400, color: AppColor.greyLightColor, letterSpacing: -0.4.px),
                          ),
                          SizedBox(
                            height: 4.px,
                          ),
                          Tooltip(
                              message: "double tap to copy",
                              textAlign: TextAlign.right,
                              preferBelow: false,
                              excludeFromSemantics: false,
                              verticalOffset: 10,
                              child: InkWell(
                                onDoubleTap: () {
                                  Clipboard.setData(ClipboardData(text: ticket.ceName));
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('Copied to clipboard')),
                                  );
                                },
                                child: Text(ticket.ceName == null || ticket.ceName.isEmpty ? "N/A" : ticket.ceName,
                                    // maxLines: 1,
                                    // overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.lato(
                                        fontSize: 15.px, fontWeight: AppSize.fw600, letterSpacing: -0.4.px, color: Color(0XFF2D2D2D))),
                              )),
                        ],
                      ),
                    ),
                    const SizedBox(
                      width: 8,
                    ),
                    SizedBox(
                      width: 180,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "ATM ID",
                            style:
                                GoogleFonts.lato(fontSize: 15.px, fontWeight: AppSize.fw400, color: AppColor.greyLightColor, letterSpacing: -0.4.px),
                          ),
                          SizedBox(
                            height: 4.px,
                          ),
                          Tooltip(
                              message: "double tap to copy",
                              textAlign: TextAlign.right,
                              preferBelow: false,
                              excludeFromSemantics: false,
                              verticalOffset: 10,
                              child: InkWell(
                                onDoubleTap: () {
                                  Clipboard.setData(ClipboardData(text: ticket.atmId));
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('Copied to clipboard')),
                                  );
                                },
                                child: Text(ticket.atmId == null || ticket.atmId.isEmpty ? "N/A" : ticket.atmId,
                                    // maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.lato(
                                        fontSize: 15.px, fontWeight: AppSize.fw600, letterSpacing: -0.4.px, color: Color(0XFF2D2D2D))),
                              )),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 8,
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: 180,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Owner",
                            style:
                                GoogleFonts.lato(fontSize: 15.px, fontWeight: AppSize.fw400, color: AppColor.greyLightColor, letterSpacing: -0.4.px),
                          ),
                          SizedBox(
                            height: 4.px,
                          ),
                          Tooltip(
                              message: "double tap to copy",
                              textAlign: TextAlign.right,
                              preferBelow: false,
                              excludeFromSemantics: false,
                              verticalOffset: 10,
                              child: InkWell(
                                onDoubleTap: () {
                                  Clipboard.setData(ClipboardData(text: ticket.owner));
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('Copied to clipboard')),
                                  );
                                },
                                child: Text(ticket.owner == null || ticket.owner.isEmpty ? "N/A" : ticket.owner,
                                    // maxLines: 1,
                                    // overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.lato(
                                        fontSize: 15.px, fontWeight: AppSize.fw600, letterSpacing: -0.4.px, color: Color(0XFF2D2D2D))),
                              )),
                        ],
                      ),
                    ),
                    const SizedBox(
                      width: 8,
                    ),
                    SizedBox(
                      width: 180,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Sub Call Type",
                            style:
                                GoogleFonts.lato(fontSize: 15.px, fontWeight: AppSize.fw400, color: AppColor.greyLightColor, letterSpacing: -0.4.px),
                          ),
                          SizedBox(
                            height: 4.px,
                          ),
                          Tooltip(
                              message: "double tap to copy",
                              textAlign: TextAlign.right,
                              preferBelow: false,
                              excludeFromSemantics: false,
                              verticalOffset: 10,
                              child: InkWell(
                                onDoubleTap: () {
                                  Clipboard.setData(ClipboardData(text: ticket.subcall));
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('Copied to clipboard')),
                                  );
                                },
                                child: Text(ticket.subcall == null || ticket.subcall.isEmpty ? "N/A" : ticket.subcall,
                                    // maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.lato(
                                        fontSize: 15.px, fontWeight: AppSize.fw600, letterSpacing: -0.4.px, color: Color(0XFF2D2D2D))),
                              )),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 8,
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: 180,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Latest Resolution ETA",
                            style:
                                GoogleFonts.lato(fontSize: 15.px, fontWeight: AppSize.fw400, color: AppColor.greyLightColor, letterSpacing: -0.4.px),
                          ),
                          SizedBox(
                            height: 4.px,
                          ),
                          Tooltip(
                              message: "double tap to copy",
                              textAlign: TextAlign.right,
                              preferBelow: false,
                              excludeFromSemantics: false,
                              verticalOffset: 10,
                              child: InkWell(
                                onDoubleTap: () {
                                  Clipboard.setData(ClipboardData(text: formatDate(ticket.etaDateTime)));
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('Copied to clipboard')),
                                  );
                                },
                                child: Text(formatDate(ticket.etaDateTime),
                                    // maxLines: 1,
                                    // overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.lato(
                                        fontSize: 15.px, fontWeight: AppSize.fw600, letterSpacing: -0.4.px, color: Color(0XFF2D2D2D))),
                              )),
                        ],
                      ),
                    ),
                    const SizedBox(
                      width: 8,
                    ),
                    SizedBox(
                      width: 180,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Vendor",
                            style:
                                GoogleFonts.lato(fontSize: 15.px, fontWeight: AppSize.fw400, color: AppColor.greyLightColor, letterSpacing: -0.4.px),
                          ),
                          SizedBox(
                            height: 4.px,
                          ),
                          Tooltip(
                              message: "double tap to copy",
                              textAlign: TextAlign.right,
                              preferBelow: false,
                              excludeFromSemantics: false,
                              verticalOffset: 10,
                              child: InkWell(
                                onDoubleTap: () {
                                  Clipboard.setData(ClipboardData(text: formatDate(ticket.vendor)));
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('Copied to clipboard')),
                                  );
                                },
                                child: Text(ticket.vendor.isEmpty ? "N/A" : ticket.vendor,
                                    // maxLines: 1,
                                    // overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.lato(
                                        fontSize: 15.px, fontWeight: AppSize.fw600, letterSpacing: -0.4.px, color: Color(0XFF2D2D2D))),
                              )),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 8,
                ),
              ],
            ),
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(8.px), // Round bottom-left corner
                bottomRight: Radius.circular(8.px), // Round bottom-right corner
              ),
              color: AppColor.whiteColor,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      "Error ",
                      style: GoogleFonts.lato(fontSize: 15.px, fontWeight: AppSize.fw400, color: AppColor.greyLightColor, letterSpacing: -0.4.px),
                    ),
                    SizedBox(
                      height: 4.px,
                    ),
                    Tooltip(
                        message: "double tap to copy",
                        textAlign: TextAlign.right,
                        preferBelow: false,
                        excludeFromSemantics: false,
                        verticalOffset: 10,
                        child: InkWell(
                          onDoubleTap: () {
                            Clipboard.setData(ClipboardData(text: ticket.error));
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Copied to clipboard')),
                            );
                          },
                          child: Text(ticket.error == null || ticket.error.isEmpty ? "N/A" : ticket.error,
                              // maxLines: 1,
                              // overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.lato(fontSize: 15.px, fontWeight: AppSize.fw600, letterSpacing: -0.4.px, color: Color(0XFF2D2D2D))),
                        )),
                  ],
                ),
                const SizedBox(
                  height: 8,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text(
                          "ETA for Travel ",
                          style: GoogleFonts.lato(fontSize: 15.px, fontWeight: AppSize.fw400, color: AppColor.greyLightColor, letterSpacing: -0.4.px),
                        ),
                        SizedBox(
                          height: 4.px,
                        ),
                        Tooltip(
                            message: "double tap to copy",
                            textAlign: TextAlign.right,
                            preferBelow: false,
                            excludeFromSemantics: false,
                            verticalOffset: 10,
                            child: InkWell(
                                onDoubleTap: () {
                                  Clipboard.setData(ClipboardData(text: ticket.travelEta.toString()));
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('Copied to clipboard')),
                                  );
                                },
                                child: Utils.naWidget()
                                //Utils.etaForTravel(travelEta: ticket.travelEta == null ? ""  : ticket.travelEta.toString(), travelTime: ticket.travelTime ?? "")

                                // Text.rich(
                                //   TextSpan(
                                //       children: [
                                //         if(ticket.createdTime.isEmpty && ticket.travelHours.isEmpty)
                                //           TextSpan(
                                //             text: "N/A",
                                //             style: listValueStyle(),
                                //           )
                                //         else
                                //           ...[
                                //             TextSpan(
                                //               text: "Started @ ",
                                //               style: listValueStyle(),
                                //             ),
                                //             TextSpan(
                                //               text: ticket.createdTime.isEmpty ? "N/A" : ticket.createdTime,
                                //               style: listValueStyle(color: ColorWrapper.primaryColor),
                                //             ),
                                //             TextSpan(
                                //               text: " Duration: ",
                                //               style: listValueStyle(),
                                //             ),
                                //             TextSpan(
                                //               text: ticket.travelHours.isEmpty ? "N/A" : "${ticket.travelHours} hrs",
                                //               style: listValueStyle(color: ColorWrapper.primaryColor),
                                //             ),
                                //           ],
                                //       ]
                                //   ),
                                //   overflow: TextOverflow.ellipsis,
                                //   maxLines: 1,
                                // ),
                                )),
                      ],
                    ),
                    InkWell(
                      onTap: () async {
                        context.router
                            .push(TicketDetailsBreakdownRoute(
                          isFromTicketDetails: true,
                          ticketNo: ticket.ticketNumber,
                          atmId: ticket.atmId,
                          valueData: valueData,
                          flagStatus: ticket.flagStatus,
                        ))
                            .then(
                          (value) {
                            setState(() {
                              parentTabList.clear();
                              fetchTickets(valueData);
                            });
                          },
                        );

                        // Navigator.push(
                        //     context,
                        //     MaterialPageRoute(
                        //         builder: (context) => TicketDetailsBreakdownScreen(
                        //             isFromTicketDetails: true,
                        //             ticketNo: ticket.ticketNumber,
                        //             atmId: ticket.atmId,
                        //             valueData: valueData,
                        //             flagStatus: ticket.flagStatus))).then((value) {
                        //   setState(() {
                        //     parentTabList.clear();
                        //     fetchTickets(valueData!);
                        //   });
                        // });
                      },
                      child: Container(
                        height: 24.px,
                        width: 24.px,
                        padding: EdgeInsets.all(4.px),
                        decoration: const BoxDecoration(
                          color: AppColor.greyColor, // Background color of the circle
                          shape: BoxShape.circle, // Makes the container circular
                        ),
                        child: SvgPicture.asset("assets/images/arrow.svg"),
                      ),
                    )
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  TextStyle listValueStyle({Color? color}) {
    return TextStyle(
      fontSize: 15.px,
      fontWeight: AppSize.fw600,
      letterSpacing: -0.4.px,
      color: color ?? ColorWrapper.onLayerPrimary,
      // color: Color(0XFF2D2D2D),
    );
  }

  Widget otherGridTile(
      {required int flaggedStatus,
      required FlagedTicketDatum ticket,
      required BuildContext context,
      required bool isFlagLoader,
      required String valueData}) {
    return Container(
      width: 412,
      margin: const EdgeInsets.only(bottom: 10, right: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.0),
        border: Border(
          top: BorderSide(color: Color(int.parse("${ticket.color!.border}")), width: 4), // Top border color
        ),
        color: Color(int.parse("${ticket.color!.fill}")).withOpacity(0.9),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: 250,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Ticket No: ",
                            style:
                                GoogleFonts.lato(fontSize: 15.px, fontWeight: AppSize.fw400, color: AppColor.greyLightColor, letterSpacing: -0.4.px),
                          ),
                          Tooltip(
                              message: "double tap to copy",
                              textAlign: TextAlign.right,
                              preferBelow: false,
                              excludeFromSemantics: false,
                              verticalOffset: 10,
                              child: InkWell(
                                onTap: () {
                                  context.router.push(TicketDetailsBreakdownRoute(
                                    isFromTicketDetails: true,
                                    ticketNo: ticket.ticketNumber,
                                    atmId: ticket.atmId,
                                    valueData: valueData,
                                    flagStatus: ticket.flagStatus,
                                  ));
                                  //     .then(
                                  //       (value) {
                                  //     setState(() {
                                  //       parentTabList.clear();
                                  //       fetchTickets(valueData);
                                  //     });
                                  //   },
                                  // );

                                  // Navigator.push(
                                  //     context,
                                  //     MaterialPageRoute(
                                  //         builder: (context) => TicketDetailsBreakdownScreen(
                                  //             isFromTicketDetails: true,
                                  //             ticketNo: ticket.ticketNumber,
                                  //             atmId: ticket.atmId,
                                  //             valueData: valueData,
                                  //             flagStatus: ticket.flagStatus)));
                                },
                                onDoubleTap: () {
                                  Clipboard.setData(ClipboardData(text: ticket.ticketNumber));
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('Copied to clipboard')),
                                  );
                                },
                                child: Text(ticket.ticketNumber == null || ticket.ticketNumber.isEmpty ? "N/A" : ticket.ticketNumber,
                                    // maxLines: 1,
                                    // overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.lato(
                                        fontSize: 15.px, fontWeight: AppSize.fw600, letterSpacing: -0.4.px, color: Color(0XFF2D2D2D))),
                              )),
                        ],
                      ),
                    ),
                    isFlagLoader
                        ? const SmallCircularLoader()
                        : GestureDetector(
                            onTap: () async {
                              if (ticket.flagStatus == 0) {
                                final result = await updateFlagStatus(
                                    userName: valueData!, ticketNumber: ticket.ticketNumber, flagStatus: ticket.flagStatus == 1 ? 0 : 1);
                                if (result != null) {
                                  ticket.flagStatus = result;
                                }
                              } else if (ticket.flagStatus == 1) {
                                final result = await updateFlagStatus(
                                    userName: valueData!, ticketNumber: ticket.ticketNumber, flagStatus: ticket.flagStatus == 1 ? 0 : 1);
                                if (result != null) {
                                  ticket.flagStatus = result;
                                }
                              }
                            },
                            child: ticket.flagStatus == 1
                                ? SvgPicture.asset('assets/images/flag_red.svg')
                                : SvgPicture.asset('assets/images/flag_grey.svg'),
                          ), //Flag List
                  ],
                ),
                const SizedBox(
                  height: 8,
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: 180,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Owner",
                            style:
                                GoogleFonts.lato(fontSize: 15.px, fontWeight: AppSize.fw400, color: AppColor.greyLightColor, letterSpacing: -0.4.px),
                          ),
                          SizedBox(
                            height: 4.px,
                          ),
                          Tooltip(
                              message: "double tap to copy",
                              textAlign: TextAlign.right,
                              preferBelow: false,
                              excludeFromSemantics: false,
                              verticalOffset: 10,
                              child: InkWell(
                                onDoubleTap: () {
                                  Clipboard.setData(ClipboardData(text: ticket.owner));
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('Copied to clipboard')),
                                  );
                                },
                                child: Text(ticket.owner == null || ticket.owner.isEmpty ? "N/A" : ticket.owner,
                                    // maxLines: 1,
                                    // overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.lato(
                                        fontSize: 15.px, fontWeight: AppSize.fw600, letterSpacing: -0.4.px, color: Color(0XFF2D2D2D))),
                              )),
                        ],
                      ),
                    ),
                    const SizedBox(
                      width: 8,
                    ),
                    SizedBox(
                      width: 180,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Sub Call Type",
                            style:
                                GoogleFonts.lato(fontSize: 15.px, fontWeight: AppSize.fw400, color: AppColor.greyLightColor, letterSpacing: -0.4.px),
                          ),
                          SizedBox(
                            height: 4.px,
                          ),
                          Tooltip(
                              message: "double tap to copy",
                              textAlign: TextAlign.right,
                              preferBelow: false,
                              excludeFromSemantics: false,
                              verticalOffset: 10,
                              child: InkWell(
                                onDoubleTap: () {
                                  Clipboard.setData(ClipboardData(text: ticket.subcall));
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('Copied to clipboard')),
                                  );
                                },
                                child: Text(ticket.subcall == null || ticket.subcall.isEmpty ? "N/A" : ticket.subcall,
                                    // maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.lato(
                                        fontSize: 15.px, fontWeight: AppSize.fw600, letterSpacing: -0.4.px, color: Color(0XFF2D2D2D))),
                              )),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 8,
                ),
                SizedBox(
                  width: 360,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Latest Resolution ETA",
                        style: GoogleFonts.lato(fontSize: 15.px, fontWeight: AppSize.fw400, color: AppColor.greyLightColor, letterSpacing: -0.4.px),
                      ),
                      SizedBox(
                        height: 4.px,
                      ),
                      Tooltip(
                          message: "double tap to copy",
                          textAlign: TextAlign.right,
                          preferBelow: false,
                          excludeFromSemantics: false,
                          verticalOffset: 10,
                          child: InkWell(
                            onDoubleTap: () {
                              Clipboard.setData(ClipboardData(text: formatDate(ticket.etaDateTime)));
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Copied to clipboard')),
                              );
                            },
                            child: Text(formatDate(ticket.etaDateTime),
                                // maxLines: 1,
                                // overflow: TextOverflow.ellipsis,
                                style:
                                    GoogleFonts.lato(fontSize: 15.px, fontWeight: AppSize.fw600, letterSpacing: -0.4.px, color: Color(0XFF2D2D2D))),
                          )),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 8,
                ),
              ],
            ),
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(8.px), // Round bottom-left corner
                bottomRight: Radius.circular(8.px), // Round bottom-right corner
              ),
              color: AppColor.whiteColor,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      "Error ",
                      style: GoogleFonts.lato(fontSize: 15.px, fontWeight: AppSize.fw400, color: AppColor.greyLightColor, letterSpacing: -0.4.px),
                    ),
                    SizedBox(
                      height: 4.px,
                    ),
                    Tooltip(
                        message: "double tap to copy",
                        textAlign: TextAlign.right,
                        preferBelow: false,
                        excludeFromSemantics: false,
                        verticalOffset: 10,
                        child: InkWell(
                          onDoubleTap: () {
                            Clipboard.setData(ClipboardData(text: ticket.error));
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Copied to clipboard')),
                            );
                          },
                          child: Text(ticket.error == null || ticket.error.isEmpty ? "N/A" : ticket.error,
                              // maxLines: 1,
                              // overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.lato(fontSize: 15.px, fontWeight: AppSize.fw600, letterSpacing: -0.4.px, color: Color(0XFF2D2D2D))),
                        )),
                  ],
                ),
                const SizedBox(
                  height: 8,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text(
                          "ETA for Travel ",
                          style: GoogleFonts.lato(fontSize: 15.px, fontWeight: AppSize.fw400, color: AppColor.greyLightColor, letterSpacing: -0.4.px),
                        ),
                        SizedBox(
                          height: 4.px,
                        ),
                        Tooltip(
                            message: "double tap to copy",
                            textAlign: TextAlign.right,
                            preferBelow: false,
                            excludeFromSemantics: false,
                            verticalOffset: 10,
                            child: InkWell(
                                onDoubleTap: () {
                                  Clipboard.setData(ClipboardData(text: ticket.travelEta.toString()));
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('Copied to clipboard')),
                                  );
                                },
                                child: Utils.naWidget()
                                //Utils.etaForTravel(travelEta: ticket.travelEta == null ? ""  : ticket.travelEta.toString(), travelTime: ticket.travelTime ?? "")

                                // Text(ticket.travelEta == null || ticket.travelEta.toString().isEmpty ? "N/A" : ticket.travelEta.toString(),
                                //     // maxLines: 1,
                                //     // overflow: TextOverflow.ellipsis,
                                //     style: GoogleFonts.lato(fontSize: 15.px, fontWeight: AppSize.fw600, letterSpacing: -0.4.px, color: Color(0XFF2D2D2D))
                                // ),
                                )),
                      ],
                    ),
                    InkWell(
                      onTap: () async {
                        context.router.push(TicketDetailsBreakdownRoute(
                          isFromTicketDetails: true,
                          ticketNo: ticket.ticketNumber,
                          atmId: ticket.atmId,
                          valueData: valueData,
                          flagStatus: ticket.flagStatus,
                        ));
                        //     .then(
                        //       (value) {
                        //     setState(() {
                        //       parentTabList.clear();
                        //       fetchTickets(valueData);
                        //     });
                        //   },
                        // );
                        // Navigator.push(
                        //     context,
                        //     MaterialPageRoute(
                        //         builder: (context) => TicketDetailsBreakdownScreen(
                        //             isFromTicketDetails: true,
                        //             ticketNo: ticket.ticketNumber,
                        //             atmId: ticket.atmId,
                        //             valueData: valueData,
                        //             flagStatus: ticket.flagStatus)));
                      },
                      child: Container(
                        height: 24.px,
                        width: 24.px,
                        padding: EdgeInsets.all(4.px),
                        decoration: const BoxDecoration(
                          color: AppColor.greyColor, // Background color of the circle
                          shape: BoxShape.circle, // Makes the container circular
                        ),
                        child: SvgPicture.asset("assets/images/arrow.svg"),
                      ),
                    )
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  String formatDate(String? apiDate) {
    if (apiDate == null || apiDate.isEmpty) {
      return "N/A"; // Return a default value for null or empty dates
    }
    try {
      DateTime parsedDate = DateTime.parse(apiDate);
      DateFormat outputFormat = DateFormat("dd MMM ‘yy, h:mm a");
      return outputFormat.format(parsedDate);
    } catch (e) {
      return "N/A";
    }
  }

  Widget fullEmptyInitialScreen() {
    return SizedBox(
        height: MediaQuery.of(context).size.height * 0.8,
        child: Center(
          child: Container(
            decoration: BoxDecoration(),
            child: Text(
              "Please select a Ce",
              style: GoogleFonts.lato(fontSize: 18, fontWeight: FontWeight.w500, letterSpacing: -0.4, color: AppColor.redDarkColor),
            ),
          ),
        ));
  }

  Widget dropDownWidget() {
    var size = MediaQuery.of(context).size;
    return Container(
      width: size.width * 0.65,
      padding: EdgeInsets.symmetric(vertical: size.height * 0.02, horizontal: size.width * 0.02),
      decoration: BoxDecoration(
          color: AppColor.whiteColor, borderRadius: BorderRadius.circular(10), border: Border.all(color: AppColor.blackColor, width: 0.15)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Channel Executive:"),
          const SizedBox(
            height: 5,
          ),
          Row(
            children: [
              Expanded(
                flex: 7,
                child: InputDecorator(
                  decoration: InputDecoration(
                    fillColor: Colors.white,
                    filled: true,
                    labelStyle: GoogleFonts.lato(
                      textStyle: const TextStyle(fontSize: 14, fontWeight: AppSize.fw500, letterSpacing: -0.4, color: Colors.red),
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      //padding: const EdgeInsets.symmetric(horizontal: 14,vertical: 4),
                      value: valueData,
                      isDense: true,
                      hint: const Text(
                        "Select Channel Executive",
                        style: TextStyle(
                          fontSize: 13,
                          letterSpacing: -0.4,
                          fontWeight: AppSize.fw500,
                        ),
                      ),
                      onChanged: isTicketsLoaded
                          ? null
                          : (data) {
                              setState(() {
                                valueData = data ?? "";
                              });
                            },
                      items: ceList.map((String item) {
                        return DropdownMenuItem<String>(
                          value: item,
                          child: Text(
                            item.toString(),
                            style: GoogleFonts.lato(
                              textStyle: const TextStyle(
                                fontSize: 13,
                                letterSpacing: -0.4,
                                fontWeight: AppSize.fw500,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: submitAndRestButton(
                    "Submit",
                    valueData != null
                        ? () {
                            setState(() {
                              parentTabList.clear();
                              fetchTickets(valueData!);
                            });
                          }
                        : () {},
                    valueData != null),
              ),
              Expanded(
                flex: 2,
                child: submitAndRestButton("Reset", () {
                  setState(() {
                    valueData = null;
                    clearLists();
                    getAllTicketModelData.clear();
                    getAllChildData.clear();
                    flagedTickets.clear();
                    otherTickets.clear();
                  });
                }, (valueData != null)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  parentTabOnClick({required String value}) {
    int total = 0;
    int cash = 0;
    int communication = 0;
    int hardwareFault = 0;
    int superisory = 0;
    int others = 0;

    if (value == 'all') {}
  }

  Widget submitAndRestButton(String data, Function onTap, bool isActivated) {
    var size = MediaQuery.of(context).size;
    return InkWell(
      onTap: isTicketsLoaded ? null : () => onTap(),
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: size.width * 0.009),
        padding: EdgeInsets.symmetric(horizontal: size.width * 0.008, vertical: size.height * 0.018),
        decoration: BoxDecoration(
          color: (isActivated && !isTicketsLoaded) ? AppColor.redDarkColor : AppColor.whiteColor,
          border: Border.all(color: (isActivated && !isTicketsLoaded) ? AppColor.redDarkColor : AppColor.blackColor, width: 0.6),
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Text(
          data,
          textAlign: TextAlign.center,
          style: GoogleFonts.lato(
            textStyle: TextStyle(
              fontSize: 16,
              letterSpacing: -0.4,
              fontWeight: AppSize.fw400,
              color: (isActivated && !isTicketsLoaded) ? AppColor.whiteColor : AppColor.blackColor,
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
                letterSpacing: -0.4,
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
                letterSpacing: -0.4,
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
          letterSpacing: -0.4,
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
      width: title.contains('Search by') ? 400 : 100,
      height: title.contains('Search by')
          ? 30
          : isSortButtonActivated
              ? 40
              : 30,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 3.0, offset: const Offset(0.0, 1.0)),
        ],
        border: isSortButtonActivated
            ? title.contains('Search by')
                ? null
                : const Border(
                    left: BorderSide(color: Colors.red, width: 0.8),
                    right: BorderSide(
                      color: Colors.red,
                      width: 0.8,
                    ),
                    top: BorderSide(color: Colors.red, width: 0.8))
            : null,
        borderRadius: isSortButtonActivated
            ? title.contains('Search by')
                ? BorderRadius.circular(14)
                : const BorderRadius.only(topLeft: Radius.circular(14), topRight: Radius.circular(14))
            : BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 8, left: 10, right: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: EdgeInsets.only(top: 7.0),
              child: SvgPicture.asset('assets/images/$icon.svg'),
            ),
            const SizedBox(width: 5),
            if (title.contains('Search by'))
              Expanded(
                child: TextField(
                  controller: ticketSearchController,
                  onChanged: (value) {
                    searchTickets(value);
                    print("Search${value}");
                  },
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(vertical: 10),
                    border: InputBorder.none,
                    hintText: title,
                    hintStyle: GoogleFonts.lato(
                      textStyle: const TextStyle(
                        fontSize: 14,
                        letterSpacing: -0.4,
                        fontWeight: AppSize.fw400,
                        color: Color(0XFF2D2D2D),
                      ),
                    ), // Your hint text
                  ),
                ),
              ),
            if (!title.contains('Search by'))
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 1.5),
                  child: Text(
                    title,
                    style: GoogleFonts.lato(
                      textStyle: const TextStyle(
                        fontSize: 16,
                        letterSpacing: -0.4,
                        fontWeight: AppSize.fw600,
                        color: Color(0XFF2D2D2D),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  ///Tooltip Widget
  Widget getSubHeaderText(String title, {Color color = AppColor.blackColor}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Flexible(
          child: Tooltip(
            message: "double tap to copy",
            textAlign: TextAlign.right,
            preferBelow: false,
            excludeFromSemantics: false,
            verticalOffset: 10,
            child: InkWell(
              onTap: () {
                // onCeClicked(index);
              },
              onDoubleTap: () {
                Clipboard.setData(ClipboardData(text: title));
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Copied to clipboard')),
                );
              },
              child: Text(
                '$title',
                textAlign: TextAlign.start,
                style: GoogleFonts.lato(
                  textStyle: TextStyle(
                    fontSize: 15,
                    overflow: TextOverflow.ellipsis,
                    letterSpacing: -0.4,
                    fontWeight: AppSize.fw600,
                    color: color,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget getCustomeListTile(ticketData) {
    var travelTime = !(ticketData['travelTime'] == null || ticketData['travelTime'] == 0) ? 'Started @ ${ticketData['travelTime'] ?? '-'}' : '';
    var travelEta = !(ticketData['travelEta'] == null || ticketData['travelEta'] == 0) ? ' Duration : ${ticketData['travelEta'] ?? '-'} hrs ' : '';
    var ticketDataCopy = ticketData;

    return Container(
      color: Color(int.parse("${ticketData['color']['border']}")),
      child: Row(
        children: [
          const SizedBox(
            width: 5,
          ),
          Expanded(
            child: Container(
              color: Color(int.parse("${ticketData['color']['fill']}")).withOpacity(0.9),
              child: Row(
                children: [
                  /// it will uncommented in phase 1.5 deployment

                  // Expanded(
                  //   child: Padding(
                  //     padding: const EdgeInsets.all(4),
                  //     child: Column(
                  //       crossAxisAlignment: CrossAxisAlignment.start,
                  //       mainAxisAlignment: MainAxisAlignment.start,
                  //       children: [
                  //         // Text(
                  //         //   "",
                  //         //   style: GoogleFonts.lato(
                  //         //     textStyle: const TextStyle(
                  //         //       fontSize: 16,
                  //         //       fontWeight: AppSize.fw600,
                  //         //       color: Color(0XFF2D2D2D),
                  //         //     ),
                  //         //   ),
                  //         // ),
                  //         GestureDetector(
                  //           onTap: () async {
                  //             if(ticketData['flagStatus'] ==0){
                  //               final result = await updateFlagStatus(
                  //                   userName: valueData!,
                  //                   ticketNumber: ticketData['ticketNumber'],
                  //                   flagStatus:
                  //                   ticketData['flagStatus'] == 1 ? 0 : 1);
                  //               if (result != null) {
                  //                 ticketData["flagStatus"] = result;
                  //               }
                  //             }
                  //
                  //             setState(() {});
                  //           },
                  //           child: isFlagStatusLoaded
                  //               ? const SizedBox(
                  //                   width: 20,
                  //                   height: 20,
                  //                   child: SmallCircularLoader(),
                  //                 )
                  //               : ticketData['flagStatus'] == 1
                  //                   ? const Image(
                  //                       width: 20,
                  //                       height: 20,
                  //                       image:
                  //                           Svg('assets/images/flag_red.svg'))
                  //                   : const Image(
                  //                       width: 20,
                  //                       height: 20,
                  //                       image: Svg(
                  //                           'assets/images/normal_flag.svg',
                  //                           color: Colors.black)),
                  //         )
                  //       ],
                  //     ),
                  //   ),
                  // ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: GestureDetector(
                        onTap: () async {
                          if (ticketData == 0) {
                            final result = await updateFlagStatus(
                                userName: valueData!, ticketNumber: ticketData['ticketNumber'], flagStatus: ticketData['flagStatus'] == 1 ? 0 : 1);
                            if (result != null) {
                              ticketData["flagStatus"] = result;
                            }
                          }

                          setState(() {});
                        },
                        child: isFlagStatusLoaded
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: SmallCircularLoader(),
                              )
                            : ticketData['flagStatus'] == 1
                                ? SvgPicture.asset('assets/images/flag_red.svg')
                                : SvgPicture.asset('assets/images/normal_flag.svg', color: Colors.black)),
                  ),
                  getListTile('Ticket No.', '${ticketData['ticketNumber']}'),
                  getListTile('ATM Id', '${ticketData['atmId']}'),
                  getListTile('Owner', '${ticketData['owner']}'),
                  getListTile('Sub Call Type', '${ticketData['subcall']}'),
                  getListTile('Vendor', '${ticketData['vendor']}'),
                  getListTile('Error', '${ticketData['error']}'),
                  // getListTile('ETA for Travel', travelTime + travelEta),
                  getListTile('Latest Resolution ETA', '${ticketData['etaDateTime']}'),

                  // 'Started @ ${ticketData['travelTime'] ?? '-'}'
                  //
                  //    ' Duration : ${ticketData['travelEta'] ?? '-'} hrs '),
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
                            '${ticketData['downTime'] ?? 0}',
                            style: GoogleFonts.lato(
                              textStyle: const TextStyle(
                                fontSize: 12,
                                letterSpacing: -0.4,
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
                  //--------->Commenting widgets as mahesh sir and ravi sir suggested once API available update here.
                  InkWell(
                    onTap: () async {
                      context.router
                          .push(TicketDetailsBreakdownRoute(
                        isFromTicketDetails: true,
                        ticketNo: '${ticketData['ticketNumber']}',
                        atmId: '${ticketData['atmId']}',
                        valueData: '$valueData',
                        flagStatus: ticketData['flagStatus'],
                      ))
                          .then(
                        (value) {
                          setState(() {
                            parentTabList.clear();
                            fetchTickets(valueData!);
                          });
                        },
                      );

                      // final result = await Navigator.of(context).push(MaterialPageRoute(
                      //     builder: (context) => TicketDetailsBreakdownScreen(
                      //         isFromTicketDetails: true,
                      //         ticketNo: '${ticketData['ticketNumber']}',
                      //         atmId: '${ticketData['atmId']}',
                      //         valueData: '$valueData',
                      //         flagStatus: ticketData['flagStatus'])));
                      //
                      // if (result != null || result != "") {
                      //   setState(() {
                      //     valueData = result;
                      //     fetchTickets(
                      //       result,
                      //     );
                      //   });
                      // }

                      // navState?.push(TicketDetailsBreakdownScreen('${ticketData['ticketNumber']}'));
                    },
                    child: Container(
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
                        )),
                  )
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
                  letterSpacing: -0.4,
                  fontWeight: AppSize.fw400,
                  color: ColorWrapper.greyColorLight,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            getSubHeaderText(subtitle),
            // Text(
            //   subtitle,
            //   style: GoogleFonts.lato(
            //     textStyle: const TextStyle(
            //       fontSize: 17,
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

  ///To change index of total tickets
  int getSelectedItemIndex(String str) {
    if (str == 'all') {
      return 0;
    } else if (str == 'open') {
      return 1;
    } else if (str == 'timedOut') {
      return 2;
    } else if (str == 'updatedTicket') {
      return 3;
    } else {
      return -1;
    }
  }

  Future<void> fetchTicketsCount() async {
    // isTicketApiLoader = true;

    final ticketCounts = await RaisedTicket.getAllTicketCountDataApiCall();
    if (ticketCounts == null) {
      Fluttertoast.showToast(msg: 'Something went wrong');
      return;
    }

    if (ticketCounts != null) {
      setState(() {
        final Map<String, dynamic> jsonData = json.decode(ticketCounts);
        final statusCounts = StatusCounts.fromJson(jsonData);
        print("TciketCount##@#$statusCounts");
        openTicketCount = statusCounts.openCount;
        updatedTicketCount = statusCounts.updatedCount;
        timedOutCount = statusCounts.timedOutCount;
        closedCount = statusCounts.closedCount;
        allTicketCount = openTicketCount + updatedTicketCount + timedOutCount;
      });
    }
    /*isFilteredTicketsLoaded = true;
    final breakDownTicketsResponse =
        await BreakDownTicketList.apiCall(ticketCategory: ticketCategory);
    if (breakDownTicketsResponse == null) {
      Fluttertoast.showToast(msg: 'Something went wrong');
      return;
    }
    isTicketsLoaded = true;

    print('breakDownTicketList $breakDownTicketsResponse');
    if (breakDownTicketsResponse.isNotEmpty) {
      final breakDownTicketsJson = jsonDecode(breakDownTicketsResponse);
      setState(() {
        final breakDownTicketsTemp = breakDownTicketsJson['ticketShortDetails'];
        breakDownTickets = breakDownTicketsTemp;
        breakDownTicketsMain = breakDownTicketsTemp;

        //ticketCategoryCount
        final ticketCategoryCount = breakDownTicketsJson['ticketCategoryCount'];
        print('ticketCategoryCount $ticketCategoryCount');
        // allTicketCount = ticketCategoryCount['total'];

        List<Map<String, dynamic>> list = [];
        ticketCategoryCount.forEach((key, value) {
          list.add({"category": key, "count": value});
        });
        print('list $list');
        isFilteredTicketsLoaded = false;
        ticketCategories = list;
      });
    }*/

    //isTicketApiLoader = false;
  }

  Future<void> fetchTickets(String ceUserName) async {
    //isTicketApiLoader = true;

    /*final ticketCounts = await RaisedTicket.getAllTicketCountDataApiCall();
    if (ticketCounts == null) {
      Fluttertoast.showToast(msg: 'Something went wrong');
      return;
    }

    if (ticketCounts != null) {
      final Map<String, dynamic> jsonData = json.decode(ticketCounts);
      final statusCounts = StatusCounts.fromJson(jsonData);
      openTicketCount = statusCounts.openCount;
      updatedTicketCount = statusCounts.updatedCount;
      timedOutCount = statusCounts.timedOutCount;
      closedCount = statusCounts.closedCount;
      allTicketCount = openTicketCount + updatedTicketCount + timedOutCount;
    }*/
    isFilteredTicketsLoaded = true;
    isTicketsLoaded = true;
    final breakDownTicketsResponse = await BreakDownTicketList.apiCall(ceUserName: ceUserName);
    if (breakDownTicketsResponse == null) {
      Fluttertoast.showToast(msg: 'Something went wrong');
      return;
    }

    print('breakDownTicketList $breakDownTicketsResponse');
    if (breakDownTicketsResponse.isNotEmpty) {
      getAllTicketModel = getAllTicketModelFromJson(breakDownTicketsResponse);
      print("GetAllTicketModel ${getAllTicketModel.data.length}");
      setState(() {
        ///New API
        ///
        ///
        getAllTicketModelData = getAllTicketModel.data;
        //  getAllChildData = getAllTicketModelData.
        // expand((e)=>e.data).toList();

        print("GetAllChildData${getAllChildData.length}");

        if (getAllTicketModelData.isNotEmpty) {
          selectedIndex = getAllTicketModelData.first;
          selectedChildIndex = 0;
          getAllChildData = getAllTicketModelData[0].data;
          flagedTickets = getAllChildData[0].flagedTickets;
          otherTickets = getAllChildData[0].otherTickets;
          filterFlagedTickets = getAllChildData[0].flagedTickets;
          filterOtherTickets = getAllChildData[0].otherTickets;
          //selectedChildIndex = getAllChildData.first;
        }
        // openTicketList.clear();
        // updatedTicketsList.clear();
        // timeOutTicketList.clear();

        // print(object)
        // final breakDownTicketsTemp = getAllTicketModel;
        // breakDownTickets = breakDownTicketsTemp.flagticketData!;
        // breakDownTicketsMain = breakDownTicketsTemp.otherticketData!;
        // allTicketList = [...getAllTicketModel.flagticketData,
        // ...getAllTicketModel.otherticketData];

        // allFlagTicketList = getAllTicketModel.flagticketData;
        // allOtherTicketList = getAllTicketModel.otherticketData;

        //filteredTickets = breakDownTicketsMain;
        //filterTicketCategory(allFlagTicketList, allOtherTicketList);
        // openTicketCount = openTicketList.length;
        // updatedTicketCount = updatedTicketsList.length;
        // timedOutCount = timeOutTicketList.length;
        // allTicketCount = openTicketCount + updatedTicketCount + timedOutCount;

        //ticketCategoryCount
        // final ticketCategoryCount = getAllTicketModel.ticketCategoryCountDto;
        // print('ticketCategoryCount $ticketCategoryCount');
        // allTicketCount = ticketCategoryCount['total'];

        List<Map<String, dynamic>> list = [];
        // ticketCategoryCount.forEach((key, value) {
        //   list.add({"category": key, "count": value});
        // });
        // print('list $list');
        // isFilteredTicketsLoaded = false;
        // ticketCategories = list;
        // updateColor(0);
        // selectedEventGrp = 0;
        print("IsloadedFalse");
        //getTicketCount(allFlagTicketList, allOtherTicketList);

        // if (filterFlagTicketList.isEmpty && filterOtherTicketList.isEmpty) {
        //  setState(() {
        //    eventGroupFilterTickets(
        //        eventGroupName: "total",
        //        allFlaggedData: allFlagTicketList,
        //        allOtherData: allOtherTicketList);
        //  });
        // }
        isTicketsLoaded = false;
        print("IsloadedFalse");
      });
    }

    //isTicketApiLoader = false;
  }

  // filterTicketCategory(List<FlagticketDatum> allFlaggedTicket,
  //     List<OtherticketDatum> allOtherTicket) {
  //   int all = 0;
  //   int updated = 0;
  //   int timeout = 0;
  //   int open = 0;
  //   for (var flaggedData in allFlaggedTicket) {
  //     for (var data in flaggedData.data) {
  //       if (data.isUpdated == 0 && data.isTimedOut == 0) {
  //         print("openFlagTicketList ${openFlagTicketList.length}");
  //
  //         for (var dt in openFlagTicketList) {
  //           print("DAte ${dt.date} - ${dt.data.length}");
  //         }
  //         if (openFlagTicketList.isEmpty) {
  //           openFlagTicketList
  //               .add(FlagticketDatum(date: flaggedData.date, data: [data]));
  //         }
  //         else if(openFlagTicketList
  //             .where((e) => e.date != flaggedData.date).isNotEmpty){
  //           if(openFlagTicketList
  //               .where((e) => e.data == flaggedData.data).isNotEmpty){
  //             openFlagTicketList
  //                 .add(FlagticketDatum(date: flaggedData.date, data: [data]));
  //           }
  //         }
  //         else {
  //           List<FlagticketDatum> fData = openFlagTicketList
  //               .where((e) => e.date == flaggedData.date)
  //               .toList();
  //           if (fData.isNotEmpty) {
  //             fData
  //                 .where((e) => e.date == flaggedData.date)
  //                 .first
  //                 .data
  //                 .add(data);
  //           }
  //         }
  //         open++;
  //       }
  //       else if (data.isUpdated == 1 && data.isTimedOut == 0) {
  //         if (updatedFlagTicketList.isEmpty) {
  //           updatedFlagTicketList
  //               .add(FlagticketDatum(date: flaggedData.date, data: [data]));
  //         }
  //         else if(updatedFlagTicketList.where((e)=>e.date != flaggedData.date).isNotEmpty)
  //         {
  //           updatedFlagTicketList.add(
  //               FlagticketDatum(date: flaggedData.date, data: [data]));
  //         }
  //         else {
  //           updatedFlagTicketList
  //               .where((e) => e.date == flaggedData.date)
  //               .first
  //               .data
  //               .add(data);
  //         }
  //         updated++;
  //       } else if (data.isUpdated == 0 && data.isTimedOut == 1) {
  //         if (timeOutFlagTicketList.isEmpty) {
  //           timeOutFlagTicketList
  //               .add(FlagticketDatum(date: flaggedData.date, data: [data]));
  //         } else {
  //           timeOutFlagTicketList
  //               .where((e) => e.date == flaggedData.date)
  //               .first
  //               .data
  //               .add(data);
  //         }
  //         timeout++;
  //       } else {
  //         // log("filterTickets1111    ${data['ticketNumber']}");
  //       }
  //
  //       all++;
  //     }
  //   }
  //   for (var otherTicketData in allOtherTicket) {
  //     for (var data in otherTicketData.data) {
  //     //
  //       if (data.isUpdated == 0 && data.isTimedOut == 0) {
  //         print("openOtherTicketList ${openOtherTicketList.length}");
  //
  //         for (var dt in openOtherTicketList) {
  //           print("DAte ${dt.date} - ${dt.data.length}");
  //         }
  //         if (openOtherTicketList.isEmpty) {
  //           openOtherTicketList
  //               .add(OtherticketDatum(date: otherTicketData.date, data: [data]));
  //         }
  //         else if(openOtherTicketList
  //             .where((e) => e.date != otherTicketData.date).isNotEmpty){
  //           if(openOtherTicketList
  //               .where((e) => e.data == otherTicketData.data).isNotEmpty){
  //             openOtherTicketList
  //                 .add(OtherticketDatum(date: otherTicketData.date, data: [data]));
  //           }
  //
  //         }
  //         else {
  //           List<OtherticketDatum> fData = openOtherTicketList
  //               .where((e) => e.date == otherTicketData.date)
  //               .toList();
  //           if (fData.isNotEmpty) {
  //             fData
  //                 .where((e) => e.date == otherTicketData.date)
  //                 .first
  //                 .data
  //                 .add(data);
  //           }
  //         }
  //         open++;
  //       }
  //
  //       else if (data.isUpdated == 1 && data.isTimedOut == 0) {
  //         if (updatedOtherTicketList.isEmpty) {
  //           updatedOtherTicketList.add(
  //               OtherticketDatum(date: otherTicketData.date, data: [data]));
  //         }
  //         else if(updatedOtherTicketList.where((e)=>e.date != otherTicketData.date).isNotEmpty)
  //         {
  //           updatedOtherTicketList.add(
  //               OtherticketDatum(date: otherTicketData.date, data: [data]));
  //         }
  //         else {
  //           updatedOtherTicketList
  //               .where((e) => e.date == otherTicketData.date)
  //               .first
  //               .data
  //               .add(data);
  //         }
  //         updated++;
  //       } else if (data.isUpdated == 0 && data.isTimedOut == 1) {
  //         if (timeOutOtherTicketList.isEmpty) {
  //           timeOutOtherTicketList.add(
  //               OtherticketDatum(date: otherTicketData.date, data: [data]));
  //         }
  //         else if(timeOutOtherTicketList.where((e)=>e.date != otherTicketData.date).isNotEmpty)
  //         {
  //           timeOutOtherTicketList.add(
  //               OtherticketDatum(date: otherTicketData.date, data: [data]));
  //         }
  //         else {
  //           timeOutOtherTicketList
  //               .where((e) => e.date == otherTicketData.date)
  //               .first
  //               .data
  //               .add(data);
  //         }
  //         timeout++;
  //       } else {
  //         // log("filterTickets1111    ${data['ticketNumber']}");
  //       }
  //       all++;
  //     }
  //   }
  //   parentTabList
  //       .add(ParentTabModel(title: 'All Tickets', count: all, value: "all"));
  //   parentTabList
  //       .add(ParentTabModel(title: 'Open Tickets', count: open, value: "open"));
  //   parentTabList.add(ParentTabModel(
  //       title: 'Time Out Tickets', count: timeout, value: "timeout"));
  //   parentTabList.add(ParentTabModel(
  //       title: 'Updated Tickets', count: updated, value: "updated"));
  //
  //
  //   print("Loading count${open}");
  //   print("Loading Ticket----");
  // }

  // void filterItems(String query) {
  //   // print('query $query');
  //   if(query.isEmpty){
  //     filteredTickets.removeRange(0, filteredTickets.length);
  //     // filteredTickets = <TicketModel>[].obs;
  //     // return;
  //   }else{
  //     filteredTickets.assignAll
  //       (ticketModels!.where((ticket) {
  //       final String ticketIdLowerCase = ticket.ticketId?.toLowerCase() ?? "";
  //
  //       return ticketIdLowerCase.contains(query.toLowerCase())
  //       ;
  //     }).toList());
  //   }
  // }
// Define a function to filter tickets
//   searchTickets(String searchText) {
//     if (searchText.isEmpty) {
//       setState(() {
//         filterFlagedTickets  = flagedTickets;
//         filterOtherTickets = otherTickets;
//       });
//     }
//
//     setState(() {
//
//       for(var flaggedData in flagedTickets){
//         for(var flagTicketData in flaggedData.data){
//           setState(() {
//             if(filterFlagedTickets.isEmpty){
//               filterFlagedTickets.add(FlagedTicket(date: flaggedData.date, data: flaggedData.data))
//             }
//             else
//
//           });
//         }
//       }
//
//       flagedTickets = getAllChildData[0].flagedTickets.where((flagTicket) {
//         return flagTicket.data.any((flagDetail) {
//           return flagDetail.ticketNumber.toLowerCase().contains(searchText.toLowerCase()) ||
//               flagDetail.atmId.toLowerCase().contains(searchText.toLowerCase()) ||
//               flagDetail.owner.toLowerCase().contains(searchText.toLowerCase()) ||
//               flagDetail.subcall.toLowerCase().contains(searchText.toLowerCase());
//         });
//       }).toList();
//
//
//        // List<OtherTicket> ot = otherTickets.where((e){
//        //   return e.data.where((ee){
//        //     return ee.ticketNumber.toLowerCase().contains(searchText.toLowerCase())||
//        //         ee.atmId.toLowerCase().contains(searchText.toLowerCase())||
//        //         ee.subcall.toLowerCase().contains(searchText.toLowerCase())||
//        //         ee.owner.toLowerCase().contains(searchText.toLowerCase());
//        //   }).isNotEmpty;
//        // }).toList();
//
//        // otherTickets =ot;
//
//       otherTickets = getAllChildData[0].otherTickets.where((otherTicket) {
//         // Search within each 'data' field in otherTickets
//         return otherTicket.data.any((otherDetail) {
//           return otherDetail.ticketNumber.toLowerCase().contains(searchText.toLowerCase()) ||
//               otherDetail.atmId.toLowerCase().contains(searchText.toLowerCase()) ||
//               otherDetail.subcall.toLowerCase().contains(searchText.toLowerCase()) ||
//               otherDetail.owner.toLowerCase().contains(searchText.toLowerCase());
//         });
//       }).toList();
//
//       // flagedTickets.where((ticketData){
//       //   String ticketNumber = ticketData.data.map((e)=>e.ticketNumber).toString().toLowerCase();
//       //   String owner = ticketData.data.map((e)=>e.owner).toString().toLowerCase();
//       //   String vendor = ticketData.data.map((e)=>e.vendor).toString().toLowerCase();
//       //   String atmid = ticketData.data.map((e)=>e.atmId).toString().toLowerCase();
//       //   String subcall = ticketData.data.map((e)=>e.subcall).toString().toLowerCase();
//       //
//       //   return ticketNumber.contains(searchText.toLowerCase())||
//       //       owner.contains(searchText.toLowerCase())||
//       //       vendor.contains(searchText.toLowerCase())||
//       //       atmid.contains(searchText.toLowerCase())||
//       //   subcall.contains(searchText.toLowerCase());
//       // }).toList();
//       //
//       // otherTickets.where((ticketData){
//       //   String ticketNumber = ticketData.data.map((e)=>e.ticketNumber).toString().toLowerCase();
//       //   String owner = ticketData.data.map((e)=>e.owner).toString().toLowerCase();
//       //   String vendor = ticketData.data.map((e)=>e.vendor).toString().toLowerCase();
//       //   String atmid = ticketData.data.map((e)=>e.atmId).toString().toLowerCase();
//       //   String subcall = ticketData.data.map((e)=>e.subcall).toString().toLowerCase();
//       //   return ticketNumber.contains(searchText.toLowerCase())||
//       //       owner.contains(searchText.toLowerCase())||
//       //       vendor.contains(searchText.toLowerCase())||
//       //       atmid.contains(searchText.toLowerCase())||
//       //       subcall.contains(searchText.toLowerCase());
//       // }).toList();
//
//       print("FilterotherList${otherTickets.length}");
//       print("FilterFlagList${flagedTickets.length}");
//
//
//       // breakDownTickets = filteredTickets.where((ticketData) {
//       //   String ticketNumber =
//       //       ticketData['ticketNumber'].toString().toLowerCase();
//       //   String owner = ticketData['owner'].toString().toLowerCase();
//       //   String vendor = ticketData['vendor'].toString().toLowerCase();
//       //   String atmId = ticketData['atmId'].toString().toLowerCase();
//       //
//       //   return ticketNumber.contains(searchText.toLowerCase()) ||
//       //       owner.contains(searchText.toLowerCase()) ||
//       //       vendor.contains(searchText.toLowerCase()) ||
//       //       atmId.contains(searchText.toLowerCase());
//       // }).toList();
//
//       print('breakDownTickets');
//     });
//   }

  searchTickets(String searchText) {
    final searchValue = searchText.trim().toLowerCase();
    if (searchValue.isNotEmpty) {
      filterFlagedTickets = [];
      filterOtherTickets = [];

      for (var flagItem in flagedTickets) {
        List<FlagedTicketDatum> flaggedTicketData = flagItem.data
            .where((fTicket) =>
                fTicket.atmId.toLowerCase().contains(searchValue.toLowerCase()) ||
                fTicket.ticketNumber.toLowerCase().contains(searchValue.toLowerCase()) ||
                fTicket.owner.toLowerCase().contains(searchValue.toLowerCase()) ||
                fTicket.subcall.toLowerCase().contains(searchValue.toLowerCase()))
            .toList();
        print("FLagged${flaggedTicketData}");
        if (flaggedTicketData.isNotEmpty) {
          filterFlagedTickets.add(FlagedTicket(date: flagItem.date, data: flaggedTicketData));
        }
      }
      for (var otherItem in otherTickets) {
        List<FlagedTicketDatum> otherTicketData = otherItem.data
            .where((fTicket) =>
                fTicket.atmId.toLowerCase().contains(searchValue.toLowerCase()) ||
                fTicket.ticketNumber.toLowerCase().contains(searchValue.toLowerCase()) ||
                fTicket.owner.toLowerCase().contains(searchValue.toLowerCase()) ||
                fTicket.subcall.toLowerCase().contains(searchValue.toLowerCase()))
            .toList();
        print("other${otherTicketData.length}");
        if (otherTicketData.isNotEmpty) {
          filterOtherTickets.add(FlagedTicket(date: otherItem.date, data: otherTicketData));
        }
      }
      print("filterOtherTickets${filterOtherTickets.length}");
      print("filterFlaggedTickets${filterFlagedTickets.length}");
      setState(() {});
    } else {
      filterFlagedTickets = flagedTickets;
      filterOtherTickets = otherTickets;
    }
    setState(() {});
  }

  // Define a function to filter tickets by eventGroup
  // eventGroupFilterTickets(
  //     {required String eventGroupName,
  //     required List<FlagticketDatum> allFlaggedData,
  //     required List<OtherticketDatum> allOtherData}) {
  //   filterFlagTicketList = [];
  //   filterOtherTicketList = [];
  //
  //   print("FilleterFlagg ${filterFlagTicketList.length}");
  //   print("FilleterOther ${filterOtherTicketList.length}");
  //
  //   if (eventGroupName.isEmpty) {
  //     setState(() {
  //       filterFlagTicketList = [];
  //       filterOtherTicketList = [];
  //     });
  //   }
  //
  //   else if (eventGroupName == 'total') {
  //     setState(() {
  //       filterFlagTicketList = allFlaggedData;
  //       filterOtherTicketList = allOtherData;
  //     });
  //   } else {
  //     for (var flaggedData in allFlaggedData) {
  //       for (var data in flaggedData.data) {
  //         if (eventGroupName.toLowerCase() == "others") {
  //           setState(() {
  //             // List<FlagticketDatumDatum> fltData = [];
  //             // fltData.addAll(flaggedData.data.where((test) {
  //             //   return test.eventGroup == eventGroupName;
  //             // }).toList());
  //             if (filterFlagTicketList.isEmpty) {
  //               filterFlagTicketList
  //                   .add(FlagticketDatum(date: flaggedData.date, data: [data]));
  //             }
  //             // else if(filterFlagTicketList
  //             //     .where((e) => e.date != flaggedData.date).isNotEmpty){
  //             //   filterFlagTicketList
  //             //       .add(FlagticketDatum(date: flaggedData.date, data: [data]));
  //             // }
  //             else if(filterFlagTicketList
  //                 .where((e) => e.date != flaggedData.date)
  //                 .isNotEmpty){
  //               if(filterFlagTicketList.where((e) => e.data == flaggedData.data).isNotEmpty){
  //                 filterFlagTicketList
  //                     .add(FlagticketDatum(date: flaggedData.date, data: [data]));
  //               }
  //
  //             }
  //             else {
  //               filterFlagTicketList
  //                   .where((e) => e.date == flaggedData.date)
  //                   .first
  //                   .data
  //                   .add(data);
  //             }
  //           });
  //         }
  //         else if (eventGroupName.toLowerCase() == "hardware fault") {
  //           // List<FlagticketDatumDatum> fltData = [];
  //           setState(() {
  //             // fltData.addAll(flaggedData.data.where((ticketData) {
  //             //   String eventGroup =
  //             //       ticketData.eventGroup.toString().toLowerCase();
  //             //   return eventGroup.contains(eventGroupName.toLowerCase()) &&
  //             //       ticketData.subcall != 'Data;ATM Transacting;';
  //             // }).toList());
  //             if (filterFlagTicketList.isEmpty) {
  //               filterFlagTicketList
  //                   .add(FlagticketDatum(date: flaggedData.date, data: [data]));
  //             }
  //             else if(filterFlagTicketList
  //                 .where((e) => e.date != flaggedData.date)
  //                 .isNotEmpty){
  //               if(filterFlagTicketList.where((e) => e.data == flaggedData.data).isNotEmpty){
  //                 filterFlagTicketList
  //                     .add(FlagticketDatum(date: flaggedData.date, data: [data]));
  //               }
  //
  //             }
  //             else {
  //                 filterFlagTicketList
  //                     .where((e) => e.date == flaggedData.date)
  //                     .first
  //                     .data
  //                     .add(data);
  //             }
  //           });
  //           // setState(() {
  //           //   breakDownTickets = breakDownTicketsMain.where((ticketData) {
  //           //     String eventGroup =
  //           //     ticketData['eventGroup'].toString().toLowerCase();
  //           //     return eventGroup.contains(eventGroupName.toLowerCase()) &&
  //           //         ticketData['subcall'] != 'Data;ATM Transacting;';
  //           //   }).toList();
  //           //   filteredTickets = breakDownTickets;
  //           //   print("count___________${breakDownTickets.length}");
  //           // });
  //         }
  //
  //         else {
  //           List<FlagticketDatumDatum> fltData = [];
  //           setState(() {
  //             print("CashCount");
  //
  //             // fltData.addAll(flaggedData.data.where((ticketData) {
  //             //   String eventGroup =
  //             //       ticketData.eventGroup.toString().toLowerCase();
  //             //   return eventGroup.contains(eventGroupName.toLowerCase());
  //             // }).toList());
  //             if (filterFlagTicketList.isEmpty) {
  //               filterFlagTicketList
  //                   .add(FlagticketDatum(date: flaggedData.date, data: [data]));
  //             }
  //             // else if(filterFlagTicketList
  //             //       .where((e) => e.date != flaggedData.date)
  //             //       .isNotEmpty){
  //             //     filterFlagTicketList
  //             //         .add(FlagticketDatum(date: flaggedData.date, data: [data]));
  //             //   }
  //             else if(filterFlagTicketList
  //                 .where((e) => e.date != flaggedData.date)
  //                 .isNotEmpty){
  //               if(filterFlagTicketList.where((e) => e.data == flaggedData.data).isNotEmpty){
  //                 filterFlagTicketList
  //                     .add(FlagticketDatum(date: flaggedData.date, data: [data]));
  //               }
  //
  //             }
  //
  //             else {
  //                 filterFlagTicketList
  //                     .where((e) => e.date == flaggedData.date)
  //                     .first
  //                     .data
  //                     .add(data);
  //             }
  //           });
  //           // List<FlagticketDatumDatum> fltData = [];
  //           // setState(() {
  //           //
  //           //   fltData.addAll(flaggedData.data.where((ticketData){
  //           //     if (eventGroupName == "cash" && ticketData.subcall != "Data;ATM Transacting;") {
  //           //       String eventGroup = ticketData.eventGroup.toString().toLowerCase();
  //           //       return eventGroup.contains(eventGroupName.toLowerCase()) && ticketData.subcall != "Data;ATM Transacting;";
  //           //     } else if (eventGroupName == 'communication' && ticketData.subcall != 'Data;ATM Transacting;') {
  //           //       String eventGroup = ticketData.eventGroup.toString().toLowerCase();
  //           //       return eventGroup.contains(eventGroupName.toLowerCase()) && ticketData.subcall != "Data;ATM Transacting;";
  //           //     } else if (eventGroupName == 'hardware fault' && ticketData.subcall != 'Data;ATM Transacting;') {
  //           //       String eventGroup = ticketData.eventGroup.toString().toLowerCase();
  //           //       return eventGroup.contains(eventGroupName.toLowerCase()) && ticketData.subcall != "Data;ATM Transacting;";
  //           //     } else if (eventGroupName == 'supervisory' && ticketData.subcall != 'Data;ATM Transacting;') {
  //           //       String eventGroup = ticketData.eventGroup.toString().toLowerCase();
  //           //       return eventGroup.contains(eventGroupName.toLowerCase()) && ticketData.subcall != "Data;ATM Transacting;";
  //           //     } else if (eventGroupName == 'others' || ticketData.subcall == 'Data;ATM Transacting;') {
  //           //       String eventGroup = ticketData.eventGroup.toString().toLowerCase();
  //           //       return eventGroup.contains(eventGroupName.toLowerCase()) || ticketData.subcall == "Data;ATM Transacting;";
  //           //     }
  //           //     else{
  //           //       String eventGroup = ticketData.eventGroup.toString().toLowerCase();
  //           //       return eventGroup.contains(eventGroupName.toLowerCase()) || ticketData.subcall == "Data;ATM Transacting;";                }
  //           //   }).toList());
  //           //   print("CashOthertCount${fltData.length}");
  //           //   if (filterFlagTicketList.isEmpty) {
  //           //     filterFlagTicketList
  //           //         .add(FlagticketDatum(date: flaggedData.date, data: fltData));
  //           //   }
  //           //   else if( filterFlagTicketList.where((e)=>e.date != flaggedData.date).isNotEmpty){
  //           //     if(fltData.isNotEmpty){
  //           //       filterFlagTicketList
  //           //           .add(FlagticketDatum(date: flaggedData.date, data: fltData));
  //           //     }
  //           //   }
  //           //   // else if(filterOtherTicketList
  //           //   //     .where((e) => e.date != otherData.date)
  //           //   //     .isNotEmpty){
  //           //   //   if(filterOtherTicketList.where((e) => e.data == otherData.data).isNotEmpty){
  //           //   //     filterOtherTicketList
  //           //   //         .add(OtherticketDatum(date: otherData.date, data: [data]));
  //           //   //   }
  //           //   //
  //           //   // }
  //           //   else {
  //           //     filterFlagTicketList
  //           //         .where((e) => e.date == flaggedData.date)
  //           //         .first
  //           //         .data
  //           //         .addAll(fltData);
  //           //   }
  //           // });
  //         }
  //       }
  //
  //     }
  //
  //     //print("flagged List ${filterFlagTicketList.length}");
  //     for (var otherData in allOtherData) {
  //       for (var data in otherData.data) {
  //         if (eventGroupName.toLowerCase() == "others") {
  //           setState(() {
  //             List<OtherticketDatumDatum> fltData = [];
  //             fltData.addAll(otherData.data.where((test) {
  //               return test.eventGroup == eventGroupName;
  //             }).toList());
  //             if (filterOtherTicketList.isEmpty) {
  //               filterOtherTicketList
  //                   .add(OtherticketDatum(date: otherData.date, data: [data]));
  //             }
  //             // else if(filterOtherTicketList
  //             //     .where((e) => e.date != otherData.date).isNotEmpty){
  //             //   filterOtherTicketList
  //             //       .add(OtherticketDatum(date: otherData.date, data:  [data]));
  //             // }
  //
  //             else if( filterOtherTicketList.where((e)=>e.date != otherData.date).isNotEmpty){
  //               if(fltData.isNotEmpty){
  //                 filterOtherTicketList
  //                     .add(OtherticketDatum(date: otherData.date, data: fltData));
  //               }
  //             }
  //             else {
  //               // filterOtherTicketList
  //               //     .where((e) => e.date == otherData.date)
  //               //     .first
  //               //     .data
  //               //     .addAll(fltData);
  //             }
  //           });
  //         } else if (eventGroupName.toLowerCase() == "hardware fault") {
  //           List<OtherticketDatumDatum> fltData = [];
  //           setState(() {
  //             fltData.addAll(otherData.data.where((ticketData) {
  //               String eventGroup =
  //                   ticketData.eventGroup.toString().toLowerCase();
  //               return eventGroup.contains(eventGroupName.toLowerCase()) &&
  //                   ticketData.subcall != 'Data;ATM Transacting;';
  //             }).toList());
  //             if (filterOtherTicketList.isEmpty) {
  //               filterOtherTicketList
  //                   .add(OtherticketDatum(date: otherData.date, data:  [data]));
  //             }
  //             // else if(filterOtherTicketList
  //             //     .where((e) => e.date != otherData.date).isNotEmpty){
  //             //   filterOtherTicketList
  //             //       .add(OtherticketDatum(date: otherData.date, data:  [data]));
  //             // }
  //             else if( filterOtherTicketList.where((e)=>e.date != otherData.date).isNotEmpty){
  //               if(fltData.isNotEmpty){
  //                 filterOtherTicketList
  //                     .add(OtherticketDatum(date: otherData.date, data: fltData));
  //               }
  //             }
  //             else {
  //               filterOtherTicketList
  //                   .where((e) => e.date == otherData.date)
  //                   .first
  //                   .data
  //                   .add(data);
  //             }
  //           });
  //           // setState(() {
  //           //   breakDownTickets = breakDownTicketsMain.where((ticketData) {
  //           //     String eventGroup =
  //           //     ticketData['eventGroup'].toString().toLowerCase();
  //           //     return eventGroup.contains(eventGroupName.toLowerCase()) &&
  //           //         ticketData['subcall'] != 'Data;ATM Transacting;';
  //           //   }).toList();
  //           //   filteredTickets = breakDownTickets;
  //           //   print("count___________${breakDownTickets.length}");
  //           // });
  //         }
  //
  //         // else {
  //         //
  //         //
  //         //   // List<OtherticketDatumDatum> fltData = [];
  //         //   // setState(() {
  //         //   //
  //         //   //   fltData.addAll(otherData.data.where((ticketData){
  //         //   //     if (eventGroupName == "cash" && ticketData.subcall != "Data;ATM Transacting;") {
  //         //   //       String eventGroup = ticketData.eventGroup.toString().toLowerCase();
  //         //   //       return eventGroup.contains(eventGroupName.toLowerCase()) && ticketData.subcall != "Data;ATM Transacting;";
  //         //   //     } else if (eventGroupName == 'communication' && ticketData.subcall != 'Data;ATM Transacting;') {
  //         //   //       String eventGroup = ticketData.eventGroup.toString().toLowerCase();
  //         //   //       return eventGroup.contains(eventGroupName.toLowerCase()) && ticketData.subcall != "Data;ATM Transacting;";
  //         //   //     } else if (eventGroupName == 'hardware fault' && ticketData.subcall != 'Data;ATM Transacting;') {
  //         //   //       String eventGroup = ticketData.eventGroup.toString().toLowerCase();
  //         //   //       return eventGroup.contains(eventGroupName.toLowerCase()) && ticketData.subcall != "Data;ATM Transacting;";
  //         //   //     } else if (eventGroupName == 'supervisory' && ticketData.subcall != 'Data;ATM Transacting;') {
  //         //   //       String eventGroup = ticketData.eventGroup.toString().toLowerCase();
  //         //   //       return eventGroup.contains(eventGroupName.toLowerCase()) && ticketData.subcall != "Data;ATM Transacting;";
  //         //   //     } else if (eventGroupName == 'others' || ticketData.subcall == 'Data;ATM Transacting;') {
  //         //   //       String eventGroup = ticketData.eventGroup.toString().toLowerCase();
  //         //   //       return eventGroup.contains(eventGroupName.toLowerCase()) || ticketData.subcall == "Data;ATM Transacting;";
  //         //   //     }
  //         //   //     else{
  //         //   //       String eventGroup = ticketData.eventGroup.toString().toLowerCase();
  //         //   //       return eventGroup.contains(eventGroupName.toLowerCase()) || ticketData.subcall == "Data;ATM Transacting;";                }
  //         //   //   }).toList());
  //         //   //   print("CashOthertCount${fltData.length}");
  //         //   //   if (filterOtherTicketList.isEmpty) {
  //         //   //     filterOtherTicketList
  //         //   //         .add(OtherticketDatum(date: otherData.date, data: fltData));
  //         //   //   }
  //         //   //   else if( filterOtherTicketList.where((e)=>e.date != otherData.date).isNotEmpty){
  //         //   //     if(fltData.isNotEmpty){
  //         //   //       filterOtherTicketList
  //         //   //           .add(OtherticketDatum(date: otherData.date, data: fltData));
  //         //   //     }
  //         //   //   }
  //         //   //   // else if(filterOtherTicketList
  //         //   //   //     .where((e) => e.date != otherData.date)
  //         //   //   //     .isNotEmpty){
  //         //   //   //   if(filterOtherTicketList.where((e) => e.data == otherData.data).isNotEmpty){
  //         //   //   //     filterOtherTicketList
  //         //   //   //         .add(OtherticketDatum(date: otherData.date, data: [data]));
  //         //   //   //   }
  //         //   //   //
  //         //   //   // }
  //         //   //   else {
  //         //   //     filterOtherTicketList
  //         //   //         .where((e) => e.date == otherData.date)
  //         //   //         .first
  //         //   //         .data
  //         //   //         .addAll(fltData);
  //         //   //   }
  //         //   // });
  //         //
  //         //
  //         //   // setState(() {
  //         //   //   breakDownTickets = breakDownTicketsMain.where((ticketData) {
  //         //   //     String eventGroup = ticketData['eventGroup'].toString().toLowerCase();
  //         //   //     return eventGroup.contains(eventGroupName.toLowerCase());
  //         //   //   }).toList();
  //         //   //   filteredTickets = breakDownTickets;
  //         //   //   print("count___________${breakDownTickets.length}");
  //         //   // });
  //         //   //
  //         // }
  //         else {
  //           List<OtherticketDatumDatum> fltData = [];
  //           setState(() {
  //             print("CashCount");
  //
  //             // fltData.addAll(flaggedData.data.where((ticketData) {
  //             //   String eventGroup =
  //             //       ticketData.eventGroup.toString().toLowerCase();
  //             //   return eventGroup.contains(eventGroupName.toLowerCase());
  //             // }).toList());
  //             if (filterOtherTicketList.isEmpty) {
  //               filterOtherTicketList
  //                   .add(OtherticketDatum(date: otherData.date, data: [data]));
  //             }
  //             // else if(filterFlagTicketList
  //             //       .where((e) => e.date != flaggedData.date)
  //             //       .isNotEmpty){
  //             //     filterFlagTicketList
  //             //         .add(FlagticketDatum(date: flaggedData.date, data: [data]));
  //             //   }
  //             else if(filterOtherTicketList
  //                 .where((e) => e.date != otherData.date)
  //                 .isNotEmpty){
  //               if(filterOtherTicketList.where((e) => e.data == otherData.data).isNotEmpty){
  //                 filterOtherTicketList
  //                     .add(OtherticketDatum(date: otherData.date, data: [data]));
  //               }
  //
  //             }
  //
  //             else {
  //               filterOtherTicketList
  //                   .where((e) => e.date == otherData.date)
  //                   .first
  //                   .data
  //                   .add(data);
  //             }
  //           });
  //           // List<FlagticketDatumDatum> fltData = [];
  //           // setState(() {
  //           //
  //           //   fltData.addAll(flaggedData.data.where((ticketData){
  //           //     if (eventGroupName == "cash" && ticketData.subcall != "Data;ATM Transacting;") {
  //           //       String eventGroup = ticketData.eventGroup.toString().toLowerCase();
  //           //       return eventGroup.contains(eventGroupName.toLowerCase()) && ticketData.subcall != "Data;ATM Transacting;";
  //           //     } else if (eventGroupName == 'communication' && ticketData.subcall != 'Data;ATM Transacting;') {
  //           //       String eventGroup = ticketData.eventGroup.toString().toLowerCase();
  //           //       return eventGroup.contains(eventGroupName.toLowerCase()) && ticketData.subcall != "Data;ATM Transacting;";
  //           //     } else if (eventGroupName == 'hardware fault' && ticketData.subcall != 'Data;ATM Transacting;') {
  //           //       String eventGroup = ticketData.eventGroup.toString().toLowerCase();
  //           //       return eventGroup.contains(eventGroupName.toLowerCase()) && ticketData.subcall != "Data;ATM Transacting;";
  //           //     } else if (eventGroupName == 'supervisory' && ticketData.subcall != 'Data;ATM Transacting;') {
  //           //       String eventGroup = ticketData.eventGroup.toString().toLowerCase();
  //           //       return eventGroup.contains(eventGroupName.toLowerCase()) && ticketData.subcall != "Data;ATM Transacting;";
  //           //     } else if (eventGroupName == 'others' || ticketData.subcall == 'Data;ATM Transacting;') {
  //           //       String eventGroup = ticketData.eventGroup.toString().toLowerCase();
  //           //       return eventGroup.contains(eventGroupName.toLowerCase()) || ticketData.subcall == "Data;ATM Transacting;";
  //           //     }
  //           //     else{
  //           //       String eventGroup = ticketData.eventGroup.toString().toLowerCase();
  //           //       return eventGroup.contains(eventGroupName.toLowerCase()) || ticketData.subcall == "Data;ATM Transacting;";                }
  //           //   }).toList());
  //           //   print("CashOthertCount${fltData.length}");
  //           //   if (filterFlagTicketList.isEmpty) {
  //           //     filterFlagTicketList
  //           //         .add(FlagticketDatum(date: flaggedData.date, data: fltData));
  //           //   }
  //           //   else if( filterFlagTicketList.where((e)=>e.date != flaggedData.date).isNotEmpty){
  //           //     if(fltData.isNotEmpty){
  //           //       filterFlagTicketList
  //           //           .add(FlagticketDatum(date: flaggedData.date, data: fltData));
  //           //     }
  //           //   }
  //           //   // else if(filterOtherTicketList
  //           //   //     .where((e) => e.date != otherData.date)
  //           //   //     .isNotEmpty){
  //           //   //   if(filterOtherTicketList.where((e) => e.data == otherData.data).isNotEmpty){
  //           //   //     filterOtherTicketList
  //           //   //         .add(OtherticketDatum(date: otherData.date, data: [data]));
  //           //   //   }
  //           //   //
  //           //   // }
  //           //   else {
  //           //     filterFlagTicketList
  //           //         .where((e) => e.date == flaggedData.date)
  //           //         .first
  //           //         .data
  //           //         .addAll(fltData);
  //           //   }
  //           // });
  //         }
  //       }
  //     }
  //
  //     print("FilleterFlagg11 ${filterFlagTicketList.length}");
  //     print("FilleterOther 11${filterOtherTicketList.length}");
  //
  //
  //   }
  // }

//   void getTicketCount(List<FlagticketDatum> flagDataList,
//       List<OtherticketDatum> otherDataList) {
//     childTableList = [];
//     int totalCount = 0;
//     int cashCount = 0;
//     int communicationCount = 0;
//     int hardwareFaultCount = 0;
//     int superVisoryCount = 0;
//     int othersCount = 0;
// //    totalCount = ((flagDataList.length ?? 0)+(otherDataList.length??0));
//     print(totalCount);
//     for (var allflagged in flagDataList) {
//       for (var data in allflagged.data) {
//         if (data.eventGroup.toString().toLowerCase() == "cash" && data.subcall != "Data;ATM Transacting;") {
//           cashCount++;
//         } else if (data.eventGroup.toString().toLowerCase() == 'communication' && data.subcall != 'Data;ATM Transacting;') {
//           communicationCount++;
//         } else if (data.eventGroup.toString().toLowerCase() == 'hardware fault' && data.subcall != 'Data;ATM Transacting;') {
//           hardwareFaultCount++;
//         } else if (data.eventGroup.toString().toLowerCase() == 'supervisory' && data.subcall != 'Data;ATM Transacting;') {
//           superVisoryCount++;
//         } else if (data.eventGroup.toString().toLowerCase() == 'others' || data.subcall == 'Data;ATM Transacting;') {
//           othersCount++;
//         }
//         totalCount++;
//       }
//     }
//
//     for (var otherTickets in otherDataList) {
//       for (var data in otherTickets.data) {
//         if (data.eventGroup.toString().toLowerCase() == "cash" &&
//             data.subcall != "Data;ATM Transacting;") {
//           cashCount++;
//         } else if (data.eventGroup.toString().toLowerCase() ==
//                 'communication' &&
//             data.subcall != 'Data;ATM Transacting;') {
//           communicationCount++;
//         } else if (data.eventGroup.toString().toLowerCase() ==
//                 'hardware fault' &&
//             data.subcall != 'Data;ATM Transacting;') {
//           hardwareFaultCount++;
//         } else if (data.eventGroup.toString().toLowerCase() == 'supervisory' &&
//             data.subcall != 'Data;ATM Transacting;') {
//           superVisoryCount++;
//         } else if (data.eventGroup.toString().toLowerCase() == 'others' ||
//             data.subcall == 'Data;ATM Transacting;') {
//           othersCount++;
//         }
//         totalCount++;
//       }
//     }
//
//     childTableList.add(ParentTabModel(
//         title: "Total Ticket", count: totalCount, value: "total"));
//     childTableList
//         .add(ParentTabModel(title: "Cash", count: cashCount, value: "cash"));
//     childTableList.add(ParentTabModel(
//         title: "Communication",
//         count: communicationCount,
//         value: "communication"));
//     childTableList.add(ParentTabModel(
//         title: "Hardware Fault",
//         count: hardwareFaultCount,
//         value: "hardware fault"));
//     childTableList.add(ParentTabModel(
//         title: "Supervisory", count: superVisoryCount, value: "supervisory"));
//     childTableList.add(
//         ParentTabModel(title: "Others", count: othersCount, value: "others"));
//
//     eventGroupFilterTickets(
//         eventGroupName: 'total',allFlaggedData:flagDataList,allOtherData: otherDataList );
//
//     print("Child count${totalCount}");
//
//
//     // print("Others12-------->$othersCount");
//     // ticketCountList[0] = totalCount;
//     // ticketCountList[1] = cashCount;
//     // ticketCountList[2] = communicationCount;
//     // ticketCountList[3] = hardwareFaultCount;
//     // ticketCountList[4] = superVisoryCount;
//     // ticketCountList[5] = othersCount;
//     // print("Others-------->$othersCount");
//   }

  // ticketIndexValidator(int index){
  //   if(index == 0){
  //     getTicketCount(allTicketList);
  //   }else if(index == 1){
  //     getTicketCount(openTicketList);
  //   }else if(index == 2){
  //     getTicketCount(timeOutTicketList);
  //   }else if(index == 3){
  //     getTicketCount(updatedTicketsList);
  //   }
  // }

  void updateColor(int index) {
    // setState(() {
    //   // Update the selected index
    //   selectedParentTab = index;
    //
    //   // Update the colors of all widgets based on the selected index
    //   for (int i = 0; i < ticketCategoryBgColors.length; i++) {
    //     ticketCategoryBgColors[i] =
    //         (i == selectedParentTab) ? Colors.red : Colors.white;
    //     ticketCategoryTextColors[i] =
    //         (i == selectedParentTab) ? Colors.white : Colors.black;
    //   }
    // });
  }

  String getCeNameFromUserName(String name) {
    String ceUserName = name.replaceAll(".", " ");
    String result = ceUserName.toPascalCase;
    return result;
  }

  Widget filterTickets() {
    return Container(
      child: Row(
        children: [filterTicketTile()],
      ),
    );
  }

  Widget filterTicketTile() {
    return Container();
  }

  // Widget customDD(){
  //   return Container(
  //     width: MediaQuery.of(context).size.width/1,
  //     height: 100,
  //     padding:const EdgeInsets.all(20),
  //     child: DropDownMultiSelect(
  //       decoration: InputDecoration(
  //         fillColor: Theme.of(context).colorScheme.onPrimary,
  //         focusColor: Theme.of(context).colorScheme.onPrimary,
  //         enabledBorder:  const OutlineInputBorder(
  //             borderRadius: BorderRadius.all(Radius.circular(4)),
  //             borderSide: BorderSide(
  //                 color: Colors.grey,
  //                 width: 1.5
  //             )),
  //         focusedBorder: const OutlineInputBorder(
  //             borderRadius: BorderRadius.all(Radius.circular(4)),
  //             borderSide: BorderSide(
  //               color:Colors.blue,
  //               width: 1.5,
  //             )),
  //       ),
  //       options: _items,
  //       selectedValues: _selectedItems,
  //       onChanged: (List<String> value) {
  //         //   value = selectedCheckBoxValue;
  //         print("${_selectedItems}");
  //
  //       },
  //       whenEmpty: 'Select Location',
  //     ),
  //   );
  // }

  Widget buildDropdownWithCheckboxes(List<String> items, List<String> selectedItems) {
    return Container(
      width: 100,
      padding: EdgeInsets.symmetric(horizontal: 16.0),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(4.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: null, // Initially no item selected
              hint: Text('Select items'),
              onChanged: (String? data) {},
              isExpanded: true,
              items: items.map((String item) {
                //log(_selectedItems.contains(item),)
                bool isChecked = selectedItems.contains(item);
                return DropdownMenuItem<String>(
                  value: item,
                  child: CheckboxListTile(
                    value: isChecked,
                    title: Text(item),
                    onChanged: (bool? selected) {
                      setState(() {
                        if (selected ?? false) {
                          _selectedItems.add(item);
                        } else {
                          _selectedItems.remove(item);
                        }
                      });
                    },
                  ),
                );
              }).toList(),
              // Allow dropdown to close on item tap
              onTap: () => FocusScope.of(context).unfocus(),
            ),
          ),
        ],
      ),
    );
  }
}

class TopBorderClipper extends CustomClipper<Path> {
  final double cutSize; // Adjust this value to control the size of the cut-out portion

  TopBorderClipper(this.cutSize);

  @override
  Path getClip(Size size) {
    Path path = Path()
      ..moveTo(0, cutSize) // Start path from the top-left corner excluding the cut-out portion
      ..lineTo(cutSize, size.width) // Draw a line along the top border
      ..lineTo(size.width, size.height) // Draw a line along the right border
      ..lineTo(0, size.height) // Draw a line along the bottom border
      ..close(); // Close the path

    return path;
  }

  @override
  bool shouldReclip(TopBorderClipper oldClipper) => oldClipper.cutSize != cutSize;
}
