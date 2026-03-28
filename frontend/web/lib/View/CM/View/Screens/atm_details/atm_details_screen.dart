import 'dart:convert';

import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:ops360/Common_Widgets/app_parent_widget.dart';
import 'package:ops360/Common_Widgets/back_button.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/Utils/sidebar_stack_container/sidebar_stack_container.dart';
import 'package:ops360/View/CM/Controllers/side_bar_controller.dart';
import 'package:ops360/View/CM/View/Screens/atm_details/atm_details_tab.dart';
import 'package:ops360/View/CM/View/Screens/atm_details/photo_video_gallery_tab.dart';
import 'package:ops360/View/CM/View/Screens/atm_details/site_details_screen/site_details_screen.dart';
import 'package:ops360/View/CM/View/Screens/atm_details/ticket_details_tab.dart';
import 'package:ops360/View/CM/View/Sidebar/cm_sidebar_widget.dart';
import 'package:ops360/View/CM/riverpod_controllers.dart';
import 'package:ops360/app/core/boot_up/injection_container.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';
import 'package:ops360/app/core/routing/route_names.dart';
import 'package:ops360/app/feature/atm_details/presentation/bloc/atm_details/atm_details_bloc.dart';
import 'package:ops360/app/feature/atm_details/presentation/bloc/atm_details/atm_details_event.dart';
import 'package:ops360/app/feature/atm_details/presentation/widgets/photo_video_widget.dart';
import 'package:ops360/app/feature/ticket_details_tab/presentation/pages/ticket_details_tab.dart';
import 'package:ops360/models/graph_active_machines_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toggle_switch/toggle_switch.dart';

import '../../../../../Data/Remote/Network/retrofit/api_calls.dart';
import '../../../../../Utils/Constants/colors.dart';
import '../../../../../Utils/Constants/size.dart';
import '../Home/Widget/Charts_Card_Widgets/current_uptime_widget.dart';
import '../Home/Widget/Charts_Card_Widgets/ticket_raised_widget.dart';

@Deprecated("Use AtmDetailsScreenNew instead")
@RoutePage()
class AtmDetailsScreen extends ConsumerStatefulWidget {
  final String atmId;
  final String ceName;
  final String lastUpdatedDate;
  final String userId;

  const AtmDetailsScreen({
    super.key,
    @QueryParam('atmId') this.atmId = '',
    @QueryParam('ceName') this.ceName = '',
    @QueryParam('lastUpdatedDate') this.lastUpdatedDate = '',
    @queryParam this.userId = '',
  });
  static const String route = '/atm_details_screen';

  @override
  ConsumerState<AtmDetailsScreen> createState() => _AtmDetailsScreenState();
}

class _AtmDetailsScreenState extends ConsumerState<AtmDetailsScreen> with TickerProviderStateMixin {
  var recentTicketSelected = 0;
  var ceMTDUptimeJson;
  var ceRaisedTicketCountJson;
  var atmId;
  var ceName;
  var getActiveMachine;
  var showProgress = true;
  var mtdUptimeLoader = true;
  var ticketsRaisedLoader = true;
  var activeMachineLoader = true;
  int upAtmCount = 0;
  int downAtmCount = 0;
  var lastUpdatedTime;
  int tabIndex = 0;
  String lastUpdateMTDDateTime = "";
  String svg = 'assets/images/fire_image.svg';

  late TabController tabController;
  var tabsNameList = [
    'Site Details',

    /*'Customer Details',
    'Project Details',
    'Machine Details',
    'Asset Details',
    'Configuration Details',
    'Connection & Network Details',
    'Sourcing Details',*/
  ];

  late List<Widget> mainWidgetList;

  final List<Widget> tabList = [
    const SiteDetailsScreen(),
    /*const SiteDetailsScreen(),
    const SiteDetailsScreen(),
    const SiteDetailsScreen(),
    const SiteDetailsScreen(),
    const SiteDetailsScreen(),
    const SiteDetailsScreen(),
    const SiteDetailsScreen(),*/
  ];

  @override
  void initState() {
    getData();
    mainWidgetList = [
      const AtMDetailsTab(),
      TicketDetailsTabWidget(
        lastUpdatedDate: widget.lastUpdatedDate,
        userId: widget.ceName,
        ceName: widget.ceName,
      ),
      const PhotoVideoWidget(),
    ];

    tabController = TabController(
      initialIndex: 0,
      length: tabsNameList.length,
      vsync: this,
    );

    // getData();
    super.initState();
    //getCeData();

    // initData();
  }

  /*getCeData()async{
    ceName = await (SharedPrefUtils.getString('ce_name')) ?? "";
    atmId = await (SharedPrefUtils.getString('atmId')) ?? "";
  }*/

  getActiveMachines() async {
    ///
    try {
      getActiveMachine = await GetDashBoardData.getActiveMachineApiCall();
      print("getActiveMachine >>>>>>>>>>>>>>>>>>: $getActiveMachine");
      if (getActiveMachine == null) {
        Fluttertoast.showToast(msg: 'Something went wrong');
        return;
      }

      if (getActiveMachine != null) {
        final Map<String, dynamic> jsonData = json.decode(getActiveMachine);
        final atmStatus = AtmStatus.fromJson(jsonData['atmStatusDto']);
        setState(() {
          upAtmCount = atmStatus.upAtmCount ?? 0;
          downAtmCount = atmStatus.downAtmCount ?? 0;
          activeMachineLoader = false;
        });
      }
    } catch (e) {
      if (kDebugMode) {
        print(e.toString());
      }
    }
  }

  fetchCEsMTDActive() async {
    final ceMTDUptimeMain = await CEMTDUptime.mtdUpTimeForAtm(atmId: widget.atmId);
    print("ceMTDUptimeMain: $ceMTDUptimeMain");
    if (ceMTDUptimeMain.toString().isNotEmpty) {
      var ceMTDUptimeJsonData = jsonDecode(ceMTDUptimeMain);

      setState(() {
        ceMTDUptimeJson = ceMTDUptimeJsonData;
        mtdUptimeLoader = false;
      });
      // ref.watch(cePersonalDetailsController).cePersonalDetails = ceMTDUptimeJson;
      // ref.watch(raisedTicketsController).notifyListeners();
    }
    // print('ceDetails---> $ceMTDUptimeJson');
  }

  initData() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // executes after build
      //fetchCEDetails();
      //fetchCEsMTDActive();
      //fetchCERaisedTicketCount();
    });
  }

  /*fetchCEDetails() async {
    final ceDetailsMain = await CEDetails.apiCall(ceUserName: widget.name);
    if (ceDetailsMain.toString().isNotEmpty) {
      final ceDetailsJson = jsonDecode(ceDetailsMain);

      // setState(() {
      //   ceDetails = ceDetailsJson;
      //
      // });
      ref.watch(cePersonalDetailsController).cePersonalDetails = ceDetailsJson;
      ref.watch(raisedTicketsController).notifyListeners();
    }
    print('ceDetails---> $ceDetailsMain');
  }

  fetchCEsMTDActive() async {
    final ceMTDUptimeMain = await CEMTDUptime.apiCall(ceUserName: widget.name);
    if (ceMTDUptimeMain.toString().isNotEmpty) {
      var ceMTDUptimeJson = jsonDecode(ceMTDUptimeMain);

      setState(() {
        this.ceMTDUptimeJson = ceMTDUptimeJson;
      });
      // ref.watch(cePersonalDetailsController).cePersonalDetails = ceMTDUptimeJson;
      // ref.watch(raisedTicketsController).notifyListeners();
    }
    // print('ceDetails---> $ceMTDUptimeJson');
  }

  fetchCERaisedTicketCount() async {
    final ceRaisedTicketCountMain =
        await CERaisedTicketCount.apiCall(ceUserName: widget.name);
    if (ceRaisedTicketCountMain.toString().isNotEmpty) {
      var ceRaisedTicketCountJson = jsonDecode(ceRaisedTicketCountMain);

      setState(() {
        this.ceRaisedTicketCountJson = ceRaisedTicketCountJson;
      });
      // ref.watch(cePersonalDetailsController).cePersonalDetails = ceMTDUptimeJson;
      // ref.watch(raisedTicketsController).notifyListeners();
    }
    // print('ceDetails---> $ceMTDUptimeJson');
  }*/
  String _getLastUpdateDateTime() {
    // Subtract 1 day to get yesterday
    final now = DateTime.now().subtract(Duration(days: 1));
    final formatter = DateFormat('dd MMMM yyyy, hh:mm a');
    final formattedTime = formatter.format(now);
    return formattedTime;
  }

  getData() async {
    // final SharedPreferences prefs = await SharedPreferences.getInstance();
    /* setState(() {*/

    print("atm id ${widget.atmId}");
    print("ce name ${widget.ceName}");
    print("lastupdated date ${widget.lastUpdatedDate}");
    atmId = widget.atmId;
    ceName = widget.ceName;
    lastUpdatedTime = widget.lastUpdatedDate;

    print("atm details route pushed");
    // atmId = prefs.getString("atmId");
    // ceName = prefs.getString("ce_name");
    /*});*/

    // if (prefs.getString('last_updated_at') != null) {
    //   lastUpdatedTime = prefs.getString('last_updated_at');
    // }
    siteDetailsApiCall();
    fetchCEsMTDActive();
    getActiveMachines();
    fetchCERaisedTicketCount();
  }

  fetchCERaisedTicketCount() async {
    final ceRaisedTicketCountMain = await CEMTDUptime.raisedTicketCountForAtm(atmId: widget.atmId);
    print("ceRaisedTicketCountMain $ceRaisedTicketCountMain");
    if (ceRaisedTicketCountMain.toString().isNotEmpty) {
      var ceRaisedTicketCountJson = jsonDecode(ceRaisedTicketCountMain);

      setState(() {
        this.ceRaisedTicketCountJson = ceRaisedTicketCountJson;
        this.ticketsRaisedLoader = false;
      });
      // ref.watch(cePersonalDetailsController).cePersonalDetails = ceMTDUptimeJson;
      // ref.watch(raisedTicketsController).notifyListeners();
    }
    // print('ceDetails---> $ceMTDUptimeJson');
  }

  siteDetailsApiCall() async {
    final siteData = await CEsATMSiteDetails.apiCall(atmId: widget.atmId ?? "");

    if (siteData == null) {
      Fluttertoast.showToast(msg: 'Something went wrong');
      return;
    }
    //late String title; siteDetailsData = jsonDecode(siteData);
    //print("sNumber${siteDetailsData['serialNo']}");
    ref.watch(ceAtmDetailsSiteVisitController).dashboardCMSynopsisDetails = siteData;
    ref.watch(ceAtmDetailsSiteVisitController).notifyListeners();

    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        showProgress = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return AppParentWidget(
      safeAreaTop: true,
      resizeToAvoidBottomInset: true,
      bgColor: const Color(0xffF2F2F2),
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height,
      child: BlocProvider(
        create: (BuildContext context) => AtmDetailsBloc(
            getTicketFiltersUC: serviceLocator(),
            getTicketResponseUC: serviceLocator(),
            getATMTicketsSearchList: serviceLocator(),
            imageVideoUseCaseOld: serviceLocator(),
            getAtmDetailsUC: serviceLocator(),
            getADGalleryFilterDataUC: serviceLocator(),
            getADGalleryImageDetailsUC: serviceLocator(),
            getADGalleryImageListUC: serviceLocator(),
            getADGalleryImageDetailsRemarksDatesUC: serviceLocator())
          ..add(LoadPhotoVideoEvent(atmId: widget.atmId)),
        child: Column(
          children: [
            Expanded(
              child: Row(
                children: [
                  /*SizedBox(
                            width:
                                ref.watch(sideBarController).isExpanded ? 230 : 72,
                          ),*/
                  showProgress
                      ? SizedBox(
                          width: MediaQuery.of(context).size.width - 232,
                          // (ref.watch(sideBarController).isExpanded
                          //     ? 260
                          //     : ref.watch(sideBarController).showMenu
                          //         ? 200
                          //         : 110),
                          height: MediaQuery.of(context).size.height,
                          child: const Center(
                              child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SmallCircularLoader(
                                  // color: AppColor.redColor,
                                  ),
                              const SizedBox(
                                width: 10,
                              ),
                              Text("Please wait while fetching data...")
                            ],
                          )))
                      : Expanded(
                          child: Column(
                            children: [
                              SizedBox(
                                height: 15,
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  CustomBackButton(
                                    onTap: () {
                                      if (context.router.currentUrl.contains(RouteNames.dashboardShell)) {
                                        context.router.navigate(CeDetailsRoute(name: widget.ceName, userId: widget.userId));
                                        return;
                                      }
                                      if (context.router.currentUrl.contains(RouteNames.indexOfAtmShell)) {
                                        context.router.navigate(const IndexOfAtmNewRoute());
                                        return;
                                      }
                                      context.router.back();
                                    },
                                    buildContext: context,
                                  ),
                                  const SizedBox(
                                    width: 10,
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Text(
                                        "ATM ID : ${widget.atmId}",
                                        style: GoogleFonts.lato(
                                          textStyle: const TextStyle(
                                            fontSize: 20,
                                            letterSpacing: -0.4,
                                            fontWeight: AppSize.fw600,
                                            color: Color(0XFF2D2D2D),
                                          ),
                                        ),
                                      ),
                                      Text(
                                        "Below, you'll find all the specifics regarding Machine details.",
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
                                  const Spacer(),
                                  Row(
                                    children: [
                                      Row(
                                        children: [
                                          Text(
                                            "Uptime Status ",
                                            style: GoogleFonts.lato(
                                              textStyle: TextStyle(
                                                fontSize: 12.px,
                                                letterSpacing: -0.4.px,
                                                fontWeight: AppSize.fw600,
                                                color: Color(0XFF2D2D2D),
                                              ),
                                            ),
                                          ),
                                          SvgPicture.asset('assets/images/fire_image.svg', color: AppColor.greenFlagColor)
                                        ],
                                      ),
                                      SizedBox(
                                        width: 5.px,
                                      ),
                                      RichText(
                                        text: TextSpan(
                                          text: 'Last Updated @ ',
                                          style: GoogleFonts.lato(
                                            textStyle: const TextStyle(
                                              fontSize: 12,
                                              fontWeight: AppSize.fw600,
                                              color: Color(0XFF2D2D2D),
                                            ),
                                          ),
                                          children: <TextSpan>[
                                            TextSpan(
                                              text: '$lastUpdatedTime',
                                              style: const TextStyle(
                                                color: Colors.red,
                                                fontSize: 13.0,
                                                fontStyle: FontStyle.italic,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(
                                        width: 2,
                                      ),
                                      /*Container(
                                                height: 32,
                                                padding:
                                                    const EdgeInsets.all(8.0),
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          16.0),
                                                  color: Colors.white,
                                                ),
                                                child: Row(
                                                  children: [
                                                    Container(
                                                      decoration:
                                                          const BoxDecoration(
                                                        shape: BoxShape.circle,
                                                        color: Colors.green,
                                                      ),
                                                      child: const Icon(
                                                        Icons.check,
                                                        color: Colors.white,
                                                        size: 16,
                                                      ),
                                                    ),
                                                    const SizedBox(width: 8),
                                                    const Text(
                                                      'Machine is Operational',
                                                      style: TextStyle(
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Colors.black,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),*/
                                    ],
                                  ),
                                ],
                              ),
                              Expanded(
                                child: ListView(
                                  shrinkWrap: true,
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                                  children: [
                                    chartsWidgets(),
                                    const SizedBox(
                                      height: 16,
                                    ),
                                    toggleSwitch(),
                                    const SizedBox(
                                      height: 16,
                                    ),

                                    mainWidgetList[tabIndex]

                                    // SizedBox(
                                    //   height: 400,
                                    //   child: Card(
                                    //     color: Colors.white,
                                    //     elevation: 8,
                                    //     shadowColor: Colors.grey[400]!,
                                    //     shape: RoundedRectangleBorder(
                                    //       borderRadius:
                                    //           BorderRadius.circular(6),
                                    //     ),
                                    //     child: Column(
                                    //       children: [
                                    //         DefaultTabController(
                                    //           length: tabsNameList.length,
                                    //           child: TabBar(
                                    //             isScrollable: true,
                                    //             tabAlignment:
                                    //                 TabAlignment.start,
                                    //             labelColor:
                                    //                 AppColor.redColor,
                                    //             //unselectedLabelStyle:TextStyle(color: Colors.black),
                                    //             automaticIndicatorColorAdjustment:
                                    //                 true,
                                    //             //labelStyle: TextStyle(color: Colors.black),
                                    //             //enableFeedback: true,
                                    //             //isScrollable: true,
                                    //
                                    //             controller: tabController,
                                    //             indicatorColor: Colors
                                    //                 .red, // Customize underline color
                                    //             tabs: tabsNameList
                                    //                 .map(
                                    //                   (String tab) => Tab(
                                    //                     text: tab,
                                    //                   ),
                                    //                 )
                                    //                 .toList(),
                                    //           ),
                                    //         ),
                                    //         Expanded(
                                    //           child: TabBarView(
                                    //             controller: tabController,
                                    //             children: tabList,
                                    //           ),
                                    //         ),
                                    //       ],
                                    //     ),
                                    //   ),
                                    // ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget toggleSwitch() => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2),
        child: Align(
          alignment: Alignment.centerLeft,
          child: ToggleSwitch(
            minHeight: 37,
            minWidth: 160,
            initialLabelIndex: tabIndex,
            activeBgColor: const [
              AppColor.redDarkColor,
              AppColor.redColor,
            ],
            inactiveBgColor: AppColor.whiteColor,
            totalSwitches: 3,
            multiLineText: true,
            customTextStyles: [
              GoogleFonts.lato(
                textStyle: const TextStyle(fontSize: 16, letterSpacing: -0.4, fontWeight: AppSize.fw500),
              ),
            ],
            labels: const ['ATM Details', 'Ticket Details', 'Photo/Video Gallery'],
            onToggle: (index) {
              ///print('switched to: $index');
              setState(() {
                tabIndex = index!;
              });
              switch (index) {
                case 0:
                  break;
                case 1:
                  // Navigator.push(
                  //   context,
                  //   MaterialPageRoute(
                  //     builder: (context) => const TicketDetailsScreen(),
                  //   ),
                  // );
                  break;
                case 2:
                  // Navigator.push(
                  //     context,
                  //     MaterialPageRoute(
                  //         builder: (context) => const MediaDetailsScreen()));
                  break;
              }
            },
          ),
        ),
      );

  Widget atmDetailsTabBody() => ToggleSwitch(
        minHeight: 50,
        minWidth: MediaQuery.of(context).size.width,
        initialLabelIndex: 0,
        activeBgColor: const [
          AppColor.redDarkColor,
          AppColor.redColor,
        ],
        inactiveBgColor: AppColor.whiteColor,
        totalSwitches: 8,
        multiLineText: true,
        customTextStyles: [
          GoogleFonts.lato(
            textStyle: const TextStyle(fontSize: 15, letterSpacing: -0.4, fontWeight: AppSize.fw600),
          ),
        ],
        labels: const [
          'Site Details',
          'Customer Details',
          'Project Details',
          'Machine Details',
          'Asset Details',
          'Configuration Details',
          'Connection & Network Details',
          'Sourcing Details',
        ],
        onToggle: (index) {
          ///print('switched to: $index');
          ///
          switch (index) {
            case 0:
              break;
            case 1:
              // Navigator.push(
              //     context,
              //     MaterialPageRoute(
              //         builder: (context) => TicketDetailsScreen()));
              break;
            case 2:
              break;
          }
        },
      );

  Widget chartsWidgets() {
    double percentage = 0.0;
    int atmCount = 0;
    // lastUpdateMTDDateTime = _getLastUpdateDateTime();
    if (!mtdUptimeLoader && ceMTDUptimeJson != null) {
      //double number = ceMTDUptimeJson['atmMtdUptime'] ?? 0;
      percentage = ceMTDUptimeJson['atmMtdUptime'] ?? 0.0;
      lastUpdateMTDDateTime = ceMTDUptimeJson['lastUpdatedMtdDateTime'] ?? 'N/A';
      //atmCount = ceMTDUptimeJson['currentUptime']['atmCount'] ?? 0;
      // upAtmCount = ceMTDUptimeJson['atmStatusDto']['upAtmCount'] ?? 0;
      // downAtmCount = ceMTDUptimeJson['atmStatusDto']['downAtmCount'] ?? 0;
    }

    int breakDown = 0;
    int service = 0;
    int updated = 0;
    if (!ticketsRaisedLoader && ceRaisedTicketCountJson != null) {
      breakDown = ceRaisedTicketCountJson['breakdown'] ?? 0;
      service = ceRaisedTicketCountJson['service'] ?? 0;
      updated = ceRaisedTicketCountJson['updated'] ?? 0;
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        CurrentUpTimeWidget(
          percentage: percentage,
          upTime: lastUpdateMTDDateTime,
          isData: ceMTDUptimeJson == null,
          isLoader: mtdUptimeLoader,
          atmCount: atmCount,
        ),
        const SizedBox(
          width: 14,
        ),
        TicketRaisedsWidget(
          breakDown: breakDown,
          service: service,
          isLoader: ticketsRaisedLoader,
          updated: updated,
          isData: ceRaisedTicketCountJson == null,
        ),
        // const SizedBox(
        //   width: 20,
        // ),
        // MachinesWidget(
        //   upMachines: upAtmCount,
        //   downMachines: downAtmCount,
        // ),
        const SizedBox(
          width: 14,
        ),
        Expanded(
          child: Container(),
        ),
        Expanded(
          child: Container(),
        )
      ],
    );
  }

  // initData() async {
  //   final raisedTicketsTemp = await RaisedTicket.apiCall();
  //   if (raisedTicketsTemp == null) {
  //     Fluttertoast.showToast(msg: 'Something went wrong');
  //     return;
  //   }
  //   List raisedTickets = [];
  //
  //   if (raisedTicketsTemp.isNotEmpty) {
  //     raisedTickets = jsonDecode(raisedTicketsTemp);
  //     ref.watch(raisedTicketsController).raisedTickets = raisedTickets;
  //     ref.watch(raisedTicketsController).notifyListeners();
  //   }
  // }
}
