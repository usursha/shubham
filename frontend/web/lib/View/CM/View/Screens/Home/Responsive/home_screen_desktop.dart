import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
//import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/Common_Widgets/single_value_slider.dart';
import 'package:ops360/Common_Widgets/table_component.dart';
import 'package:ops360/Utils/Constants/colors.dart';
import 'package:ops360/Utils/Constants/size.dart';
import 'package:ops360/View/CM/View/Screens/CE_Details/ce_details_screen.dart';
import 'package:ops360/View/CM/View/Screens/Home/models/sampati_date.dart';
import 'package:ops360/View/CM/View/Screens/flagged_ticket/flagged_ticket_screen.dart';
import 'package:ops360/app/feature/my_scorecard/presentation/widgets/scorecard_filter.dart';
import 'package:ops360/app/feature/leader_board/presentation/pages/leader_board.dart';
import 'package:ops360/models/get_all_flagged_ticket.dart';
import 'package:ops360/models/raised_ticket.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';

import '../../../../../../Data/Local/shared_preference.dart';
import '../../../../../../Data/Remote/Network/retrofit/api_calls.dart';
import '../../../../../../Utils/Constants/constants.dart';
import '../../../../../../Utils/utils.dart';
import '../../../../../../app/feature/dashbboard/presentation/pages/dashboard_page.dart';
import '../../../../../../models/current_active_uptime.dart';
import '../../../../../../models/dashboard_status_model.dart';
import '../../../../../../models/graph_active_machines_model.dart';
import '../../../../../../models/no_of_ce_model.dart';
import '../../../../model/transaction_vs_trend_model.dart';
import '../../../../riverpod_controllers.dart';
import '../Widget/Charts_Card_Widgets/current_uptime_widget.dart';
import '../Widget/Charts_Card_Widgets/machines_widget.dart';
import '../Widget/Charts_Card_Widgets/numbers_ce_widget.dart';
import '../Widget/Charts_Card_Widgets/ticket_raised_widget.dart';
import '../Widget/ticket_for_cm_approval_screen.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  String cesFirstName = "";
  String lastUpadatedTime = "";
  String lastUpadatedDate = "";
  String lastUpdateMTDDateTime = "";
  List raisedTickets = [];
  int flagStatus = 0;
  var showProgress = true;
  var showChartsProgress = true;
  var cmSynopsisProgress = true;

  AllFlaggedTickeModel? _allFlaggedTickeModel;

  Map<String, dynamic> activeMachineJsonData = {};
  var activeMachineProgress = true;
  var upAtmCount = 0;
  var downAtmCount = 0;
  final DateTimeFormatter<DateTime> dateTimeFormatter = DateTimeFormatter();
  Timer? _timer;
  bool _isTimerRunning = false;

  ///CurrentActiveMachine
  String lastUpdated = " ";
  double? currentUpTime;
  int? atmCountCurrentActiveMachine;
  var currentUpTimeLoader = true;
  Map<String, dynamic> currentUpTimeJsonData = {};

  ///No Of Ce
  String? activeCesApiData;
  String? inActiveCesApiData;
  var noOfCeLoader = true;
  Map<String, dynamic> numberOfCesJsonData = {};

  int? breakDownData;
  int? serviceData;
  int? updatedData;
  var ticketRaisedLoader = true;
  var fetchDashBoardStatusLoader = true;
  Map<String, dynamic> ticketRaisedJsonData = {};
  SampatiDate? sampattiDate;
  ValueNotifier<bool> _isTransactionTrendLoaded = ValueNotifier(false);
  ValueNotifier<bool> _isUserIdLoaded = ValueNotifier(false);
  ValueNotifier<List<TransactionVsTrendResponse>?> _transactionList =
      ValueNotifier(null);
  ValueNotifier<bool> _isDateLoaded = ValueNotifier(false);

  ///ScrollController for homePage
  ScrollController _scrollController =
      ScrollController(initialScrollOffset: -1, keepScrollOffset: true);
  ScrollController _tableScrollController =
  ScrollController(initialScrollOffset: -1, keepScrollOffset: true);

  bool _isAtTop = true;
  @override
  void initState() {
    _tableScrollController.addListener(() {
      setState(() {
        _isAtTop = _tableScrollController.offset == 0;
      });
    });
    getSampatiTrasactionDate();
    getCurrentUpTime();
    getNumberOfCes();
    getRaisedTicketCount();
    getCMSynopsisData();
    getActiveMachine();
    getTickets();
    initData();
    getUpdatedTime();
    transactionTrendDetails();

    _startTimer();
    _scrollController.addListener(_onScroll);
    //getData();
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   // executes after build
    //   Future.delayed(Duration(minutes: 1), () {
    //     getData();
    //   });
    // });
    //getData();
    super.initState();
  }

  getTickets() async {
    final raisedTicketsTemp = await RaisedTicket.apiCall();
    print("raisedTicketsTemp: $raisedTicketsTemp");
    if (raisedTicketsTemp == null) {
      Fluttertoast.showToast(msg: 'Something went wrong');
      return;
    }
    List raisedTickets = [];

    if (raisedTicketsTemp.isNotEmpty) {
      raisedTickets = jsonDecode(raisedTicketsTemp);
      ref.watch(raisedTicketsController).raisedTickets = raisedTickets;
      ref.watch(raisedTicketsController).notifyListeners();
    }
  }

  transactionTrendDetails() async {
    try {
      _isTransactionTrendLoaded.value = true;

      _isUserIdLoaded.value = true;

      final SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString(UserDetails.userName);

      _isUserIdLoaded.value = false;

      if (_isUserIdLoaded.value == false) {
        Map<String, String> requestBody = {"userId": userId!};

        String? responseData = await BreakDownTicketData.transactionTarget(
            requestBody: requestBody);

        if (responseData == null) {
          //Fluttertoast.showToast(msg: 'Something went wrong');
          return;
        }

        print("responseData ticket details ${responseData}");

        _transactionList.value =
            transactionVsTrendResponseFromJson(responseData);

        _isTransactionTrendLoaded.value = false;
      }
    } catch (e) {
      print("transaction error${e.toString()}");
      _isTransactionTrendLoaded.value = false;
      setState(() {});
    }
  }

  getActiveMachine() async {
    ///
    final getActiveMachine = await GetDashBoardData.getActiveMachineApiCall();
    print("getActiveMachine >>>>>>>>>>>>>>>>>>: $getActiveMachine");
    if (getActiveMachine == null) {
      Fluttertoast.showToast(msg: 'Something went wrong');
      return;
    }

    if (getActiveMachine != null) {
      activeMachineJsonData = json.decode(getActiveMachine);
      final atmStatus = AtmStatus.fromJson(activeMachineJsonData);
      upAtmCount = atmStatus.upAtmCount ?? 0;
      downAtmCount = atmStatus.downAtmCount ?? 0;
    }

    activeMachineProgress = false;
    setState(() {});
  }

  getCurrentUpTime() async {
    ///
    final getCurrentUpTime = await GetDashBoardData.getCurrentUpTimeApiCall();
    print("getCurrentUpTimeData >>>>>>>>>>>>>>>>>>: $getCurrentUpTime");
    if (getCurrentUpTime == null) {
      Fluttertoast.showToast(msg: 'Something went wrong');
      return;
    }

    if (getCurrentUpTime != null) {
      currentUpTimeJsonData = json.decode(getCurrentUpTime);
      final atmStatus = CurrentUptime.fromJson(currentUpTimeJsonData);
      // DateTime parsedDate = DateTime.parse(atmStatus.timeStamp!?? "");
      // lastUpdated = DateFormat("dd MMMM yyyy, HH:mm:ss").format(parsedDate) ?? "";
      lastUpdated = atmStatus.timeStamp!;
      currentUpTime = double.parse(atmStatus.upTime?.replaceAll('%', '') ?? "");
      atmCountCurrentActiveMachine = atmStatus.atmCount ?? 0;
    }

    currentUpTimeLoader = false;
    if(mounted)
    setState(() {});
  }

  getSampatiTrasactionDate() async {
    ///
    ///
    _isDateLoaded.value = true;
    final getDate = await GetDashBoardData.getSamptiTransactionDate();
    print("getSampatiTrasactionDate >>>>>>>>>>>>>>>>>>: $getDate");
    if (getDate.isEmpty) {
      Fluttertoast.showToast(msg: 'Something went wrong');
      return;
    }

    sampattiDate = SampatiDate.fromJson(getDate);
    _isDateLoaded.value = false;
    setState(() {});
  }

  getNumberOfCes() async {
    ///
    final getNumberOfCes = await GetDashBoardData.getNoOfCesTimeApiCall();
    print("getNumberOfCes >>>>>>>>>>>>>>>>>>: $getNumberOfCes");
    if (getNumberOfCes == null) {
      Fluttertoast.showToast(msg: 'Something went wrong');
      return;
    }

    if (getNumberOfCes != null) {
      numberOfCesJsonData = json.decode(getNumberOfCes);
      final npOfCes =
          NumberOfCesModel.fromJson(numberOfCesJsonData['numberOfCeDto']);
      activeCesApiData = npOfCes.activeCe ?? "";
      inActiveCesApiData = npOfCes.inactiveCe ?? "";
    }
    noOfCeLoader = false;
    setState(() {});
  }

  void _startTimer() {
    // Start the interval
    _isTimerRunning = true;
    _timer = Timer.periodic(const Duration(minutes: 5), (timer) {
      fetchDashBoardStatus();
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

  @override
  void dispose() {
    _timer?.cancel();
    _scrollController.dispose();
    print('Disposed Timer >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>');
    super.dispose();
  }

  saveCeNameList(List<String> ceDataList) async {
    log("ceDataList12${ceDataList.length}");
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList("ceList", ceDataList ?? []);
    var data = prefs.getStringList("ceList");
    print("dataList Pref $data");
  }

  // getDashBoardDetails() async {
  //   final SharedPreferences prefs = await SharedPreferences.getInstance();
  //   String dateTime = dateTimeFormatter.getCurrentDateTime();
  //   // Use dateTime as needed, for example, print it
  //   prefs.setString('last_updated_at', dateTime);
  //   print('last updated Date is : >>>>>>>>>>>>>>>>>>>>>>>> $dateTime');
  //   //Fetching Dashboard data
  //   final dashBoardDetails = await GetDashBoardData.apiCall();
  //   if (dashBoardDetails == null) {
  //     Fluttertoast.showToast(msg: 'Something went wrong');
  //     return;
  //   }
  //   print("dashBoardDetails $dashBoardDetails");
  //   ref.read(dashboardDetailsController).DashboardDetails = dashBoardDetails;
  //   ref.read(dashboardDetailsController).isLoader = false;
  //  ref.read(dashboardDetailsController).notifyListeners();
  //
  // }

  getRaisedTicketCount() async {
    final dashBoardRaisedTicketCount = await CmDashBoardCount.apiCall();
    if (dashBoardRaisedTicketCount == null) {
      Fluttertoast.showToast(msg: 'Something went wrong');
      // log('dashBoardRaisedTicketCount --------------> $dashBoardRaisedTicketCount\n');
      return;
    }

    if (dashBoardRaisedTicketCount != null) {
      ticketRaisedJsonData = json.decode(dashBoardRaisedTicketCount);
      final atmStatus = RaisedTicketData.fromJson(ticketRaisedJsonData);
      breakDownData = atmStatus.breakdown ?? 0;
      serviceData = atmStatus.service ?? 0;
      updatedData = atmStatus.updated ?? 0;
    }

    ticketRaisedLoader = false;
    setState(() {});

    // log('dashBoardRaisedTicketCount --------------> $dashBoardRaisedTicketCount');
  }

  getCMSynopsisData() async {
    final getCmSynopsisDetails =
        await GetDashBoardData.getCmSynopsisDetailsApiCall();
    if (getCmSynopsisDetails == null) {
      Fluttertoast.showToast(msg: 'Something went wrong');
      return;
    }
    ref.read(flagStatusController).CmSynopsisList.clear();
    ref.watch(flagStatusController).isLoader = true;
    ref.read(flagStatusController).notifyListeners();

    if (getCmSynopsisDetails.isNotEmpty) {
      final data = jsonDecode(getCmSynopsisDetails);

      List cmsynopsisList = [];
      cmsynopsisList = data;
      ref.watch(flagStatusController).CmSynopsisList = cmsynopsisList;
      ref.watch(flagStatusController).isLoader = false;

      ref.read(flagStatusController).notifyListeners();
      setState(() {
        List<String> ceDataList = getCeList(cmsynopsisList);
        saveCeNameList(ceDataList);
      });
    }
  }

  Map<String, List<int>> listMap = {
    "/dashboard-portal/currentUptime": [],
    "/dashboard-portal/numberOfCes": [],
    "/cm-dashboard/counts": [],
    "/cm-dashboard/getCmSynopsisDetails": [],
    "/dashboard-portal/activeMachine": [],
    "/task/list/ce": [],
    "/ticket/get_trans_target": [],
    "/sampatti/get-transaction-last-updated-date-time": []
  };

  void clearAllValues() {
    listMap.forEach((key, value) {
      value.clear(); // Clear each list associated with the keys
    });
  }

  callDashBoardApis() {
    listMap.forEach((k, v) {
      if (v.contains(1)) {}
    });
  }

  fetchDashBoardStatus() async {
    final dashBoardRaisedTicketCount =
        await GetDashBoardData.fetchDashBoardStatus();
    if (dashBoardRaisedTicketCount == null) {
      Fluttertoast.showToast(msg: 'Something went wrong');
      // log('dashBoardRaisedTicketCount --------------> $dashBoardRaisedTicketCount\n');
      return;
    }
    debugPrint("fetch status data ${dashBoardRaisedTicketCount}");

    if (dashBoardRaisedTicketCount != null) {
      //     ticketRaisedJsonData = json.decode(dashBoardRaisedTicketCount);
      List<DashboardStatusModel> _dashboardStatus =
          dashboardStatusModelFromJson(dashBoardRaisedTicketCount);

      _dashboardStatus.forEach((e) {
        listMap[e.apiUrl]?.add(e.status!);
      });

      debugPrint("successfully fetched");
      //listMap.c;
    }

    fetchDashBoardStatusLoader = false;
    setState(() {});

    // log('dashBoardRaisedTicketCount --------------> $dashBoardRaisedTicketCount');
  }

  onRefreshButtonTap() {
    listMap.forEach((k, v) {
      if (v.contains(1)) {
        getDataFromKey(k);
      }
    });
    listMap.forEach((k, v) => v.clear());
  }

  getDataFromKey(String data) {
    switch (data) {
      case "/dashboard-portal/currentUptime":
        getCurrentUpTime();
      case "/dashboard-portal/numberOfCes":
        getNumberOfCes();
      case "/cm-dashboard/counts":
        getRaisedTicketCount();
      case "/cm-dashboard/getCmSynopsisDetails":
        getCMSynopsisData();
      case "/dashboard-portal/activeMachine":
        getActiveMachine();
      case "/task/list/ce":
        getTickets();
      case "/ticket/get_trans_target":
        transactionTrendDetails();
      case "/sampatti/get-transaction-last-updated-date-time":
        getSampatiTrasactionDate();
      default:
        null;
    }
  }

  List<String> getCeList(List cynopsisDataList) {
    List<String> dataList = [];
    for (var i in cynopsisDataList) {
      dataList.add(i['ceUserName']);
    }
    return dataList;
  }

  // getData() {
  //   final dashBoardDetailsMain =
  //       ref.watch(dashboardDetailsController).DashboardDetails;
  //
  //   final cmsynopsisListMain =
  //       ref.watch(dashboardCMSynController).dashboardCMSynopsisDetails;
  //   print("cmsynopsisListMain: $cmsynopsisListMain");
  //
  //   if (dashBoardDetailsMain.isEmpty) {
  //   } else {
  //     /*setState(() {
  //       final dashBoardDetails = jsonDecode(dashBoardDetailsMain);
  //       // cmsynopsisList = dashBoardDetails['cmsynopsis'];
  //       // print('cmsynopsisList  ------> $cmsynopsisList');
  //     });*/
  //   }
  //   // if (cmsynopsisListMain.isNotEmpty) {
  //   //   final data = jsonDecode(cmsynopsisListMain);
  //   //
  //   //   List cmsynopsisList = [];
  //   //   cmsynopsisList = data;
  //   //   ref.watch(flagStatusController).CmSynopsisList = cmsynopsisList;
  //   //   ref.watch(flagStatusController).isLoader = false;
  //   //
  //   //   ref.watch(flagStatusController).notifyListeners();
  //   // }
  //   showProgress = false;
  //   cmSynopsisProgress = false;
  //   //setState(() {});
  // }

  @override
  Widget build(BuildContext context) {
    return ResponsiveSizer(
        context: context,
        builder: (c, s, t) {
          return RawScrollbar(
            thumbVisibility: true,
            controller: _scrollController,
            thumbColor: Colors.grey[800],
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const SizedBox(
                      height: 23,
                    ),
                    titleWidget(),
                    //--------->commenting messageWidget code suggested by Mahesh sir for temporary
                    //--------->As we got work through by Poonam(Ravi sir,Sivani, Pratik, Shubham, Antrush) UnCommenting messageWidget again.
                    const SizedBox(
                      height: 12,
                    ),
                    messageWidget(),
                    const SizedBox(
                      height: 12,
                    ),
                    chartsWidgets(),
                    const SizedBox(
                      height: 20,
                    ),
                    InkWell(
                      onTap: (){
                        Navigator.of(context).push(MaterialPageRoute(
                                  builder: (context) =>
                                      DashboardPage()));
                      },
                      child:
                      Text('CM Synopsis',
                          textAlign: TextAlign.center,
                          style: TextStyleWrapper.textStyle600(
                              fontSize: 20.px,
                              color: ColorWrapper.onLayerPrimary)),
                    ),
                    // const SizedBox(
                    //   height: 2,
                    // ),
                    // Text(
                    //   '',
                    //   textAlign: TextAlign.center,
                    //   style: GoogleFonts.lato(
                    //     textStyle: const TextStyle(
                    //       fontSize: 15,
                    //       fontWeight: AppSize.fw400,
                    //       color: Color(0XFF737373),
                    //     ),
                    //   ),
                    // ),
                    const SizedBox(
                      height: 4,
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                            "Detailed summary of today's tasks for the assigned Channel Executives.",
                            style: TextStyleWrapper.textStyle400(
                                fontSize: 15.px,
                                letterSpacing: -0.4.px,
                                color: ColorWrapper.greyColorLight)),
                        ValueListenableBuilder(
                            valueListenable: _isDateLoaded,
                            builder: (context, isDateLoadedValue, widget) {
                              return isDateLoadedValue
                                  ? SmallCircularLoader()
                                  : Row(
                                      children: [
                                        Text("Sampati Last Txn. Updated @",
                                            style:
                                                TextStyleWrapper.textStyle400(
                                                    fontSize: 13.px,
                                                    letterSpacing: -0.4.px,
                                                    color: ColorWrapper
                                                        .greyColorLight)),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              right: 10.0),
                                          child: Text(
                                              sampattiDate?.dateTime
                                                      .split(',')
                                                      .firstOrNull ??
                                                  'NA',
                                              style:
                                                  TextStyleWrapper.textStyle400(
                                                      fontSize: 13.px,
                                                      letterSpacing: -0.4.px,
                                                      color: ColorWrapper
                                                          .primaryColor)),
                                        ),
                                      ],
                                    );
                            }),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    getListOfCmSynopsis(),
                    const SizedBox(
                      height: 20,
                    ),
                    getBottomWidget(),
                    const SizedBox(
                      height: 20,
                    ),
                  ],
                ),
              ),
            ),
          );
        });
  }

  Widget titleWidget() {
    return Row(children: [
      Expanded(
          child: Row(
        children: [
          Text(
            "Welcome back, ",
            style: GoogleFonts.lato(
              textStyle: const TextStyle(
                  fontSize: 17,
                  fontWeight: AppSize.fw400,
                  color: AppColor.blackColor,
                  letterSpacing: -0.4),
            ),
          ),
          Text(
            "${cesFirstName}",
            style: GoogleFonts.lato(
              textStyle: const TextStyle(
                  fontSize: 17,
                  fontWeight: AppSize.fw600,
                  color: AppColor.redColor,
                  letterSpacing: -0.4),
            ),
          ),
        ],
      )),
      //--------->Commenting widgets as mahesh sir and ravi sir suggested once API available update here.
      // Row(
      //   mainAxisSize: MainAxisSize.min,
      //   children: [
      //     ElevatedButton(
      //         onPressed: () {
      //           if (!_isTimerRunning) {
      //             _startTimer();
      //           } else {
      //             _stopTimer();
      //           }
      //         },
      //         child: Text(
      //           _isTimerRunning
      //               ? "Disable Auto Refresh"
      //               : "Enable Auto Refresh",
      //           style: GoogleFonts.lato(
      //             textStyle: TextStyle(
      //               fontSize: 13,
      //               fontWeight: AppSize.fw400,
      //               color: _isTimerRunning ? AppColor.redColor : Colors.green,
      //             ),
      //           ),
      //         )),
      //     SizedBox(
      //       width: 20,
      //     ),
      //     Text(
      //       "Last Updated @ ",
      //       style: GoogleFonts.lato(
      //         textStyle: const TextStyle(
      //             fontSize: 13,
      //             fontWeight: AppSize.fw400,
      //             color: AppColor.blackColor,
      //             letterSpacing: -0.4),
      //       ),
      //     ),
      //     Padding(
      //       padding: const EdgeInsets.only(right:10.0),
      //       child: Text(
      //         "$lastUpadatedTime",
      //         style: GoogleFonts.lato(
      //           textStyle: const TextStyle(
      //               fontSize: 13,
      //               fontWeight: AppSize.fw400,
      //               color: AppColor.redColor,
      //               letterSpacing: -0.4),
      //         ),
      //       ),
      //     ),
      //   ],
      // )
    ]);
  }



  Widget messageWidget() {
    raisedTickets = ref.watch(raisedTicketsController).raisedTickets;
    debugPrint(
        "before raisedTickets    ${raisedTickets.length}    a raisedTickets");
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(children: [
        for (int i = 0; i < raisedTickets.length; i++)
          if ((raisedTickets[i]['status'] ?? "").toString() == 'OPEN')
            Row(
              children: [
                Container(
                  width: 500,
                  // child: getCustomeListTile(
                  //
                  //     firstName: "${raisedTickets[i]['createdBy'] ?? "N/A"}",
                  //     "${raisedTickets[i]['comment'] ?? "N/A"}",
                  //     "${raisedTickets[i]['createdBy'] ?? "N/A"} @ ${raisedTickets[i]['createdDate'] ?? 'N/A'} | ${raisedTickets[i]['atmId'] ?? "N/A"} ",
                  //     () {
                  //   Navigator.of(context).push(MaterialPageRoute(
                  //       builder: (context) =>
                  //           TicketForCmApprovalScreen(raisedTickets[i])));
                  // }),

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
                    child: ListTile(
                      leading: Container(
                        //margin: EdgeInsets.only(top: 2,bottom: 2),
                        width: 50,
                        height: 50,
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(40)),
                          color: Color(0XFFB3C5D6),
                        ),
                        child: Center(
                          child: Text(
                            (raisedTickets[i]['username'] ?? "NA").isNotEmpty &&
                                    (raisedTickets[i]['username'] ?? "NA") !=
                                        "NA"
                                ? (raisedTickets[i]['username'] ?? "NA")[0]
                                    .toUpperCase()
                                : "NA",
                            style: GoogleFonts.lato(
                              textStyle: const TextStyle(
                                fontSize: 16,
                                fontWeight: AppSize.fw800,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                      trailing: InkWell(
                        onTap: () {
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) =>
                                  TicketForCmApprovalScreen()));
                        },
                        child: const Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: AppColor.redColor,
                        ),
                      ),
                      title: Text(
                        "${raisedTickets[i]['reason'] ?? "NA"}",
                        style: GoogleFonts.lato(
                          textStyle: const TextStyle(
                            fontSize: 16,
                            fontWeight: AppSize.fw600,
                            letterSpacing: -0.4,
                            color: AppColor.blackColor,
                          ),
                        ),
                      ),
                      subtitle: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                                text:
                                    'Created by ${raisedTickets[i]['username'] ?? "NA"} @ '),
                            TextSpan(
                              text:
                                  '${raisedTickets[i]['createdDate'] ?? 'NA'}',
                              style: GoogleFonts.lato(
                                textStyle: const TextStyle(
                                  fontSize: 13,
                                  letterSpacing: -0.4,
                                  fontWeight: AppSize.fw400,
                                  color: ColorWrapper
                                      .primaryColor, // Make this text red
                                ),
                              ),
                            ),
                            TextSpan(
                              text: ' | ${raisedTickets[i]['atmId'] ?? "NA"}',
                              style: GoogleFonts.lato(
                                textStyle: const TextStyle(
                                  fontSize: 13,
                                  letterSpacing: -0.4,
                                  fontWeight: AppSize.fw400,
                                  color: AppColor.greySubtitleColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      contentPadding: const EdgeInsets.only(
                          left: 15, right: 15, top: 5, bottom: 5),
                    ),
                  ),
                ),
                const SizedBox(
                  width: 20,
                ),
              ],
            ),
      ]),
    );
  }

  Widget getCustomeListTile(String title, String subtitle, Function()? onTap,
      {required String firstName}) {
    var fm = firstName != null && firstName.isNotEmpty
        ? firstName.substring(0, 1).toUpperCase()
        : " ";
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
      child: ListTile(
        onTap: onTap,
        leading: Container(
          width: 50,
          height: 50,
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(40)),
            color: Color(0XFFB3C5D6),
          ),
          child: Center(
            child: Text(
              fm,
              style: GoogleFonts.lato(
                textStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: AppSize.fw800,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
        trailing: InkWell(
          onTap: onTap,
          child: const Icon(
            Icons.arrow_forward_ios_rounded,
            color: AppColor.redColor,
          ),
        ),
        contentPadding:
            const EdgeInsets.only(left: 15, right: 15, top: 5, bottom: 5),
        title: Text(
          title,
          style: GoogleFonts.lato(
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: AppSize.fw600,
              color: AppColor.blackColor,
            ),
          ),
        ),
        subtitle: Text(
          subtitle,
          style: GoogleFonts.lato(
            textStyle: const TextStyle(
              fontSize: 13,
              fontWeight: AppSize.fw400,
              color: AppColor.greySubtitleColor,
            ),
          ),
        ),
      ),
    );
  }

  Widget chartsWidgets() {
    // final dashBoardDetails = ref.watch(dashBoardDetailsProvider).state;
    log("chartsWidgets11");
    int upAtmCnt = 0;
    int downAtmCnt = 0;

    if (!activeMachineProgress && activeMachineJsonData.isNotEmpty) {
      upAtmCnt = upAtmCount;
      downAtmCnt = downAtmCount;
    }
    // final dashBoardDetails =
    //     ref.watch(dashboardDetailsController).DashboardDetails;
    // String dashBoardDetailsMain = dashBoardDetails;
    //
    // final dashBoardRaisedTicketCount = ref
    //     .watch(dashboardRaisedTicketCountController)
    //     .dashboardRaisedTicketCounts;
    // String dashBoardRaisedTicketCountMain = dashBoardRaisedTicketCount;

    //for currentUptimeWidget
    double percentage = 0;
    String upTime = "";
    String? timeStamp = "";
    int atmCount = 0;

    //for TicketRaisedsWidget
    int breakDown = 0;
    int service = 0;
    int updated = 0;
    int activeCes = 0;
    int inActiveCes = 0;

    //for NumberOfCeWidget
    if (!noOfCeLoader) {
      activeCes = int.parse(activeCesApiData ?? "");
      inActiveCes = int.parse(inActiveCesApiData ?? "");
    }

    log("26----------------->>>>>>>>>>");

    log("21----------------->>>>>>>>>>");

    if (currentUpTimeLoader == false && currentUpTimeJsonData != null) {
      percentage = currentUpTime ?? 0;

      atmCount = atmCountCurrentActiveMachine ?? 0;
      log("23----------------->>>>>>>>>>");
    }
    if (lastUpdated == false && lastUpdated != null) {
      timeStamp = lastUpdated;
    }

    log("24----------------->>>>>>>>>>");

    lastUpadatedTime = _getCurrentTime();
    lastUpadatedDate = _getCurrentDate();
    lastUpdateMTDDateTime = _getLastUpdateDateTime();
    // if (dashBoardDetailsMain.isEmpty) {
    // } else {
    //   //converting onto Json Object
    //   final dashBoardDetails = jsonDecode(dashBoardDetailsMain);
    //   // print('dashBoardRaisedTicketCountJson -----> $dashBoardRaisedTicketCount');
    //   //--------------for currentUptimeWidget
    //   //double number = dashBoardDetails['currentUptime']['uptime'] ?? 0;
    //
    //   //---------------
    //   //-----------------
    //
    // }

    if (!ticketRaisedLoader) {
      breakDown = breakDownData ?? 0;
      service = serviceData ?? 0;
      updated = updatedData ?? 0;
      // total = dashBoardRaisedTicketCount['total'] ?? 0;
    }
    //log("breakDown $breakDown");

    // setState(() {
    showChartsProgress = false;
    // });
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Expanded(
          flex: 1,
          child: CurrentUpTimeWidget(
            percentage: percentage,
            upTime: lastUpdated!,
            atmCount: atmCount,
            isLoader: currentUpTimeLoader,
            isData: currentUpTimeJsonData.isEmpty,
          ),
        ),
        const SizedBox(
          width: 12,
        ),
        Expanded(
          flex: 1,
          child: MachinesWidget(
            upMachines: upAtmCnt,
            downMachines: downAtmCnt,
            isLoader: activeMachineProgress,
            isData: activeMachineJsonData.isEmpty,
          ),
        ),
        const SizedBox(
          width: 12,
        ),
        Expanded(
          flex: 1,
          child: TicketRaisedsWidget(
            breakDown: breakDown,
            service: service,
            updated: updated,
            isLoader: ticketRaisedLoader,
            isData: ticketRaisedJsonData.isEmpty,
          ),
        ), //need to update once APIs available
        const SizedBox(
          width: 12,
        ),
        Expanded(flex: 1, child: Container())
        // NumberOfCeWidget(
        //   isLoader: noOfCeLoader,
        //   active: activeCes,
        //   inactive: inActiveCes,
        //   isData: numberOfCesJsonData.isEmpty,
        // ),
      ],
    );
  }

  // Widget getListOfCmSynopsis() {
  //   return Container(
  //     width: 1252.px,
  //     decoration: BoxDecoration(
  //       color: Colors.white,
  //       boxShadow: [
  //         BoxShadow(
  //             color: Colors.black.withOpacity(0.1),
  //             blurRadius: 3.0,
  //             offset: const Offset(0.0, 1.0)),
  //       ],
  //       borderRadius: const BorderRadius.all(
  //         Radius.circular(8),
  //       ),
  //     ),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       mainAxisAlignment: MainAxisAlignment.start,
  //       children: [
  //         Container(
  //           decoration: BoxDecoration(
  //             borderRadius: BorderRadius.only(
  //               topLeft: Radius.circular(8.px),
  //               topRight: Radius.circular(8.px),
  //               // bottomLeft: Radius.circular(20),
  //               // bottomRight: Radius.circular(40),
  //             ),
  //             color: const Color(0XFFD9D9D9),
  //           ),
  //           child: IntrinsicHeight(
  //             child: Row(
  //               crossAxisAlignment: CrossAxisAlignment.center,
  //               mainAxisAlignment: MainAxisAlignment.center,
  //               children: [
  //                 // Expanded(flex: 1, child: Container(child: getHeaderText("Travel\nStatus"))),
  //                 Expanded(
  //                     child: Container(
  //                         width:11.px,
  //                         child: Padding(
  //                           padding: EdgeInsets.symmetric(horizontal: 10.px,vertical: 8),
  //                           child: getHeaderText("Down Tikcet\nETA Expired"),
  //                         ))),
  //                 VerticalDivider(
  //                   color: AppColor.whiteColor,
  //                   width: 0.5.px,
  //                 ),
  //                 Expanded(child: Container(
  //                     width: 90.px,
  //                     child: Padding(
  //                       padding: EdgeInsets.symmetric(horizontal: 10.px,vertical: 8),
  //                       child: getHeaderText("Uptime\nStatus"),
  //                     ))),
  //                 VerticalDivider(
  //                   color: AppColor.whiteColor,
  //                   width: 0.5.px,
  //                 ),
  //                 Expanded( child: Container(width: 90.px,
  //                     child: Padding(
  //                       padding: EdgeInsets.symmetric(horizontal: 10.px,vertical: 8),
  //                       child: getHeaderText("Need\nFollow Up"),
  //                     ))),
  //                 VerticalDivider(
  //                   color: AppColor.whiteColor,
  //                   width:0.5.px,
  //                 ),
  //                 Expanded(
  //                     child: Container(
  //                         width: 210.px,
  //                         child: Padding(
  //                           padding: EdgeInsets.symmetric(horizontal: 10.px,vertical: 8),
  //                           child: getHeaderText("Name of\nChannel Executive"),
  //                         ))),
  //                 VerticalDivider(
  //                   color: AppColor.whiteColor,
  //                   width: 0.5.px,
  //                 ),
  //                 Expanded(
  //                     child: Container(
  //                       width: 100.px,
  //                         child: Padding(
  //                           padding: EdgeInsets.symmetric(horizontal: 10.px,vertical: 8),
  //                           child: getHeaderText("MTD\nUptime"),
  //                         ))),
  //                 VerticalDivider(
  //                   color: AppColor.whiteColor,
  //                   width: 0.5.px,
  //                 ),
  //                 Expanded(
  //                     child: Container(
  //                         width: 108.px,
  //                         child: Padding(
  //                           padding: EdgeInsets.symmetric(horizontal: 10.px,vertical: 8.px),
  //                           child: getHeaderText("Sampatti\nTxn Vs Target"),
  //                         ))),
  //                 VerticalDivider(
  //                   color: AppColor.whiteColor,
  //                   width: 0.5.px,
  //                 ),
  //                 Expanded(
  //                     child: Container(
  //                       width: 150.px,
  //                         child: Padding(
  //                           padding: EdgeInsets.symmetric(horizontal: 10.px,vertical: 8.px),
  //                           child: getHeaderText("Down\nMachines"),
  //                         ))),
  //                 //Expanded(flex: 1, child: getHeaderText("Visit\nCompletion")),
  //
  //                 ///Temp Hide
  //                 /*Expanded(flex: 1, child: getHeaderText("Distance\nCovered")),*/
  //                 //Expanded(flex: 1, child: getHeaderText("Distance\nCovered")),
  //                 VerticalDivider(
  //                   color: AppColor.whiteColor,
  //                   width: 0.5.px,
  //                 ),
  //                 Expanded(
  //                     child: Container(
  //                       width: 70.px,
  //                         child: Padding(
  //                       padding: EdgeInsets.symmetric(horizontal: 10.px,vertical: 8.px),
  //                       child: getHeaderText(""),
  //                     ))),
  //               ],
  //             ),
  //           ),
  //         ),
  //         ref.watch(flagStatusController).isLoader
  //             ? Center(
  //                 child: Container(
  //                   height: 100,
  //                   alignment: Alignment.center,
  //                   child: SizedBox(
  //                       height: 35, child: CircularProgressIndicator()),
  //                 ),
  //               )
  //             : ref.watch(flagStatusController).CmSynopsisList.isEmpty
  //                 ? const Center(
  //                     child: Text("No Data Found..."),
  //                   )
  //                 : ListView.builder(
  //                     shrinkWrap: true,
  //                     itemCount:
  //                         ref.watch(flagStatusController).CmSynopsisList.length,
  //                     itemBuilder: (BuildContext context, int index) {
  //                       //ref.watch(flagStatusController).CmSynopsisList = cmsynopsisList;
  //                       ref.watch(flagStatusController).status = int.parse(ref
  //                           .watch(flagStatusController)
  //                           .CmSynopsisList[index]['flagStatus']);
  //                       return Container(
  //                         color: AppColor.whiteColor,
  //                         width: 1252.px,
  //                         child: Column(
  //                           crossAxisAlignment: CrossAxisAlignment.start,
  //                           mainAxisAlignment: MainAxisAlignment.center,
  //                           children: [
  //                             Padding(
  //                               padding: const EdgeInsets.only(
  //                                   left: 20, right: 10, top: 10, bottom: 10),
  //                               child: GestureDetector(
  //                                 onTap: () {
  //                                   onCeClicked(index);
  //                                 },
  //                                 child: IntrinsicHeight(
  //                                   child: Row(
  //                                     crossAxisAlignment:
  //                                         CrossAxisAlignment.center,
  //                                     mainAxisAlignment: MainAxisAlignment.center,
  //                                     children: [
  //                                       // Expanded(
  //                                       //     flex: 1,
  //                                       //     child: getSubHeaderColor(InkWell(
  //                                       //       onTap: () {
  //                                       //         onCeClicked(index);
  //                                       //       },
  //                                       //       child: Icon(Icons.circle,
  //                                       //           size: 14,
  //                                       //           color: Color(int.parse(ref
  //                                       //                   .watch(flagStatusController)
  //                                       //                   .CmSynopsisList[index]
  //                                       //               ['currentStatus']))
  //                                       //           // (cmsynopsisList[index]
  //                                       //           // ['currentStatus'] ??
  //                                       //           //     "")
  //                                       //           //     .toString()
  //                                       //           //     .isEmpty
  //                                       //           //     ? Colors.transparent
  //                                       //           //     : (cmsynopsisList[index][
  //                                       //           // 'currentStatus'] ??
  //                                       //           //     "") ==
  //                                       //           //     'Travel by bike'
  //                                       //           //     ? Colors.red
  //                                       //           //     : const Color(0XFFFFC000),
  //                                       //           ),
  //                                       //     ))),
  //                                       Expanded(
  //                                           child: Container(
  //                                             width:114.px,
  //                                             height: 44.px,
  //                                             child: Padding(
  //                                               padding: EdgeInsets.symmetric(vertical: 12.px,horizontal: 40.px),
  //                                               child: InkWell(
  //                                                 onTap: () {
  //                                                   onCeClicked(index);
  //                                                 },
  //                                                 child: getSubHeaderColor(ref
  //                                                                 .watch(
  //                                                                     flagStatusController)
  //                                                                 .CmSynopsisList[
  //                                                             index]['timeLaps'] ==
  //                                                         '1'
  //                                                     ? Stack(
  //                                                   clipBehavior: Clip.none,
  //
  //                                                   children: [
  //                                                     Center(
  //                                                       child: const Image(
  //                                                         width: 20,
  //                                                         height: 20,
  //                                                         image: Svg(
  //                                                             'assets/images/time_out_enable.svg'),
  //                                                       ),
  //                                                     )
  //                                                   ],
  //                                                 )
  //                                                     : const Image(
  //                                                       width: 20,
  //                                                       height: 20,
  //                                                       image: Svg(
  //                                                           'assets/images/time_out_disable.svg'),
  //                                                     )
  //                                                 ),
  //                                               ),
  //                                             ),
  //                                           )),
  //                                       VerticalDivider(
  //                                         color: AppColor.blackColor,
  //                                         width: 0.5.px,
  //                                       ),
  //                                       Expanded(
  //
  //                                           child: Container(
  //                                             width:90.px,
  //                                             child: Padding(
  //                                               padding: EdgeInsets.symmetric(vertical: 12.px,horizontal: 40.px),
  //                                               child: getSubHeaderColor(InkWell(
  //                                                   onTap: () {
  //                                                     onCeClicked(index);
  //                                                   },
  //                                                   child: uptimeStatusWidget(ref
  //                                                               .watch(
  //                                                                   flagStatusController)
  //                                                               .CmSynopsisList[index]
  //                                                           ['totalUptime'] ??
  //                                                       "NA"))),
  //                                             ),
  //                                           )),
  //
  //                                       Expanded(
  //                                           child: Container(
  //                                             width:90.px,
  //                                             child: Padding(
  //                                               padding: EdgeInsets.symmetric(vertical: 12.px,horizontal: 40.px),
  //                                               child: InkWell(
  //                                                   onTap: () async {
  //                                                     log('1 ${ref.watch(flagStatusController).status}');
  //                                                     ref
  //                                                         .watch(flagStatusController)
  //                                                         .status = (await FlagStatus
  //                                                             .updateFlagStatus(
  //                                                                 requestBody: {
  //                                                               "ceUserId": ref
  //                                                                       .watch(
  //                                                                           flagStatusController)
  //                                                                       .CmSynopsisList[index]
  //                                                                   [
  //                                                                   'channelExecutiveName'],
  //                                                               "flagStatus": int.parse(
  //                                                                   ref.watch(flagStatusController).CmSynopsisList[
  //                                                                                   index]
  //                                                                               [
  //                                                                               'flagStatus'] ==
  //                                                                           "1"
  //                                                                       ? "0"
  //                                                                       : "1")
  //                                                             })) ??
  //                                                         0;
  //                                                     log('2 ${ref.watch(flagStatusController).status}');
  //
  //                                                     ref
  //                                                         .watch(flagStatusController)
  //                                                         .updateStatus(index);
  //                                                     log('3 ${ref.watch(flagStatusController).status}');
  //                                                     //ref.watch(flagStatusController).CmSynopsisList[index][flagStatus]
  //                                                     log('testing ${ref.watch(flagStatusController).status}');
  //                                                   },
  //                                                   child: ref
  //                                                               .watch(
  //                                                                   flagStatusController)
  //                                                               .status ==
  //                                                           null
  //                                                       ? const SmallCircularLoader()
  //                                                       : (ref.watch(flagStatusController).CmSynopsisList[
  //                                                                           index][
  //                                                                       'flagStatus'] ??
  //                                                                   "") ==
  //                                                               "1"
  //                                                           ? getSubHeaderColor(
  //                                                               const Image(
  //                                                                   width: 20,
  //                                                                   height: 20,
  //                                                                   image: Svg(
  //                                                                       'assets/images/flag_red.svg')))
  //                                                           : SizedBox(
  //                                                               height: 20,
  //                                                               width: 20,
  //                                                             )
  //
  //                                                   // getSubHeaderColor(
  //                                                   //     (cmsynopsisList[index]
  //                                                   //     ['flagStatus'] ??
  //                                                   //         "")
  //                                                   //         .toString()
  //                                                   //         .isNotEmpty
  //                                                   //         ? const Image(
  //                                                   //       // width: 32,
  //                                                   //       // height: 32,
  //                                                   //       image: Svg(
  //                                                   //           'assets/images/flag_red.svg'),
  //                                                   //     )
  //                                                   //         : Icon(
  //                                                   //       Icons.circle,
  //                                                   //       size: 14,
  //                                                   //       color: Colors.transparent,
  //                                                   //     )),
  //
  //                                                   ),
  //                                             ),
  //                                           )),
  //                                       Expanded(
  //                                           flex: 2,
  //                                           child: getSubHeaderText(
  //                                               ref
  //                                                           .watch(
  //                                                               flagStatusController)
  //                                                           .CmSynopsisList[index]
  //                                                       [
  //                                                       'channelExecutiveName'] ??
  //                                                   "",
  //                                               index)),
  //                                       Expanded(flex: 3, child: SizedBox()),
  //                                       Expanded(
  //                                           flex: 1,
  //                                           child: getSubHeaderText(
  //                                               ref
  //                                                           .watch(
  //                                                               flagStatusController)
  //                                                           .CmSynopsisList[index]
  //                                                       ['totalUptime'] ??
  //                                                   "NA",
  //                                               index,
  //                                               color: const Color(0XFF23A36D))),
  //                                       Expanded(
  //                                           flex: 1,
  //                                           child: getSubHeaderText(
  //                                               "${ref.watch(flagStatusController).CmSynopsisList[index]['downMachines'] ?? "NA"}",
  //                                               index)), //Down machine count need to implement after API update
  //                                       // Expanded(
  //                                       //     flex: 1,
  //                                       //     child: getSubHeaderText(
  //                                       //         ref
  //                                       //                     .watch(
  //                                       //                         flagStatusController)
  //                                       //                     .CmSynopsisList[index]
  //                                       //                 ['visitCompletion'] ??
  //                                       //             "NA",
  //                                       //         index)),
  //                                       // Expanded(
  //                                       //     flex: 1,
  //                                       //     child: getSubHeaderText(
  //                                       //         "${ref.watch(flagStatusController).CmSynopsisList[index]['distanceCovered'] ?? "0"}")),
  //                                       Expanded(
  //                                           flex: 1,
  //                                           child: InkWell(
  //                                             onTap: () {
  //                                               onCeClicked(index);
  //                                             },
  //                                             child:
  //                                                 getSubHeaderColor(const Image(
  //                                               // width: 32,
  //                                               // height: 32,
  //                                               image: Svg(
  //                                                   'assets/images/more_red.svg'),
  //                                             )),
  //                                           )),
  //                                     ],
  //                                   ),
  //                                 ),
  //                               ),
  //                             ),
  //                             Container(
  //                               height: 0.5,
  //                               color: const Color(0XFFB3B3B3),
  //                             )
  //                           ],
  //                         ),
  //                       );
  //                     },
  //                   ),
  //       ],
  //     ),
  //   );
  // }

  Widget getListOfCmSynopsis() {
    return ref.watch(flagStatusController).isLoader
        ? const Center(
            child: SizedBox(
              height: 35,
              width: 35,
              child: SmallCircularLoader(),
            ),
          )
        : ref.watch(flagStatusController).CmSynopsisList.isEmpty
            ? const Center(
                child: Text("No Data Found..."),
              )
            : Container(
              width: MediaQuery.of(context).size.width * 0.90,
              //height : MediaQuery.of(context).size.height * 0.20,
              decoration: const BoxDecoration(
                color: Color(0XFFD9D9D9),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(8),
                  topRight: Radius.circular(8),
                ),
              ),
              child: RawScrollbar(
                thumbVisibility: true,
                controller: _tableScrollController,
                thumbColor: ColorWrapper.onLayerPrimary,
                trackRadius: const Radius.circular(12),
                trackVisibility: true,
                thickness: 4,
                trackColor: ColorWrapper.searchBackgroundColor,
                shape:  RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
               // mainAxisMargin: 60,
               // crossAxisMargin: 4.0,
                padding: EdgeInsets.only(top: _isAtTop ? 56.0 : 0.0,
                    right: 2.0),
                child: SingleChildScrollView(
                  controller: _tableScrollController,
                  child: DataTable(
                      dataTextStyle: GoogleFonts.lato(
                        textStyle: TextStyle(
                            fontSize: 15.px,
                            fontWeight: AppSize.fw400,
                            color: AppColor.blackColor,
                            letterSpacing: -0.4),
                      ),
                      columnSpacing: 5.px,
                      columns: [
                        DataColumn(
                            label: Text(
                          "Travel\nStatus",
                          style: GoogleFonts.lato(
                            textStyle: TextStyle(
                                fontSize: 15.px,
                                fontWeight: AppSize.fw600,
                                color: AppColor.blackColor,
                                letterSpacing: -0.4),
                          ),
                        )),

                        DataColumn(
                            label: Container(
                          width: 114.px,
                          child: Text(
                            "Down Ticket\nETA Expired",
                            style: GoogleFonts.lato(
                              textStyle: TextStyle(
                                  fontSize: 15.px,
                                  fontWeight: AppSize.fw600,
                                  color: AppColor.blackColor,
                                  letterSpacing: -0.4),
                            ),
                          ),
                        )),
                        DataColumn(
                            label: Container(
                          width: 90.px,
                          child: Text(
                            "Uptime\nStatus",
                            style: GoogleFonts.lato(
                              textStyle: TextStyle(
                                  fontSize: 15.px,
                                  fontWeight: AppSize.fw600,
                                  color: AppColor.blackColor,
                                  letterSpacing: -0.4),
                            ),
                          ),
                        )),
                        DataColumn(
                            label: Container(
                          width: 90.px,
                          child: InkWell(
                            onTap: () {
                              Navigator.of(context).push(MaterialPageRoute(
                                  builder: (context) =>
                                      const AllFlaggedTicketScreen()));

                              // setState(() {
                              //   indexFlaggedTicket();
                              // });
                            },
                            child: Text(
                              "Need\nFollow Up",
                              style: GoogleFonts.lato(
                                textStyle: TextStyle(
                                    fontSize: 15.px,
                                    fontWeight: AppSize.fw600,
                                    color: AppColor.blackColor,
                                    letterSpacing: -0.4),
                              ),
                            ),
                          ),
                        )),
                        DataColumn(
                            label: Container(
                          width: 210.px,
                          child: Text(
                            "Name of\nChannel Executive",
                            style: GoogleFonts.lato(
                              textStyle: TextStyle(
                                  fontSize: 15.px,
                                  fontWeight: AppSize.fw600,
                                  color: AppColor.blackColor,
                                  letterSpacing: -0.4),
                            ),
                          ),
                        )),
                        DataColumn(
                            label: Container(
                          width: 100.px,
                          child: Text(
                            "MTD\nUptime",
                            style: GoogleFonts.lato(
                              textStyle: TextStyle(
                                  fontSize: 15.px,
                                  fontWeight: AppSize.fw600,
                                  color: AppColor.blackColor,
                                  letterSpacing: -0.4),
                            ),
                          ),
                        )),
                        DataColumn(
                            label: Container(
                          width: 150.px,
                          child: Text(
                            "Sampatti\nTxn Vs Target",
                            style: GoogleFonts.lato(
                              textStyle: TextStyle(
                                  fontSize: 15.px,
                                  fontWeight: AppSize.fw600,
                                  color: AppColor.blackColor,
                                  letterSpacing: -0.4),
                            ),
                          ),
                        )),
                        DataColumn(
                            label: Container(
                          height: 100.px,
                          child: Text(
                            "Down\nMachines",
                            style: GoogleFonts.lato(
                              textStyle: TextStyle(
                                  fontSize: 15.px,
                                  fontWeight: AppSize.fw600,
                                  color: AppColor.blackColor,
                                  letterSpacing: -0.4),
                            ),
                          ),
                        )),
                        DataColumn(
                            label: Container(width: 100.px, child: Text(
                              "Site Visit\nCompletion",
                              style: GoogleFonts.lato(
                                textStyle: TextStyle(
                                    fontSize: 15.px,
                                    fontWeight: AppSize.fw600,
                                    color: AppColor.blackColor,
                                    letterSpacing: -0.4),
                              ),
                            ),)),
                        DataColumn(
                            label: Container(width: 100.px, child: Text(
                              "Distance\nCovered",
                              style: GoogleFonts.lato(
                                textStyle: TextStyle(
                                    fontSize: 15.px,
                                    fontWeight: AppSize.fw600,
                                    color: AppColor.blackColor,
                                    letterSpacing: -0.4),
                              ),
                            ),)),
                        DataColumn(label: Container(width: 20.px, child: Text(""),)),
                      ],
                      rows: ref
                          .watch(flagStatusController)
                          .CmSynopsisList
                          .map((item) {
                        var index = ref
                            .watch(flagStatusController)
                            .CmSynopsisList
                            .indexOf(item);
                        Color getColorFromHex(String hexColor) {
                          if (hexColor == null || hexColor.isEmpty) {
                            return Colors.grey;
                          }
                          final validHex = hexColor.startsWith('#')
                              ? hexColor.substring(1)
                              : hexColor;
                          return Color(int.parse('0xFF$validHex'));
                        }

                        var colorTarget = item['trgtColourCode'] ?? '#000000';
                        Color colorSmapati = getColorFromHex(colorTarget);

                        // Color mtdUpTime = const Color(0xFF23A36D);
                        // if(ref
                        //     .watch(
                        //     flagStatusController)
                        //     .CmSynopsisList[index]
                        // ['totalUptime']< 80){
                        //   mtdUpTime =AppColor.redColor;
                        //
                        // }
                        String? sampattiTxn = "";
                        String? txnTarget = "";
                        if (_isTransactionTrendLoaded.value) {
                          sampattiTxn = "";
                          txnTarget = "";
                        } else {
                          for (TransactionVsTrendResponse v
                              in _transactionList.value ?? []) {
                            if (v.userId == item['ceUserName']) {
                              sampattiTxn = v.transactionTrend ?? "";
                              txnTarget = v.transactionTarget ?? "";
                            }
                          }
                        }

                        return DataRow(
                            color: index % 2 == 0 ?  WidgetStateProperty.all(AppColor.whiteColor) : WidgetStateProperty.all(ColorWrapper.tableRowEven),
                            cells: [
                              // DataCell(InkWell(
                              //     onTap: () {
                              //       onCeClicked(index);
                              //     },
                              //     child: Icon(Icons.circle,
                              //         size: 14,
                              //         color: Color(int.parse(ref
                              //                 .watch(flagStatusController)
                              //                 .CmSynopsisList[index]
                              //             ['currentStatus']))))),
                              DataCell(Container(
                                width: 74.px,
                                alignment: Alignment.centerLeft,
                                child: SvgPicture.asset(travelStatus(travelStatus: ref
                                    .watch(flagStatusController)
                                    .CmSynopsisList[index]
                                ['currentStatus'] ??
                                    "",)),
                              )),


                              DataCell(Container(
                                width: 114.px,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Stack(
                                      clipBehavior: Clip.none,
                                      children: [
                                        item['ticketEx']== 0?
                                        SvgPicture.asset('assets/images/time_out_disable.svg'):
                                        SvgPicture.asset('assets/images/time_out_enable.svg'),


                                        // Image(
                                        //   image: item['timeLaps'] == '1'
                                        //       ? const Svg(
                                        //           'assets/images/time_out_enable.svg')
                                        //       : const Svg(
                                        //           'assets/images/time_out_disable.svg'),
                                        // ),
                                        if (item['ticketEx'] != null &&
                                            int.tryParse(
                                                item['ticketEx'].toString()) !=
                                                null &&
                                            int.parse(
                                                item['ticketEx'].toString()) >=
                                                1)
                                          Positioned(
                                            right: getHeaderSpace(item['ticketEx'].toString())[0],
                                            top: getHeaderSpace(item['ticketEx'].toString())[1],
                                            child: Container(
                                              decoration: BoxDecoration(
                                                  color: const Color(0xFFFF9800),
                                                  borderRadius: BorderRadius.circular(2.0)
                                                // shape: BoxShape.rectangle,
                                              ),
                                              // constraints: const BoxConstraints(
                                              //   minWidth: 10,
                                              //   minHeight: 10,
                                              // ),
                                              child: Center(
                                                  child: Padding(
                                                    padding: const EdgeInsets.symmetric(horizontal: 2,vertical: 1),
                                                    child: Text(
                                                      '${item['ticketEx'] ?? 0}',
                                                      style: GoogleFonts.lato(
                                                          color: AppColor.whiteColor,
                                                          letterSpacing: -0.4,
                                                          fontWeight: AppSize.fw600,
                                                          fontSize: 10.px),
                                                    ),
                                                  )),
                                            ),
                                          )
                                      ],
                                    ),
                                  ],
                                ),
                              )),


                              DataCell(getSubHeaderColor(Container(
                                width: 90.px,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        onCeClicked(index);
                                      },
                                      child: uptimeStatusWidget(ref
                                                  .watch(flagStatusController)
                                                  .CmSynopsisList[index]
                                              ['totalUptime'] ??
                                          "0"),
                                    ),
                                  ],
                                ),
                              ))),
                              DataCell(
                                Container(
                                  width: 90.px,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Stack(
                                        clipBehavior: Clip.none,
                                        children: [
                                          item['flagStatus'] == 1  ?
                                          SvgPicture.asset('assets/images/flag_red.svg'):
                                          SvgPicture.asset('assets/images/flag_grey.svg'),
                                          // Image(
                                          //   image: item['flagStatus'] == 1
                                          //       ? const Svg(
                                          //           'assets/images/flag_red.svg')
                                          //       : const Svg(
                                          //           'assets/images/flag_grey.svg'),
                                          // ),
                                          if (item['flagStatus'] == 1 &&
                                              item['countFlagStatus'] != null &&
                                              item['countFlagStatus'] is int &&
                                              item['countFlagStatus'] > 0)
                                            Positioned(
                                              right: getHeaderSpace(item['countFlagStatus'].toString())[0],
                                              top: getHeaderSpace(item['countFlagStatus'].toString())[1],
                                              child: Container(
                                                decoration:  BoxDecoration(
                                                    color: const Color(0xFFFF9800),
                                                    borderRadius: BorderRadius.circular(2.0)
                                                  // color: Color(0xFFFFBF34),
                                                  // shape: BoxShape.circle,
                                                ),
                                                constraints: const BoxConstraints(
                                                  minWidth: 10,
                                                  minHeight: 10,
                                                ),
                                                child: Center(
                                                    child: Padding(
                                                      padding:
                                                      const EdgeInsets.symmetric(vertical: 1,horizontal: 4),
                                                      child: Text(
                                                        '${item['countFlagStatus'] ?? 0}',
                                                        style: GoogleFonts.lato(
                                                            color: AppColor.whiteColor,
                                                            letterSpacing: -0.4,
                                                            fontWeight: AppSize.fw600,
                                                            fontSize: 10.px),
                                                      ),
                                                    )),
                                              ),
                                            )
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              ),
                              DataCell(Container(
                                width: 210.px,
                                child: getSubHeaderText(
                                    ref
                                                .watch(flagStatusController)
                                                .CmSynopsisList[index]
                                            ['channelExecutiveName'] ??
                                        "",
                                    index),
                              )),
                              DataCell(Container(
                                width: 100.px,
                                child: getSubHeaderText(
                                    ref
                                                .watch(flagStatusController)
                                                .CmSynopsisList[index]
                                            ['totalUptime'] ??
                                        "NA",
                                    index,
                                    color: getColor(
                                        dataValue: ref
                                                    .watch(flagStatusController)
                                                    .CmSynopsisList[index]
                                                ['totalUptime'] ??
                                            "")),
                              )),
                              DataCell(_isTransactionTrendLoaded.value
                                  ? Container(
                                      alignment: Alignment.centerLeft,
                                      child: const SizedBox(
                                          width: 30,
                                          height: 30,
                                          child: SmallCircularLoader()))
                                  : SizedBox(
                                      width: 160.px,
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          ConstrainedBox(
                                            constraints: const BoxConstraints(minWidth: 61),
                                            child: Text(
                                              textAlign: TextAlign.start,
                                              "${sampattiTxn == "" ? 'NA' : sampattiTxn ?? "NA"}/${txnTarget == '' ? 'NA' : txnTarget ?? "NA"}",
                                              style: GoogleFonts.lato(
                                                  textStyle: TextStyle(
                                                color: getTransactionColor(
                                                    target: txnTarget ?? "",
                                                    txnTrend: sampattiTxn ?? ""),
                                              )),
                                            ),
                                          ),
                                          const Gap(8),
                                          samppattiIndicator(
                                            txn: double.tryParse(sampattiTxn ?? '') ?? 0,
                                            target: double.tryParse(txnTarget ?? '') ?? 1,
                                          )

                                        ],
                                      ),
                                    )),
                              DataCell(Container(
                                  width: 100.px,
                                  child: Text(item['downMachines'] ?? "NA"))),
                              DataCell(Container(
                                  width: 100.px,
                                  child: Text(item['visitCompletion'] ?? "NA"))),
                              DataCell(Container(
                                  width: 100.px,
                                  child: Text(item['distanceCovered'] ?? "NA"))),
                              // DataCell(Container(
                              //     width: 150.px,
                              //     child: Text(item['distanceCovered'] ?? "NA"))),
                              DataCell(
                                Container(
                                  width: 20.px,
                                  child: InkWell(
                                    // icon: Image(
                                    //   image: Svg('assets/images/more_red.svg'),
                                    // ),
                                    child: SvgPicture.asset(
                                        'assets/images/arrow.svg',
                                      //height: 13.5,width: 7.5,
                                    ),
                                    onTap: () {
                                      onCeClicked(ref
                                          .watch(flagStatusController)
                                          .CmSynopsisList
                                          .indexOf(item));
                                    },
                                  ),
                                ),
                              ),
                            ]);
                      }).toList()),
                ),
              ),
            );
  }

  Widget samppattiIndicator({required double? txn, required double? target}) {
    // Fallback to 0 if either is null
    final double safeTxn = txn ?? 0;
    final double safeTarget = target ?? 1; // avoid division by zero

    final double differencePercent = ((safeTxn - safeTarget).abs() / safeTarget) * 100;
    final bool isOverTarget = safeTxn > safeTarget;

    final Color indicatorColor = isOverTarget
        ? ColorWrapper.onLayerSuccess
        : ColorWrapper.onLayerDanger;

    final String assetPath = isOverTarget
        ? "assets/images/up_arrow_green_icon.svg"
        : "assets/images/down_arrow_red_icon.svg";

    final String label = isOverTarget
        ? '+${differencePercent.toStringAsFixed(1)}%'
        : '-${differencePercent.toStringAsFixed(1)}%';

    return Container(
      width: 61,
      height: 24,
      decoration: BoxDecoration(
        color: indicatorColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(4.0),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(assetPath, height: 6.75, width: 6.75),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyleWrapper.textStyle600(
              fontSize: 11.px,
              color: indicatorColor,
            ),
          ),
        ],
      ),
    );
  }


  Widget getHeaderText(String title) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          '$title',
          textAlign: TextAlign.start,
          style: GoogleFonts.lato(
            textStyle: TextStyle(
                fontSize: 15.px,
                fontWeight: AppSize.fw600,
                color: AppColor.blackColor,
                letterSpacing: -0.4),
          ),
        ),
      ],
    );
  }

  getColor({required String dataValue}) {
    if (dataValue.isNotEmpty) {
      String dummy = dataValue.replaceAll("%", "").trim();
      double value = double.parse(dummy);
      if (value < 92.00) {
        return ColorWrapper.primaryColor;
      } else if (value >= 92.00 && value < 95.00) {
        return AppColor.orangeFlagColor;
      } else if (value >= 95.00) {
        return AppColor.greenFlagColor;
      }
    } else {
      return ColorWrapper.primaryColor;
    }
  }

  getTransactionColor({required String target, required String txnTrend}) {
    if (target.isNotEmpty && txnTrend.isNotEmpty) {
      double? txnTrendValue = double.tryParse(txnTrend);
      double? targetValue = double.tryParse(target);

      double value = ((txnTrendValue ?? 0) / (targetValue ?? 0)) * 100;
      if (value < 92.00) {
        return ColorWrapper.primaryColor; /// FF0026
      } else if (value >= 92.00 && value < 95.00) {
        return AppColor.orangeFlagColor; /// FF7A00
      } else if (value >= 95.00) {
        return AppColor.greenFlagColor; /// 23A36D
      }
    } else {
      return ColorWrapper.primaryColor;
    }
  }

  travelStatus({String? travelStatus}){

    Map<String,String> travelStatusMap = {
      'BIKE'         : 'assets/images/travel_by_bike.svg',
      'BUS'          : 'assets/images/travel_by_bus.svg',
      'COORDINATION'  : 'assets/images/cordination.svg',
      'TRAIN'        : 'assets/images/travel_by_train.svg',
      'WIP_AT_WORK'  : 'assets/images/wip_site.svg',
      'LEGAL_POLICE' : 'assets/images/legal_police.svg',
      'CAB'          : 'assets/images/travel_by_auto_cab.svg',
    };

    return travelStatusMap[travelStatus];
  }

  Widget getSubHeaderText(String title, int index,
      {Color color = AppColor.blackColor}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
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
                onCeClicked(index);
              },
              onDoubleTap: () {
                Clipboard.setData(ClipboardData(text: title));
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Copied to clipboard')),
                );
              },
              child: Text('$title',
                  textAlign: TextAlign.start,
                  maxLines: 2,
                  style: TextStyleWrapper.textStyle400(
                      fontSize: 15.px, color: color)),
            ),
          ),
        ),
      ],
    );
  }

  Widget getSubHeaderColor(Widget icon) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: 12.px,
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [icon],
          ),
        ],
      ),
    );
  }

  Widget getBottomWidget() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [getBottomRow(), getUpTimeStatus()],
    );
  }

  Widget getUpTimeStatus() {
    return Container(
      //width: 216.px,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "Uptime Status",
            style: GoogleFonts.lato(
                textStyle: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.4,
                    color: ColorWrapper.onLayerPrimary)),
          ),
          const SizedBox(
            height: 6,
          ),
          Row(
            children: [
              uptimeIconTile(
                  data: "Above",
                  color: AppColor.greenFlagColor,
                  startingRange: "95.00",
                  endingRange: "100.00"),
              SizedBox(width: 7),
              uptimeIconTile(
                  data: "Near",
                  color: AppColor.orangeFlagColor,
                  startingRange: "92.00",
                  endingRange: "94.99"),
              SizedBox(width: 7),
              uptimeIconTile(
                  data: "Below",
                  color: ColorWrapper.primaryColor,
                  startingRange: "00.00",
                  endingRange: "91.99")
            ],
          )
        ],
      ),
    );
  }

  indexFlaggedTicket() async {
    Map<String, String> requestBody = {"userId": " ", "userType": "CM"};
    _allFlaggedTickeModel =
        await BreakDownTicketData.flaggedTicket(requestBody: requestBody);
    if (_allFlaggedTickeModel == null) {
      Fluttertoast.showToast(msg: 'Something went wrong');
      return;
    }
    print("Flagged details response ${_allFlaggedTickeModel?.toJson()}");
    setState(() {});
  }

  Widget uptimeIconTile(
      {required String data,
      required Color color,
      required String startingRange,
      required String endingRange}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Image(
            //     image: Svg("assets/images/fire_image.svg"),
            //     height: 20,
            //     width: 20,
            //     color: color),
            SvgPicture.asset(
              "assets/images/fire_image.svg",
              color: color,
            ),
            SizedBox(
              width: 3,
            ),
            Text(
              '$data',
              textAlign: TextAlign.start,
              style: GoogleFonts.lato(
                textStyle: const TextStyle(
                  fontSize: 15,
                  letterSpacing: -0.4,
                  fontWeight: AppSize.fw400,
                  color: Color(0XFF737373),
                ),
              ),
            ),
          ],
        ),
        Text(
          "(${endingRange} - ${startingRange})",
          style: GoogleFonts.lato(
              textStyle: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.4,
                  color: ColorWrapper.onLayerPrimary)),
        )
      ],
    );
  }

  Widget getBottomRow() {
    return Container(
      width: 841.px,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "Travel Status",
            style: GoogleFonts.lato(
                textStyle: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.4,
                    color: ColorWrapper.blackColor1)),
          ),
          SizedBox(
            height: 6,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              getNameIcon("assets/images/cordination.svg", "Co-ordination"),
              const SizedBox(
                width: 10,
              ),
              getNameIcon("assets/images/travel_by_bike.svg", "Travel by Bike"),
              const SizedBox(
                width: 10,
              ),
              getNameIcon("assets/images/travel_by_bus.svg", "Travel by Bus"),
              const SizedBox(
                width: 10,
              ),
              getNameIcon("assets/images/travel_by_train.svg", "Travel by Train"),
              const SizedBox(
                width: 10,
              ),
              getNameIcon("assets/images/travel_by_auto_cab.svg", "Travel by Cab/Auto"),
              const SizedBox(
                width: 10,
              ),
              getNameIcon("assets/images/wip_site.svg", "WIP at Site"),
              const SizedBox(
                width: 10,
              ),
              getNameIcon("assets/images/legal_police.svg", "Legal/Police"),
            ],
          ),
        ],
      ),
    );
  }

  Widget getNameIcon(String assetName, String title) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 20.px,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const SizedBox(
                height: 2,
              ),
              SvgPicture.asset(assetName,width: 13.75,height: 17.5)
            ],
          ),
        ),
        const SizedBox(
          width: 3,
        ),
        Text(
          '$title',
          textAlign: TextAlign.start,
          style: GoogleFonts.lato(
            textStyle: TextStyle(
                fontSize: 15,
                fontWeight: AppSize.fw400,
                color: Color(0XFF737373),
                letterSpacing: -0.4.px),
          ),
        ),
      ],
    );
  }

  Widget uptimeStatusWidget(String dataValue) {
    String dummy = dataValue.replaceAll("%", "").trim();
    double value = double.parse(dummy);
    if (value < 92.00) {
      // return const Image(
      //     image: Svg("assets/images/fire_image.svg"),
      //     height: 20,
      //     width: 20,
      //     color: ColorWrapper.primaryColor);
      return SvgPicture.asset(
        "assets/images/fire_image.svg",
        color: ColorWrapper.primaryColor,
      );
    } else if (value >= 92.00 && value < 95.00) {
      return SvgPicture.asset(
        "assets/images/fire_image.svg",
        color: AppColor.orangeFlagColor,
      );
      // return const Image(
      //     image: Svg("assets/images/fire_image.svg"),
      //     height: 20,
      //     width: 20,
      //     color: AppColor.orangeFlagColor);
    } else if (value >= 95.00) {
      return SvgPicture.asset(
        "assets/images/fire_image.svg",
        color: AppColor.greenFlagColor,
      );

      // return const Image(
      //     image: Svg("assets/images/fire_image.svg"),
      //     height: 20,
      //     width: 20,
      //     color: AppColor.greenFlagColor);
    }
    return const SizedBox();
  }

  onCeClicked(int index) {
    var userId = ref.watch(flagStatusController).CmSynopsisList[index]
            ['channelExecutiveName'] ??
        "";
    print('Abhishek User Id >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>$userId');
    SharedPrefUtils.saveString(
        "ce_name",
        ref.watch(flagStatusController).CmSynopsisList[index]['ceUserName'] ??
            "");

    SharedPrefUtils.saveString(
        "ceUserName",
        ref.watch(flagStatusController).CmSynopsisList[index]
                ['channelExecutiveName'] ??
            "");

    // ref.watch(sideBarController).openIndex = 13;
    //
    // ref.watch(sideBarController).expOpen = 13;
    // ref.watch(sideBarController).showMenu = false;
    // ref.watch(sideBarController).notifyListeners();
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (context) => CeDetailsScreen()))
        .then((value) {
      getCMSynopsisData();
    });
  }

  initData() async {
    String name =
        await SharedPrefUtils.getString(UserDetails.userFirstName) ?? "";
    setState(() {
      cesFirstName = name.substring(0, 1).toUpperCase() + name.substring(1);
    });

  
  }

  getUpdatedTime() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String dateTime = dateTimeFormatter.getCurrentDateTime();
    // Use dateTime as needed, for example, print it
    prefs.setString('last_updated_at', dateTime);
    print('last updated Date is : >>>>>>>>>>>>>>>>>>>>>>>> $dateTime');
  }

  String _getLastUpdateDateTime() {
    // Subtract 1 day to get yesterday
    final now = DateTime.now().subtract(Duration(days: 1));
    final formatter = DateFormat('dd MMMM yyyy, hh:mm a');
    final formattedTime = formatter.format(now);
    return formattedTime;
  }

  String _getCurrentTime() {
    final now = DateTime.now();
    final formatter = DateFormat('dd MMMM yyyy, hh:mm a');
    final formattedTime = formatter.format(now);
    return formattedTime;
  }

  String _getCurrentDate() {
    final now = DateTime.now();
    final formatter = DateFormat('dd MMMM yyyy');
    final formattedTime = formatter.format(now);
    return formattedTime;
  }

  List<double> getHeaderSpace(String? data){

    Map<int,List<double>> listMap = {
      1 : [-5,-5],
      2 : [-10,-5],
      3 : [-14,-8],
      4 : [-18,-8],
      5 : [-23,-13]
    };

    return listMap[data?.length]  ?? [-5,-5];
  }

  bool checkListMap() {
    return listMap.values.any((e) => e.contains(1));
  }

  void _onScroll() {
    double maxScroll = _scrollController.position.maxScrollExtent;
    double currentScroll = _scrollController.position.pixels;

    if ((currentScroll >= maxScroll / 2) && checkListMap()) {
      //_fetchApiData();
      _showSuccessDialog();
      // _scrollController.removeListener(_onScroll);
    }
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('API Call Success'),
          content: Text('API call was successful.'),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                // Refresh the page when the "Refresh Page" button is click
                onRefreshButtonTap();
                Navigator.of(context).pop();
              },
              child: Text('Refresh Page'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
              child: Text('Cancel'),
            ),
          ],
        );
      },
    );
  }
}
