import 'dart:convert';
import 'dart:developer';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/Data/Local/shared_preference.dart';
import 'package:ops360/Utils/Constants/colors.dart';
import 'package:ops360/Utils/Constants/size.dart';
import 'package:ops360/Utils/navigation_service.dart';
import 'package:ops360/Utils/sidebar_stack_container/sidebar_stack_container.dart';
import 'package:ops360/View/CM/Controllers/side_bar_controller.dart';
import 'package:ops360/View/CM/View/Screens/CE_Details/Widgets/number_of_ticket_screen.dart';
import 'package:ops360/View/CM/View/Screens/Home/Widget/Charts_Card_Widgets/current_uptime_widget.dart';
import 'package:ops360/View/CM/View/Screens/Home/Widget/Charts_Card_Widgets/ticket_raised_widget.dart';
import 'package:ops360/View/CM/View/Sidebar/cm_sidebar_widget.dart';
import 'package:ops360/View/CM/riverpod_controllers.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';
import 'package:ops360/models/graph_active_machines_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../Common_Widgets/back_button.dart';
import '../../../../../Data/Remote/Network/retrofit/api_calls.dart';
import '../../../../../Utils/utils.dart';
import '../../../../../commons/download_file/download_file.dart';
import '../../../../../models/get_mtd_data_single_user_model.dart';
import '../../../../../models/smapti_deatils_model.dart';
import '../Home/Widget/Charts_Card_Widgets/machines_widget.dart';


import 'model/machine_count_response.dart';
import 'model/uptime_trend_model.dart' as utdm;

@RoutePage()
class CeDetailsScreen extends ConsumerStatefulWidget {
  final String name;
  final String userId;
  static const String route = '/ce_details';
  CeDetailsScreen({
    super.key,
    @QueryParam('name') this.name = '',
    @QueryParam('userId') this.userId = '',
  });

  @override
  _CeDetailsScreenState createState() => _CeDetailsScreenState();
}

class _CeDetailsScreenState extends ConsumerState<CeDetailsScreen> with SingleTickerProviderStateMixin {
  ScrollController scrollController = ScrollController(initialScrollOffset: -1, keepScrollOffset: true);
  ScrollController horizontalScrollController = ScrollController(initialScrollOffset: -1, keepScrollOffset: true);
  ScrollController verticalScrollController = ScrollController(initialScrollOffset: -1, keepScrollOffset: true);
  double percentage = 0.0;
  bool loadLocalData = true;
  int atmCount = 0;
  int upAtmCount = 0;
  int downAtmCount = 0;
  int breakDown = 0;
  int service = 0;
  int updated = 0;
  String name = "";
  String userId = "";
  bool _isExpanded = false;
  bool isSamptiDetailsLoaded = false;
  bool isMachinesLoaded = false;
  SmaptiDetailsModel? _ticketSamptiDetailsResponseModel;
  bool _isFloatIcon = false;
  bool _isAddFloatIcon = false;
  MachineCountResponse? _machineCountResponse;
  // late AnimationController _controller;

  void _toggleExpansion() {
    setState(() {
      _isExpanded = !_isExpanded;
      //  _isExpanded ? _controller.forward() : _controller.reverse();
    });
  }

  List<BankData> _ATMDataListMain = [];
  TextEditingController ticketSearchController = TextEditingController(text: '');
  List<BankData> _ATMDataList = [];

  List<BankData> selectedEmps = [];
  bool isDataFetch = false;
  Map<String, dynamic> ceDetails = {
    "userDisplayName": "NA",
    "dateOfBirth": "NA",
    "postalAddress": "NA",
    "mobileNo": "NA",
    "employeeCode": "NA",
    "circleArea": null,
    "userEmail": "NA",
    "userPhotoPath": "NA"
  };
  var ceMTDUptimeJson;
  bool isMTDLoader = true;
  var getActiveMachine;
  bool isActiveMachineLoader = true;
  var ceRaisedTicketCountJson;
  bool isRaisedTicketLoader = true;
  bool isCsvFileDownloaded = false;
  bool isExcelFileDownloaded = false;
  bool _isDateLoaded = true;
  utdm.UpTImeTrendResponse? upTImeTrendResponse;
  bool isAtmDataLoading = false;

  @override
  void initState() {
    super.initState();
    initData();
    // _controller = AnimationController(
    //   duration: const Duration(milliseconds: 300),
    //   vsync: this,
    // );
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    final currentRoute = ModalRoute.of(context)?.settings.name;
    print("currentRoute ${currentRoute}");

    Map<String, dynamic> ceDetailsTemp = ref.watch(cePersonalDetailsController).cePersonalDetails;
    ceDetails = ceDetailsTemp;
    print('build ceDetails---> $ceDetails');

    return Scaffold(
      backgroundColor: const Color(0XFFF2F2F2),

      floatingActionButton: Stack(
        children: [
          if (_isAddFloatIcon)
            Positioned(
              bottom: 120.px,
              right: 10.px,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                width: 205.px,
                //height: 48.px,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8.px),
                  boxShadow: [
                    const BoxShadow(
                      color: Colors.black12,
                      blurRadius: 8,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    GestureDetector(
                        onTap: () {
                          print('XLS Option Selected');
                        },
                        child: Text(
                          "Initiate a temp CE mapping",
                          style: GoogleFonts.lato(
                            letterSpacing: -0.4.px,
                            color: AppColor.redColor,
                            fontSize: 12.px,
                            fontWeight: AppSize.fw600,
                          ),
                        )),
                    const Divider(
                      color: AppColor.greyColor,
                      thickness: 2,
                    ),
                    const SizedBox(width: 16),
                    GestureDetector(
                        onTap: () {},
                        child: Text(
                          "Initiate a CE mapping",
                          style: GoogleFonts.lato(
                            letterSpacing: -0.4.px,
                            color: AppColor.redColor,
                            fontSize: 12.px,
                            fontWeight: AppSize.fw600,
                          ),
                        ))
                  ],
                ),
              ),
            ),
          Positioned(
            bottom: 60.px,
            right: 10.px,
            child: SizedBox(
              height: 48.px,
              width: 48.px,
              child: FloatingActionButton(
                backgroundColor: _isAddFloatIcon ? AppColor.blackColor : AppColor.redColor,
                shape: const CircleBorder(),
                onPressed: () {
                  setState(() {
                    _isAddFloatIcon = !_isAddFloatIcon;
                  });
                },
                child: _isAddFloatIcon
                    ? SvgPicture.asset(
                        "assets/images/close_icon.svg",
                        color: AppColor.whiteColor,
                      )
                    : SvgPicture.asset("assets/images/add.svg"),
              ),
            ),
          ),
          if (_isFloatIcon)
            Positioned(
              bottom: 10.px,
              right: 70.px,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                width: 195.px,
                //height: 48.px,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8.px),
                  boxShadow: [
                    const BoxShadow(
                      color: Colors.black12,
                      blurRadius: 8,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: IntrinsicHeight(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      isExcelFileDownloaded
                          ? const SmallCircularLoader(
                              //   color: AppColor.redColor,
                              )
                          : GestureDetector(
                              onTap: () {
                                print('XLS Option Selected');
                                downLoadExcelFile();
                              },
                              child: Row(
                                children: [
                                  SvgPicture.asset("assets/images/xls.svg"),
                                  Text(
                                    ".XLx",
                                    style: GoogleFonts.lato(
                                      letterSpacing: -0.4.px,
                                      color: AppColor.redColor,
                                      fontSize: 17.px,
                                      fontWeight: AppSize.fw600,
                                    ),
                                  )
                                ],
                              ),
                            ),
                      const VerticalDivider(
                        color: AppColor.greyColor,
                        thickness: 2,
                      ),
                      const SizedBox(width: 16),
                      isCsvFileDownloaded
                          ? const SmallCircularLoader(
                              //   color: AppColor.redColor,
                              )
                          : GestureDetector(
                              onTap: () {
                                setState(() {
                                  downLoadCSVFile();
                                });
                              },
                              child: Row(
                                children: [
                                  SvgPicture.asset("assets/images/csv.svg"),
                                  Text(
                                    ".CSV",
                                    style: GoogleFonts.lato(
                                      letterSpacing: -0.4.px,
                                      color: AppColor.redColor,
                                      fontSize: 17.px,
                                      fontWeight: AppSize.fw600,
                                    ),
                                  )
                                ],
                              ),
                            )
                    ],
                  ),
                ),
              ),
            ),
          Positioned(
            bottom: 0.px,
            right: 10.px,
            child: SizedBox(
              height: 48.px,
              width: 48.px,
              child: FloatingActionButton(
                backgroundColor: _isFloatIcon ? AppColor.blackColor : AppColor.whiteColor,
                shape: CircleBorder(
                  side: BorderSide(color: _isFloatIcon ? AppColor.blackColor : AppColor.redColor, width: 2),
                ),
                onPressed: () {
                  setState(() {
                    _isFloatIcon = !_isFloatIcon;
                  });
                },
                child: _isFloatIcon
                    ? SvgPicture.asset(
                        "assets/images/close_icon.svg",
                        color: AppColor.whiteColor,
                      )
                    : SvgPicture.asset("assets/images/download.svg"),
              ),
            ),
          )
        ],
      ),

      /// Will be added in next phase
      // floatingActionButton:

      // Column(
      //   mainAxisSize: MainAxisSize.min,
      //   children: [
      //
      //     GestureDetector(
      //       onTap: _toggleExpansion,
      //       child: Row(
      //         mainAxisAlignment: MainAxisAlignment.center,
      //         children: [
      //           Transform.rotate(
      //             angle: _controller.value * 3.14, // Rotate 180 degrees
      //             child: Icon(
      //               Icons.arrow_drop_down,
      //               size: 30,
      //             ),
      //           ),
      //           SizedBox(width: 8),
      //           Text('Expand/Collapse'),
      //         ],
      //       ),
      //     ),
      //     SizeTransition(
      //       sizeFactor: CurvedAnimation(
      //         parent: _controller,
      //         curve: Curves.fastOutSlowIn,
      //       ),
      //       child: Container(
      //         margin: const EdgeInsets.only(top: 16),
      //         padding: const EdgeInsets.all(16),
      //         color: Colors.blue,
      //         child: Text(
      //           'Expanded Content',
      //           style: TextStyle(color: Colors.white, fontSize: 18),
      //         ),
      //       ),
      //     ),
      //   ],
      // ),
      ///Need to unComment this after R&D
      // Row(
      //   mainAxisSize: MainAxisSize.min,
      //   children: [
      //     Visibility(
      //       visible: _isExpanded,
      //       child: GestureDetector(
      //         onTap: (){
      //           downLoadExcelFile();
      //         },
      //         child: Row(
      //           mainAxisAlignment: MainAxisAlignment.start,
      //           mainAxisSize: MainAxisSize.min,
      //           children: [const Icon(Icons.download_for_offline_sharp,color: ColorWrapper.redColor,), const SizedBox(width: 7,),Text(".CSV",style: TextStyleWrapper.textStyle500(fontSize: 13,color: ColorWrapper.redColor,),)],),
      //       ),
      //     ),
      //     SizedBox(width: 7,),
      //     Visibility(
      //       visible: _isExpanded,
      //       child: GestureDetector(
      //         onTap: (){
      //           downLoadCSVFile();
      //         },
      //         child: Row(
      //           mainAxisAlignment: MainAxisAlignment.start,
      //           mainAxisSize: MainAxisSize.min,
      //           children: [const Icon(Icons.download_for_offline_sharp,color: ColorWrapper.redColor,), const SizedBox(width: 7,),Text(".CSV",style: TextStyleWrapper.textStyle500(fontSize: 13,color: ColorWrapper.redColor,),)],),
      //       ),
      //     ),
      //     SizedBox(width: 7,),
      //     GestureDetector(onTap: (){
      //     _toggleExpansion();
      //     }, child: Container(
      //         height: 50,
      //         width: 50,
      //         decoration: BoxDecoration(color: ColorWrapper.redColor,borderRadius: BorderRadius.circular(50),),
      //         padding: EdgeInsets.all(8.0),
      //         alignment: Alignment.center,
      //         child: Icon(Icons.add,color: const Color(0XFFF2F2F2),size: 26,)),),
      //   ],
      // ),

      // CustomButton(onTap: (){}, text: 'Hello', buttonColor: Utils.mixColors(Color(0XFFFF4C4C), Color(0XFFD63D3D),0.9),width: 70,),
      body: loadLocalData
          ? const Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SmallCircularLoader(
                      //   color: AppColor.redColor,
                      ),
                  const SizedBox(
                    width: 10,
                  ),
                  Text("Please wait while fetching data...")
                ],
              ),
            )
          : Column(
              children: [
                Container(
                  margin: EdgeInsets.only(top: 24.px),
                  child: Row(
                    children: [
                      Expanded(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            CustomBackButton(
                              buildContext: context,
                              onTap: () {
                                context.router.navigate(const DashboardRoute());
                              },
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  "${name}’s Details ",
                                  style: GoogleFonts.lato(
                                    textStyle: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: AppSize.fw600,
                                        color: Color(0XFF2D2D2D),
                                        letterSpacing: -0.4),
                                  ),
                                ),
                                Text(
                                  "Find below all the details of ${name}",
                                  style: GoogleFonts.lato(
                                    textStyle: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: AppSize.fw400,
                                        color: ColorWrapper.greyColor,
                                        letterSpacing: -0.4),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      // Text(
                      //   "Number of CEs: ",
                      //   style: GoogleFonts.lato(
                      //     textStyle: const TextStyle(
                      //       fontSize: 13,
                      //       fontWeight: AppSize.fw400,
                      //       color: Color(0XFF2D2D2D),
                      //     ),
                      //   ),
                      // ),
                      // Text(
                      //   "20",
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
                ),
                Expanded(
                  child: RawScrollbar(
                    thumbVisibility: true,
                    controller: scrollController,
                    thumbColor: Colors.grey[800],
                    child: SingleChildScrollView(
                      controller: scrollController,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 5, right: 20, top: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const SizedBox(
                              height: 16,
                            ),
                            chartsWidgets(),
                            const SizedBox(height: 20),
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
                                padding: const EdgeInsets.all(20),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Personal Details',
                                      style: GoogleFonts.lato(
                                        textStyle: const TextStyle(
                                            fontSize: 17,
                                            fontWeight: AppSize.fw600,
                                            color: Color(0XFF2D2D2D),
                                            letterSpacing: -0.4),
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 16,
                                    ),
                                    Row(children: [
                                      getTitleCard('Channel Executives Name', ceDetails['userDisplayName'] ?? "NA"),
                                      const SizedBox(
                                        width: 10,
                                      ),

                                      ///Hide For Temp Reason
                                      getTitleCard('Date of Birth', '${ceDetails['dateOfBirth'] ?? "NA"}'),
                                      const SizedBox(
                                        width: 10,
                                      ),
                                      getTitleCard(
                                          'Postal Address (Base Address)', '${ceDetails['postalAddress'] ?? "NA"}'),
                                      const SizedBox(
                                        width: 10,
                                      ),
                                      getTitleCard('Mobile Number', '${ceDetails['mobileNo'] ?? "NA"}'),
                                    ]),
                                    const SizedBox(
                                      height: 26,
                                    ),
                                    Text(
                                      'Official Details',
                                      style: GoogleFonts.lato(
                                        textStyle: const TextStyle(
                                          fontSize: 17,
                                          fontWeight: AppSize.fw600,
                                          color: Color(0XFF2D2D2D),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 16,
                                    ),
                                    Row(children: [
                                      getTitleCard('Employee ID', '${ceDetails['employeeCode'] ?? "NA"}'),
                                      const SizedBox(
                                        width: 10,
                                      ),
                                      getTitleCard('Circle/Area', '${ceDetails['circleArea'] ?? "NA"}'),
                                      const SizedBox(
                                        width: 10,
                                      ),
                                      getTitleCard('Email ID', '${ceDetails['userEmail'] ?? "NA"}'),
                                      const SizedBox(
                                        width: 10,
                                      ),
                                      getTitleCard('', ''),
                                      const SizedBox(
                                        width: 10,
                                      ),
                                      // getTitleCard('', ''),
                                    ]),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "ATM Details",
                                  style: GoogleFonts.lato(
                                    textStyle: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: AppSize.fw600,
                                      letterSpacing: -0.4,
                                      color: Color(0XFF2D2D2D),
                                    ),
                                  ),
                                ),
                                Row(
                                  children: [
                                    Text(
                                      "Number of ATM:",
                                      style: GoogleFonts.lato(
                                        textStyle: const TextStyle(
                                          fontSize: 13,
                                          letterSpacing: -0.4,
                                          fontWeight: AppSize.fw400,
                                          color: Color(0XFF2D2D2D),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 4.px,
                                    ),
                                    Text(
                                      "${_ATMDataList.length}",
                                      style: GoogleFonts.lato(
                                        textStyle: const TextStyle(
                                          fontSize: 13,
                                          letterSpacing: -0.4,
                                          fontWeight: AppSize.fw400,
                                          color: ColorWrapper.primaryColor,
                                        ),
                                      ),
                                    ),
                                  ],
                                )
                              ],
                            ),
                            const SizedBox(
                              height: 4,
                            ),
                            Text(
                              "Summary of list of ATMs assigned to the Channel Engineer ",
                              style: GoogleFonts.lato(
                                textStyle: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: AppSize.fw400,
                                    color: ColorWrapper.greyColor,
                                    letterSpacing: -0.4),
                              ),
                            ),

                            //     // Row(
                            //     //   children: [
                            //     //     Text(
                            //     //       "Number of ATM:",
                            //     //       style: GoogleFonts.lato(
                            //     //         textStyle: const TextStyle(
                            //     //           fontSize: 13,
                            //     //           fontWeight: AppSize.fw400,
                            //     //           color: Color(0XFF2D2D2D),
                            //     //         ),
                            //     //       ),
                            //     //     ),
                            //     //     Text(
                            //     //       "${_ATMDataList.length}",
                            //     //       style: GoogleFonts.lato(
                            //     //         textStyle: const TextStyle(
                            //     //           fontSize: 13,
                            //     //           fontWeight: AppSize.fw600,
                            //     //           color: Color(0XFFFF0026),
                            //     //         ),
                            //     //       ),
                            //     //     ),
                            //     //   ],
                            //     // ),
                            //   ],
                            // ),
                            // getCustomecard('filter', 'Filter'),
                            const SizedBox(height: 10),
                            Row(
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
                                    child: getCustomecard('filter', 'Filter')),
                                const SizedBox(width: 10),
                                getCustomecard('search', 'Search by ATM ID,Bank Name, Address'),
                              ],
                            ),
                            // Row(
                            //   children: [
                            //     // getCustomecard('sort', 'Sort by'),
                            //     const SizedBox(width: 10),
                            //     // getCustomecard('filter', 'Filter'),
                            //     const SizedBox(width: 10),
                            //
                            //   ],
                            // ),
                            Visibility(visible: isSortButtonActivated, child: sortByFilters()),
                            const SizedBox(height: 10),
                            Container(
                              width: 1252.px,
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
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  // SizedBox(
                                  //   width: size.width,
                                  //   child: RawScrollbar(
                                  //     controller: horizontalScrollController,
                                  //     thumbVisibility: true,
                                  //     thumbColor: Colors.grey[800],
                                  //     child: SingleChildScrollView(
                                  //       scrollDirection: Axis.horizontal,
                                  //       controller: horizontalScrollController,
                                  //       child: Column(
                                  //         children: [
                                  //           Row(
                                  //             children: [
                                  //               SizedBox(
                                  //                   width: size.width * .1,
                                  //                   child: getTableHeaderText('ATM ID')),
                                  //               SizedBox(
                                  //                   width: 150,
                                  //                   child: getTableHeaderText('Bank Name')),
                                  //               SizedBox(
                                  //                   width: 100,
                                  //                   child: getTableHeaderText('Grade')),
                                  //               SizedBox(
                                  //                   width: 300,
                                  //                   child:
                                  //                   getTableHeaderText('Address')),
                                  //               SizedBox(
                                  //                   width: 150,
                                  //                   child: getTableHeaderText(
                                  //                       'Machine Status')),
                                  //
                                  //               SizedBox(
                                  //                   width: 150,
                                  //                   child:  getTableHeaderText(
                                  //                       'Transaction Trend')),
                                  //               SizedBox(
                                  //                   width: 150,
                                  //                   child:  getTableHeaderText(
                                  //                       'MTD Txn. Performance')),
                                  //               SizedBox(
                                  //                   width: 150,
                                  //                   child:  getTableHeaderText(
                                  //                       'Last Visited On')),
                                  //             ],
                                  //           )
                                  //         ],
                                  //       ),
                                  //     ),
                                  //   ),
                                  // ),

                                  // const SizedBox(height: 40,),

                                  // Container(height: 10,color: Color(0XFFD9D9D9),),
                                  RawScrollbar(
                                    controller: verticalScrollController,
                                    thumbVisibility: true,
                                    thumbColor: Colors.grey[800],
                                    child: SizedBox(
                                      width: 1252.px,
                                      height: 826.px,
                                      child: SingleChildScrollView(
                                        scrollDirection: Axis.vertical,
                                        controller: verticalScrollController,
                                        child: RawScrollbar(
                                          controller: horizontalScrollController,
                                          thumbVisibility: true,
                                          thumbColor: Colors.grey[800],
                                          child: SingleChildScrollView(
                                              scrollDirection: Axis.horizontal,
                                              controller: horizontalScrollController,
                                              child: isAtmDataLoading
                                                  ? Row(
                                                      mainAxisSize: MainAxisSize.max,
                                                      mainAxisAlignment: MainAxisAlignment.start,
                                                      children: [
                                                        SizedBox(
                                                          width: MediaQuery.of(context).size.width * 0.45,
                                                        ),
                                                        const Center(
                                                          child: SmallCircularLoader(),
                                                        ),
                                                      ],
                                                    )
                                                  : _ATMDataList.isEmpty
                                                      ? Container(
                                                          color: Colors.transparent,
                                                          width: MediaQuery.of(context).size.width,
                                                          child: Row(
                                                            children: [
                                                              const Spacer(),
                                                              Text(
                                                                "No Data Found",
                                                                style: GoogleFonts.lato(
                                                                  textStyle: const TextStyle(
                                                                    fontSize: 16,
                                                                    fontWeight: AppSize.fw600,
                                                                    color: Color(0XFF2D2D2D),
                                                                  ),
                                                                ),
                                                              ),
                                                              const Spacer()
                                                            ],
                                                          ),
                                                        )
                                                      : DataTable(
                                                          headingRowColor:
                                                              MaterialStateProperty.all(const Color(0XFFD9D9D9)),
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
                                                          columns: [
                                                            DataColumn(
                                                                label: Container(
                                                              height: 60.px,
                                                              width: 124.px,
                                                              padding: EdgeInsets.only(
                                                                  left: 16.px, right: 8.px, top: 8.px, bottom: 8.px),
                                                              child: getHeaderText('ATM ID'),
                                                            )),
                                                            DataColumn(
                                                                label: Container(
                                                              height: 60.px,
                                                              width: 120.px,
                                                              padding: EdgeInsets.only(
                                                                  left: 16.px, right: 8.px, top: 8.px, bottom: 8.px),
                                                              child: getHeaderText('Bank Name'),
                                                            )),
                                                            DataColumn(
                                                                label: Container(
                                                              height: 60.px,
                                                              width: 60.px,
                                                              padding: EdgeInsets.only(
                                                                  left: 8.px, right: 8.px, top: 8.px, bottom: 8.px),
                                                              child: getHeaderText('Grade'),
                                                            )),
                                                            DataColumn(
                                                                label: Container(
                                                              height: 60.px,
                                                              width: 220.px,
                                                              padding: EdgeInsets.only(
                                                                  left: 8.px, right: 8.px, top: 8.px, bottom: 8.px),
                                                              child: getHeaderText('Address'),
                                                            )),
                                                            DataColumn(
                                                                label: Container(
                                                              height: 60.px,
                                                              width: 136.px,
                                                              padding: EdgeInsets.only(
                                                                  left: 8.px, right: 8.px, top: 8.px, bottom: 8.px),
                                                              child: getHeaderText('Machine\nStatus'),
                                                            )),
                                                            DataColumn(
                                                                label: Container(
                                                              height: 60.px,
                                                              width: 80.px,
                                                              padding: EdgeInsets.only(
                                                                  left: 8.px, right: 8.px, top: 8.px, bottom: 8.px),
                                                              child: getHeaderText('Open\nTickets'),
                                                            )),
                                                            DataColumn(
                                                                label: Container(
                                                              height: 60.px,
                                                              width: 124..px,
                                                              padding: EdgeInsets.only(
                                                                  left: 8.px, right: 8.px, top: 8.px, bottom: 8.px),
                                                              child: getHeaderText('Error\nCategory'),
                                                            )),
                                                            DataColumn(
                                                                label: Container(
                                                              height: 60.px,
                                                              width: 100..px,
                                                              padding: EdgeInsets.only(
                                                                  left: 8.px, right: 8.px, top: 8.px, bottom: 8.px),
                                                              child: getHeaderText('Ownership'),
                                                            )),
                                                            DataColumn(
                                                                label: Container(
                                                              height: 60.px,
                                                              width: 94..px,
                                                              padding: EdgeInsets.only(
                                                                  left: 8.px, right: 8.px, top: 8.px, bottom: 8.px),
                                                              child: getHeaderText('Ticket\nAging'),
                                                            )),
                                                            DataColumn(
                                                                label: Container(
                                                              height: 60.px,
                                                              width: 70..px,
                                                              padding: EdgeInsets.only(
                                                                  left: 8.px, right: 8.px, top: 8.px, bottom: 8.px),
                                                              child: getHeaderText('Transaction\nTrend'),
                                                            )),
                                                            DataColumn(
                                                                label: Container(
                                                              height: 60.px,
                                                              width: 90.px,
                                                              padding: EdgeInsets.only(
                                                                  left: 8.px, right: 8.px, top: 8.px, bottom: 8.px),
                                                              child: getHeaderText('Uptime\nStatus'),
                                                            )),
                                                            DataColumn(
                                                                label: Container(
                                                              height: 60.px,
                                                              width: 94.px,
                                                              padding: EdgeInsets.only(
                                                                  left: 8.px, right: 8.px, top: 8.px, bottom: 8.px),
                                                              child: getHeaderText('Uptime\nTrend'),
                                                            )),
                                                            DataColumn(
                                                                label: Container(
                                                              height: 60.px,
                                                              width: 96.px,
                                                              padding: EdgeInsets.only(
                                                                  left: 8.px, right: 8.px, top: 8.px, bottom: 8.px),
                                                              child: getHeaderText('MTD Txn.\nPerformance'),
                                                            )),
                                                            DataColumn(
                                                                label: Container(
                                                              height: 60.px,
                                                              width: 94.px,
                                                              padding: EdgeInsets.only(
                                                                  left: 8.px, right: 8.px, top: 8.px, bottom: 8.px),
                                                              child: getHeaderText('MTD\nUptime'),
                                                            )),
                                                            DataColumn(
                                                                label: Container(
                                                              height: 60.px,
                                                              width: 150.px,
                                                              padding: EdgeInsets.only(
                                                                  left: 8.px, right: 8.px, top: 8.px, bottom: 8.px),
                                                              child: getHeaderText('Name of\nChannel Executive'),
                                                            )),
                                                            DataColumn(
                                                                label: Container(
                                                              height: 60.px,
                                                              width: 150.px,
                                                              padding: EdgeInsets.only(
                                                                  left: 8.px, right: 8.px, top: 8.px, bottom: 8.px),
                                                              child: getHeaderText('Last Visited\nOn'),
                                                            )),
                                                            DataColumn(
                                                                label: Container(
                                                              height: 60.px,
                                                              width: 70.px,
                                                              padding: EdgeInsets.only(
                                                                  left: 8.px, right: 8.px, top: 8.px, bottom: 8.px),
                                                              child: getHeaderText(""),
                                                            ))
                                                          ],
                                                          rows: _ATMDataList.map((data) {
                                                            /// it will be uncommented for production
                                                            // String? uptimeTrend = "";
                                                            // if(_isDateLoaded || isAtmDataLoading){
                                                            //   uptimeTrend = "";
                                                            // }else{
                                                            //   for(utdm.Datum v in upTImeTrendResponse?.data ?? []){
                                                            //     if(v.atmId == data.atmId){
                                                            //       uptimeTrend = v.uptimeTrend == null ? "NA" : v.uptimeTrend.toString();
                                                            //     }
                                                            //   }
                                                            // }
                                                            return DataRow(
                                                                color: MaterialStateProperty.all(Colors.white),
                                                                selected: selectedEmps.contains(data),
                                                                cells: [
                                                                  DataCell(Container(
                                                                    //width: 130.px,
                                                                    height: 70.px,
                                                                    padding: EdgeInsets.only(
                                                                        left: 16.px,
                                                                        right: 8.px,
                                                                        top: 12.px,
                                                                        bottom: 12.px),
                                                                    // child: getSubHeaderText(
                                                                    //     data.atmId,
                                                                    //     isOnTapEnabled:
                                                                    //     false),
                                                                    child: Tooltip(
                                                                        message: "double tap to copy",
                                                                        textAlign: TextAlign.right,
                                                                        preferBelow: false,
                                                                        excludeFromSemantics: false,
                                                                        verticalOffset: 10,
                                                                        child: InkWell(
                                                                          onTap: () async {
                                                                            final SharedPreferences prefs =
                                                                                await SharedPreferences.getInstance();
                                                                            prefs.setString("atmId", data.atmId);
                                                                            print("ATMIATMIDATMID");
                                                                            // ref.watch(sideBarController).openIndex = 12;
                                                                            //
                                                                            // ref.watch(sideBarController).expOpen = 12;
                                                                            // ref.watch(sideBarController).showMenu = false;
                                                                            // ref.watch(sideBarController).notifyListeners();
                                                                            // context.pushRoute(A);
                                                                            context.router.push(AtmDetailsRoute(
                                                                              atmId: data.atmId,
                                                                              ceName: widget.name,
                                                                              lastUpdatedDate: DateTimeFormatter()
                                                                                  .getCurrentDateTime(),
                                                                              userId: widget.userId,
                                                                            ));
                                                                            // Navigator.push(
                                                                            //     context,
                                                                            //     MaterialPageRoute(
                                                                            //         builder: (context) =>
                                                                            //             AtmDetailsScreen()));
                                                                          },
                                                                          onDoubleTap: () {
                                                                            Clipboard.setData(
                                                                                ClipboardData(text: data.atmId));
                                                                            ScaffoldMessenger.of(context).showSnackBar(
                                                                              const SnackBar(
                                                                                  content: Text('Copied to clipboard')),
                                                                            );
                                                                          },
                                                                          child: Text(
                                                                              data.atmId == null || data.atmId.isEmpty
                                                                                  ? "N/A"
                                                                                  : data.atmId,
                                                                              // maxLines: 1,
                                                                              // overflow: TextOverflow.ellipsis,
                                                                              style: GoogleFonts.lato(
                                                                                  fontSize: 15.px,
                                                                                  fontWeight: AppSize.fw400,
                                                                                  letterSpacing: -0.4.px,
                                                                                  color: const Color(0XFF2D2D2D))),
                                                                        )),
                                                                  )), //ATMID
                                                                  DataCell(Container(
                                                                    // width: 120.px,
                                                                    height: 70.px,
                                                                    padding: EdgeInsets.only(
                                                                        left: 16.px,
                                                                        right: 8.px,
                                                                        top: 12.px,
                                                                        bottom: 12.px),
                                                                    // child: getSubHeaderText(
                                                                    //     data.atmId,
                                                                    //     isOnTapEnabled:
                                                                    //     false),
                                                                    child: Tooltip(
                                                                        message: "double tap to copy",
                                                                        textAlign: TextAlign.right,
                                                                        preferBelow: false,
                                                                        excludeFromSemantics: false,
                                                                        verticalOffset: 10,
                                                                        child: InkWell(
                                                                          onDoubleTap: () {
                                                                            Clipboard.setData(
                                                                                ClipboardData(text: data.bankName));
                                                                            ScaffoldMessenger.of(context).showSnackBar(
                                                                              const SnackBar(
                                                                                  content: Text('Copied to clipboard')),
                                                                            );
                                                                          },
                                                                          child: Text(
                                                                              data.bankName == null ||
                                                                                      data.bankName.isEmpty
                                                                                  ? "N/A"
                                                                                  : data.bankName,
                                                                              // maxLines: 1,
                                                                              // overflow: TextOverflow.ellipsis,
                                                                              style: GoogleFonts.lato(
                                                                                  fontSize: 15.px,
                                                                                  fontWeight: AppSize.fw400,
                                                                                  letterSpacing: -0.4.px,
                                                                                  color: const Color(0XFF2D2D2D))),
                                                                        )),
                                                                  )),
                                                                  DataCell(Builder(
                                                                    builder: (ctx) {
                                                                      String svg = 'assets/grade/new_grade.svg';
                                                                      if (data.grade == 'Gold') {
                                                                        svg = "assets/grade/gold_grade.svg";
                                                                      } else if (data.grade == "Bronze") {
                                                                        svg = "assets/grade/bronze_grade.svg";
                                                                      } else if (data.grade == "Platinum") {
                                                                        svg = "assets/grade/platinum_grade.svg";
                                                                      } else if (data.grade == "Silver") {
                                                                        svg = "assets/grade/silver_grade.svg";
                                                                      } else if (data.grade == "New") {
                                                                        svg = "assets/grade/new_grade.svg";
                                                                      } else if (data.grade == "Presidential") {
                                                                        svg = "assets/grade/presidental_grade.svg";
                                                                      }
                                                                      return Container(
                                                                        height: 70.px,
                                                                        width: 60.px,
                                                                        padding: EdgeInsets.all(8.px),
                                                                        child: SvgPicture.asset(svg),
                                                                      );
                                                                    },
                                                                  )),
                                                                  DataCell(Container(
                                                                    width: 220.px,
                                                                    height: 70.px,
                                                                    padding: EdgeInsets.only(
                                                                        left: 8.px,
                                                                        right: 8.px,
                                                                        top: 4.px,
                                                                        bottom: 4.px),
                                                                    // child: getSubHeaderText(
                                                                    //     data.atmId,
                                                                    //     isOnTapEnabled:
                                                                    //     false),
                                                                    child: Tooltip(
                                                                        message: "double tap to copy",
                                                                        textAlign: TextAlign.right,
                                                                        preferBelow: false,
                                                                        excludeFromSemantics: false,
                                                                        verticalOffset: 10,
                                                                        child: InkWell(
                                                                          onDoubleTap: () {
                                                                            Clipboard.setData(
                                                                                ClipboardData(text: data.address));
                                                                            ScaffoldMessenger.of(context).showSnackBar(
                                                                              const SnackBar(
                                                                                  content: Text('Copied to clipboard')),
                                                                            );
                                                                          },
                                                                          child: Text(
                                                                              data.address == null ||
                                                                                      data.address.isEmpty
                                                                                  ? "N/A"
                                                                                  : data.address,
                                                                              maxLines: 2,
                                                                              // overflow: TextOverflow.ellipsis,
                                                                              style: GoogleFonts.lato(
                                                                                  fontSize: 12.px,
                                                                                  fontWeight: AppSize.fw400,
                                                                                  letterSpacing: -0.4.px,
                                                                                  color: const Color(0XFF2D2D2D))),
                                                                        )),
                                                                  )),
                                                                  DataCell(Container(
                                                                    width: 136.px,
                                                                    height: 70.px,
                                                                    padding: EdgeInsets.only(
                                                                        left: 16.px,
                                                                        right: 8.px,
                                                                        top: 12.px,
                                                                        bottom: 12.px), // child: getSubHeaderText(
                                                                    // child: getSubHeaderText(
                                                                    //     data.atmId,
                                                                    //     isOnTapEnabled:
                                                                    //     false),
                                                                    child: Tooltip(
                                                                        message: "double tap to copy",
                                                                        textAlign: TextAlign.right,
                                                                        preferBelow: false,
                                                                        excludeFromSemantics: false,
                                                                        verticalOffset: 10,
                                                                        child: InkWell(
                                                                          onDoubleTap: () {
                                                                            Clipboard.setData(ClipboardData(
                                                                                text: data.machineStatus));
                                                                            ScaffoldMessenger.of(context).showSnackBar(
                                                                              const SnackBar(
                                                                                  content: Text('Copied to clipboard')),
                                                                            );
                                                                          },
                                                                          child: Text(
                                                                              data.machineStatus == null ||
                                                                                      data.machineStatus.isEmpty
                                                                                  ? "N/A"
                                                                                  : data.machineStatus,
                                                                              maxLines: 2,
                                                                              // overflow: TextOverflow.ellipsis,
                                                                              style: GoogleFonts.lato(
                                                                                  fontSize: 15.px,
                                                                                  fontWeight: AppSize.fw400,
                                                                                  letterSpacing: -0.4.px,
                                                                                  color: const Color(0XFF2D2D2D))),
                                                                        )),
                                                                  )),
                                                                  DataCell(Container(
                                                                    width: 80.px,
                                                                    height: 70.px,
                                                                    padding: EdgeInsets.only(
                                                                        left: 16.px,
                                                                        right: 8.px,
                                                                        top: 12.px,
                                                                        bottom: 12.px), // child: getSubHeaderText(
                                                                    // child: getSubHeaderText(
                                                                    //     data.atmId,
                                                                    //     isOnTapEnabled:
                                                                    //     false),
                                                                    child: Tooltip(
                                                                        message: "double tap to copy",
                                                                        textAlign: TextAlign.right,
                                                                        preferBelow: false,
                                                                        excludeFromSemantics: false,
                                                                        verticalOffset: 10,
                                                                        child: InkWell(
                                                                          onDoubleTap: () {
                                                                            Clipboard.setData(
                                                                                ClipboardData(text: data.openTickets));
                                                                            ScaffoldMessenger.of(context).showSnackBar(
                                                                              const SnackBar(
                                                                                  content: Text('Copied to clipboard')),
                                                                            );
                                                                          },
                                                                          child: Text(
                                                                              data.openTickets == null ||
                                                                                      data.openTickets.isEmpty
                                                                                  ? "N/A"
                                                                                  : data.openTickets,
                                                                              maxLines: 2,
                                                                              // overflow: TextOverflow.ellipsis,
                                                                              style: GoogleFonts.lato(
                                                                                  fontSize: 15.px,
                                                                                  fontWeight: AppSize.fw400,
                                                                                  letterSpacing: -0.4.px,
                                                                                  color: const Color(0XFF2D2D2D))),
                                                                        )),
                                                                  )),
                                                                  DataCell(Container(
                                                                    width: 124.px,
                                                                    height: 70.px,
                                                                    padding: EdgeInsets.only(
                                                                        left: 16.px,
                                                                        right: 8.px,
                                                                        top: 12.px,
                                                                        bottom: 12.px), // child: getSubHeaderText(
                                                                    // child: getSubHeaderText(
                                                                    //     data.atmId,
                                                                    //     isOnTapEnabled:
                                                                    //     false),
                                                                    child: Tooltip(
                                                                        message: "double tap to copy",
                                                                        textAlign: TextAlign.right,
                                                                        preferBelow: false,
                                                                        excludeFromSemantics: false,
                                                                        verticalOffset: 10,
                                                                        child: InkWell(
                                                                          onDoubleTap: () {
                                                                            Clipboard.setData(ClipboardData(
                                                                                text: data.errorCategory));
                                                                            ScaffoldMessenger.of(context).showSnackBar(
                                                                              const SnackBar(
                                                                                  content: Text('Copied to clipboard')),
                                                                            );
                                                                          },
                                                                          child: Text(
                                                                              data.errorCategory == null ||
                                                                                      data.errorCategory.isEmpty
                                                                                  ? "N/A"
                                                                                  : data.errorCategory,
                                                                              maxLines: 2,
                                                                              // overflow: TextOverflow.ellipsis,
                                                                              style: GoogleFonts.lato(
                                                                                  fontSize: 15.px,
                                                                                  fontWeight: AppSize.fw400,
                                                                                  letterSpacing: -0.4.px,
                                                                                  color: const Color(0XFF2D2D2D))),
                                                                        )),
                                                                  )),
                                                                  DataCell(Container(
                                                                    width: 100.px,
                                                                    height: 70.px,
                                                                    padding: EdgeInsets.only(
                                                                        left: 16.px,
                                                                        right: 8.px,
                                                                        top: 12.px,
                                                                        bottom: 12.px), // child: getSubHeaderText(
                                                                    // child: getSubHeaderText(
                                                                    //     data.atmId,
                                                                    //     isOnTapEnabled:
                                                                    //     false),
                                                                    child: Tooltip(
                                                                        message: "double tap to copy",
                                                                        textAlign: TextAlign.right,
                                                                        preferBelow: false,
                                                                        excludeFromSemantics: false,
                                                                        verticalOffset: 10,
                                                                        child: InkWell(
                                                                          onDoubleTap: () {
                                                                            Clipboard.setData(
                                                                                ClipboardData(text: data.Ownership));
                                                                            ScaffoldMessenger.of(context).showSnackBar(
                                                                              const SnackBar(
                                                                                  content: Text('Copied to clipboard')),
                                                                            );
                                                                          },
                                                                          child: Text(
                                                                              data.Ownership == null ||
                                                                                      data.Ownership.isEmpty
                                                                                  ? "N/A"
                                                                                  : data.Ownership,
                                                                              maxLines: 2,
                                                                              // overflow: TextOverflow.ellipsis,
                                                                              style: GoogleFonts.lato(
                                                                                  fontSize: 15.px,
                                                                                  fontWeight: AppSize.fw400,
                                                                                  letterSpacing: -0.4.px,
                                                                                  color: const Color(0XFF2D2D2D))),
                                                                        )),
                                                                  )),
                                                                  DataCell(Container(
                                                                    width: 70.px,
                                                                    height: 70.px,
                                                                    padding: EdgeInsets.only(
                                                                        left: 16.px,
                                                                        right: 8.px,
                                                                        top: 12.px,
                                                                        bottom: 12.px), // child: getSubHeaderText(
                                                                    // child: getSubHeaderText(
                                                                    //     data.atmId,
                                                                    //     isOnTapEnabled:
                                                                    //     false),
                                                                    child: Tooltip(
                                                                        message: "double tap to copy",
                                                                        textAlign: TextAlign.right,
                                                                        preferBelow: false,
                                                                        excludeFromSemantics: false,
                                                                        verticalOffset: 10,
                                                                        child: InkWell(
                                                                          onDoubleTap: () {
                                                                            Clipboard.setData(
                                                                                ClipboardData(text: data.ticketAging));
                                                                            ScaffoldMessenger.of(context).showSnackBar(
                                                                              const SnackBar(
                                                                                  content: Text('Copied to clipboard')),
                                                                            );
                                                                          },
                                                                          child: Text(
                                                                              data.ticketAging == null ||
                                                                                      data.ticketAging.isEmpty
                                                                                  ? "N/A"
                                                                                  : data.ticketAging,
                                                                              maxLines: 2,
                                                                              // overflow: TextOverflow.ellipsis,
                                                                              style: GoogleFonts.lato(
                                                                                  fontSize: 15.px,
                                                                                  fontWeight: AppSize.fw400,
                                                                                  letterSpacing: -0.4.px,
                                                                                  color: const Color(0XFF2D2D2D))),
                                                                        )),
                                                                  )),
                                                                  DataCell(Container(
                                                                    width: 70.px,
                                                                    height: 94.px,
                                                                    padding: EdgeInsets.only(
                                                                        left: 16.px,
                                                                        right: 8.px,
                                                                        top: 12.px,
                                                                        bottom: 12.px), // child: getSubHeaderText(
                                                                    // child: getSubHeaderText(
                                                                    //     data.atmId,
                                                                    //     isOnTapEnabled:
                                                                    //     false),
                                                                    child: Tooltip(
                                                                        message: "double tap to copy",
                                                                        textAlign: TextAlign.right,
                                                                        preferBelow: false,
                                                                        excludeFromSemantics: false,
                                                                        verticalOffset: 10,
                                                                        child: InkWell(
                                                                          onDoubleTap: () {
                                                                            Clipboard.setData(ClipboardData(
                                                                                text: data.transactionTrend));
                                                                            ScaffoldMessenger.of(context).showSnackBar(
                                                                              const SnackBar(
                                                                                  content: Text('Copied to clipboard')),
                                                                            );
                                                                          },
                                                                          child: Text(
                                                                              data.transactionTrend == null ||
                                                                                      data.transactionTrend.isEmpty
                                                                                  ? "N/A"
                                                                                  : '${data.transactionTrend} %',
                                                                              maxLines: 2,
                                                                              // overflow: TextOverflow.ellipsis,
                                                                              style: GoogleFonts.lato(
                                                                                  fontSize: 15.px,
                                                                                  fontWeight: AppSize.fw400,
                                                                                  letterSpacing: -0.4.px,
                                                                                  color: data.transactionTrend
                                                                                          .contains('-')
                                                                                      ? AppColor.redColor
                                                                                      : AppColor.greenFlagColor)),
                                                                        )),
                                                                  )),
                                                                  DataCell(Padding(
                                                                    padding: EdgeInsets.only(
                                                                        left: 0.px,
                                                                        right: 8.px,
                                                                        top: 12.px,
                                                                        bottom: 12.px), // child: getSubHeaderText(
                                                                    child: Container(
                                                                      width: 70.px,
                                                                      height: 94.px,
                                                                      // padding:EdgeInsets.only(left: 16.px,right:8.px, top: 12.px, bottom:12.px),                                                          // child: getSubHeaderText(
                                                                      // child: getSubHeaderText(
                                                                      //     data.atmId,
                                                                      //     isOnTapEnabled:
                                                                      //     false),
                                                                      child: Tooltip(
                                                                          message: "double tap to copy",
                                                                          textAlign: TextAlign.right,
                                                                          preferBelow: false,
                                                                          excludeFromSemantics: false,
                                                                          verticalOffset: 10,
                                                                          child: InkWell(
                                                                            onDoubleTap: () {
                                                                              Clipboard.setData(
                                                                                  ClipboardData(text: data.mtdUptime));
                                                                              ScaffoldMessenger.of(context)
                                                                                  .showSnackBar(
                                                                                const SnackBar(
                                                                                    content:
                                                                                        Text('Copied to clipboard')),
                                                                              );
                                                                            },
                                                                            child: uptimeStatusWidget(data.mtdUptime),
                                                                          )),
                                                                    ),
                                                                  )),
                                                                  DataCell(Container(
                                                                    width: 70.px,
                                                                    height: 94.px,
                                                                    padding: EdgeInsets.only(
                                                                        left: 16.px,
                                                                        right: 8.px,
                                                                        top: 12.px,
                                                                        bottom: 12.px), // child: getSubHeaderText(
                                                                    // child: getSubHeaderText(
                                                                    //     data.atmId,
                                                                    //     isOnTapEnabled:
                                                                    //     false),
                                                                    child: Tooltip(
                                                                        message: "double tap to copy",
                                                                        textAlign: TextAlign.right,
                                                                        preferBelow: false,
                                                                        excludeFromSemantics: false,
                                                                        verticalOffset: 10,
                                                                        child: InkWell(
                                                                          onDoubleTap: () {
                                                                            Clipboard.setData(
                                                                                ClipboardData(text: data.uptimeTrend));
                                                                            ScaffoldMessenger.of(context).showSnackBar(
                                                                              const SnackBar(
                                                                                  content: Text('Copied to clipboard')),
                                                                            );
                                                                          },
                                                                          child: Text("NA",

                                                                              ///for production
                                                                              //uptimeTrend == null || uptimeTrend == "" ? "NA" : uptimeTrend,
                                                                              maxLines: 2,
                                                                              // overflow: TextOverflow.ellipsis,
                                                                              style: GoogleFonts.lato(
                                                                                  fontSize: 15.px,
                                                                                  fontWeight: AppSize.fw400,
                                                                                  letterSpacing: -0.4.px,
                                                                                  color: const Color(0XFF2D2D2D))),
                                                                        )),
                                                                  )),
                                                                  DataCell(Container(
                                                                    width: 70.px,
                                                                    height: 94.px,
                                                                    padding: EdgeInsets.only(
                                                                        left: 8.px,
                                                                        right: 8.px,
                                                                        top: 12.px,
                                                                        bottom: 12.px), // child: getSubHeaderText(
                                                                    //     data.atmId,
                                                                    //     isOnTapEnabled:
                                                                    //     false),
                                                                    child: Tooltip(
                                                                        message: "double tap to copy",
                                                                        textAlign: TextAlign.right,
                                                                        preferBelow: false,
                                                                        excludeFromSemantics: false,
                                                                        verticalOffset: 10,
                                                                        child: InkWell(
                                                                          onDoubleTap: () {
                                                                            Clipboard.setData(ClipboardData(
                                                                                text: data.mtdTxnPerformance));
                                                                            ScaffoldMessenger.of(context).showSnackBar(
                                                                              const SnackBar(
                                                                                  content: Text('Copied to clipboard')),
                                                                            );
                                                                          },
                                                                          child: Row(
                                                                            crossAxisAlignment: CrossAxisAlignment.end,
                                                                            mainAxisAlignment: MainAxisAlignment.start,
                                                                            children: [
                                                                              Text(
                                                                                  data.mtdTxnPerformance == null ||
                                                                                          data.mtdTxnPerformance.isEmpty
                                                                                      ? "N/A"
                                                                                      : '${int.tryParse(data.mtdTxnPerformance!) != null && int.parse(data.mtdTxnPerformance!) >= 0 ? ' ' : ''}${data.mtdTxnPerformance}%',
                                                                                  maxLines: 2,
                                                                                  // overflow: TextOverflow.ellipsis,
                                                                                  style: GoogleFonts.lato(
                                                                                      fontSize: 15.px,
                                                                                      fontWeight: AppSize.fw400,
                                                                                      letterSpacing: -0.4.px,
                                                                                      color: int.tryParse(data
                                                                                                      .mtdTxnPerformance!) !=
                                                                                                  null &&
                                                                                              int.parse(data
                                                                                                      .mtdTxnPerformance!) >=
                                                                                                  0
                                                                                          ? Colors.green
                                                                                          : Colors.red)),
                                                                              Container(
                                                                                  color: int.tryParse(data
                                                                                                  .mtdTxnPerformance!) !=
                                                                                              null &&
                                                                                          int.parse(data
                                                                                                  .mtdTxnPerformance!) >=
                                                                                              0
                                                                                      ? Colors.green
                                                                                      : Colors.red,
                                                                                  child: Icon(
                                                                                    int.tryParse(data
                                                                                                    .mtdTxnPerformance!) !=
                                                                                                null &&
                                                                                            int.parse(data
                                                                                                    .mtdTxnPerformance!) >=
                                                                                                0
                                                                                        ? Icons.trending_up
                                                                                        : Icons.trending_down,
                                                                                    size: 9,
                                                                                    color: Colors.white,
                                                                                  ))
                                                                            ],
                                                                          ),
                                                                        )),
                                                                  )),
                                                                  DataCell(Container(
                                                                    width: 70.px,
                                                                    height: 94.px,
                                                                    padding: EdgeInsets.only(
                                                                        left: 16.px,
                                                                        right: 8.px,
                                                                        top: 12.px,
                                                                        bottom: 12.px), // child: getSubHeaderText(
                                                                    //     data.atmId,
                                                                    //     isOnTapEnabled:
                                                                    //     false),
                                                                    child:
                                                                        // uptimeStatusValue.isEmpty
                                                                        //     ? Center(
                                                                        //         child: SizedBox(
                                                                        //             height: 16.px,
                                                                        //             width: 16.px,
                                                                        //             child: SmallCircularLoader()))
                                                                        //     :
                                                                        Tooltip(
                                                                            message: "double tap to copy",
                                                                            textAlign: TextAlign.right,
                                                                            preferBelow: false,
                                                                            excludeFromSemantics: false,
                                                                            verticalOffset: 10,
                                                                            child: InkWell(
                                                                              onDoubleTap: () {
                                                                                Clipboard.setData(ClipboardData(
                                                                                    text: data.mtdUptime));
                                                                                ScaffoldMessenger.of(context)
                                                                                    .showSnackBar(
                                                                                  const SnackBar(
                                                                                      content:
                                                                                          Text('Copied to clipboard')),
                                                                                );
                                                                              },
                                                                              child: Text(
                                                                                  data.mtdUptime.isEmpty
                                                                                      ? 'N/A'
                                                                                      : "${data.mtdUptime}%" ?? "N/A",
                                                                                  maxLines: 2,
                                                                                  // overflow: TextOverflow.ellipsis,
                                                                                  style: GoogleFonts.lato(
                                                                                      fontSize: 15.px,
                                                                                      fontWeight: AppSize.fw400,
                                                                                      letterSpacing: -0.4.px,
                                                                                      color: getStatusColor(
                                                                                          data.mtdUptime))),
                                                                            )),
                                                                  )),
                                                                  DataCell(Container(
                                                                    width: 150.px,
                                                                    height: 70.px,
                                                                    padding: EdgeInsets.only(
                                                                        left: 16.px,
                                                                        right: 8.px,
                                                                        top: 12.px,
                                                                        bottom: 12.px),
                                                                    // child: getSubHeaderText(
                                                                    //     data.atmId,
                                                                    //     isOnTapEnabled:
                                                                    //     false),
                                                                    child: Tooltip(
                                                                        message: "double tap to copy",
                                                                        textAlign: TextAlign.right,
                                                                        preferBelow: false,
                                                                        excludeFromSemantics: false,
                                                                        verticalOffset: 10,
                                                                        child: InkWell(
                                                                          onDoubleTap: () {
                                                                            Clipboard.setData(ClipboardData(
                                                                                text: data.nameOfChannelExecutive));
                                                                            ScaffoldMessenger.of(context).showSnackBar(
                                                                              const SnackBar(
                                                                                  content: Text('Copied to clipboard')),
                                                                            );
                                                                          },
                                                                          child: Text(
                                                                              data.nameOfChannelExecutive == null ||
                                                                                      data.nameOfChannelExecutive
                                                                                          .isEmpty
                                                                                  ? "N/A"
                                                                                  : data.nameOfChannelExecutive,
                                                                              // maxLines: 1,
                                                                              // overflow: TextOverflow.ellipsis,
                                                                              style: GoogleFonts.lato(
                                                                                  fontSize: 15.px,
                                                                                  fontWeight: AppSize.fw400,
                                                                                  letterSpacing: -0.4.px,
                                                                                  color: const Color(0XFF2D2D2D))),
                                                                        )),
                                                                  )),
                                                                  DataCell(Container(
                                                                    //width: 150.px,
                                                                    height: 70.px,
                                                                    padding: EdgeInsets.only(
                                                                        left: 8.px,
                                                                        right: 8.px,
                                                                        top: 12.px,
                                                                        bottom: 12.px),
                                                                    // child: getSubHeaderText(
                                                                    //     data.atmId,
                                                                    //     isOnTapEnabled:
                                                                    //     false),
                                                                    child: Tooltip(
                                                                        message: "double tap to copy",
                                                                        textAlign: TextAlign.right,
                                                                        preferBelow: false,
                                                                        excludeFromSemantics: false,
                                                                        verticalOffset: 10,
                                                                        child: InkWell(
                                                                          onDoubleTap: () {
                                                                            Clipboard.setData(ClipboardData(
                                                                                text: data.lastVisitedOn));
                                                                            ScaffoldMessenger.of(context).showSnackBar(
                                                                              const SnackBar(
                                                                                  content: Text('Copied to clipboard')),
                                                                            );
                                                                          },
                                                                          child: Text(
                                                                              data.lastVisitedOn == null ||
                                                                                      data.lastVisitedOn.isEmpty
                                                                                  ? "N/A"
                                                                                  : data.lastVisitedOn,
                                                                              // maxLines: 1,
                                                                              // overflow: TextOverflow.ellipsis,
                                                                              style: GoogleFonts.lato(
                                                                                  fontSize: 15.px,
                                                                                  fontWeight: AppSize.fw400,
                                                                                  letterSpacing: -0.4.px,
                                                                                  color: const Color(0XFF2D2D2D))),
                                                                        )),
                                                                  )),
                                                                  DataCell(Container(
                                                                    width: 70.px,
                                                                    height: 70.px,
                                                                    padding: EdgeInsets.only(
                                                                        left: 8.px,
                                                                        right: 8.px,
                                                                        top: 6.px,
                                                                        bottom: 6.px),
                                                                    // child: getSubHeaderText(
                                                                    //     data.atmId,
                                                                    //     isOnTapEnabled:
                                                                    //     false),
                                                                    child: IconButton(
                                                                      icon: SvgPicture.asset(
                                                                          'assets/images/more_red.svg'),
                                                                      onPressed: () {
                                                                        // Navigator.push(context, MaterialPageRoute(builder: (context) => AtmDetailsScreen()));
                                                                        context.router.push(AtmDetailsRoute(
                                                                          atmId: data.atmId,
                                                                          ceName: widget.name,
                                                                          lastUpdatedDate:
                                                                              DateTimeFormatter().getCurrentDateTime(),
                                                                          userId: widget.userId,
                                                                        ));
                                                                      },
                                                                    ),
                                                                  )),
                                                                ]);
                                                          }).toList(),
                                                        )),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 30),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  ///To copy data to clipboard
  // Widget getSubHeaderText(String title, {Color color = AppColor.blackColor, bool isOnTapEnabled = true}) {
  //   return Row(
  //     mainAxisAlignment: MainAxisAlignment.start,
  //     children: [
  //       Tooltip(
  //         message: "Double Tap To Copy",
  //         textAlign: TextAlign.right,
  //         preferBelow: false,
  //         excludeFromSemantics: false,
  //         verticalOffset: 10,
  //         child: InkWell(
  //           onTap: isOnTapEnabled
  //               ? null
  //               : () async {
  //                   final SharedPreferences prefs = await SharedPreferences.getInstance();
  //                   prefs.setString("atmId", title);
  //                   // ref.watch(sideBarController).openIndex = 12;
  //                   //
  //                   // ref.watch(sideBarController).expOpen = 12;
  //                   // ref.watch(sideBarController).showMenu = false;
  //                   // ref.watch(sideBarController).notifyListeners();
  //                   Navigator.push(context, MaterialPageRoute(builder: (context) => AtmDetailsScreen()));
  //                 },
  //           onDoubleTap: () {
  //             Clipboard.setData(ClipboardData(text: title));
  //             ScaffoldMessenger.of(context).showSnackBar(
  //               SnackBar(content: Text('Copied to clipboard')),
  //             );
  //           },
  //           child: Container(
  //             constraints: BoxConstraints(maxWidth: MediaQuery.of(navState!.context).size.width * 0.3),
  //             child: Text(
  //               '$title',
  //               textAlign: TextAlign.start,
  //               maxLines: 2,
  //               style: GoogleFonts.lato(
  //                 textStyle: TextStyle(
  //                   fontSize: 15,
  //                   letterSpacing: -0.4,
  //                   fontWeight: AppSize.fw400,
  //                   color: color,
  //                 ),
  //               ),
  //             ),
  //           ),
  //         ),
  //       ),
  //     ],
  //   );
  // }

  onSelectedRow(bool selected, BankData emp) async {
    setState(() {
      if (selected) {
        selectedEmps.add(emp);
      } else {
        selectedEmps.remove(emp);
      }
    });
    print(selectedEmps);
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
                  fontSize: 13, fontWeight: AppSize.fw400, color: Color(0XFF4D4D4D), letterSpacing: -0.4),
            ),
          ),
          Text(
            subtitle,
            style: GoogleFonts.lato(
              textStyle: const TextStyle(
                fontSize: 16,
                fontWeight: AppSize.fw600,
                letterSpacing: -0.4,
                color: Color(0XFF2D2D2D),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget getTableHeaderText(String title) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
          child: Text(
            title,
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

  Widget getHeaderText(String title) {
    return Text(
      title,
      style: GoogleFonts.lato(
        textStyle: const TextStyle(
          fontSize: 15,
          fontWeight: AppSize.fw600,
          letterSpacing: -0.4,
          color: Color(0XFF2D2D2D),
        ),
      ),
    );
  }

  String lastUpdateMTDDateTime = "";
  // String _getLastUpdateDateTime() {
  //   // Subtract 1 day to get yesterday
  //   final now = DateTime.now().subtract(Duration(days: 1));
  //   final formatter = DateFormat('dd MMMM yyyy, hh:mm a');
  //   final formattedTime = formatter.format(now);
  //   return formattedTime;
  // }
  Widget chartsWidgets() {
    //double percentage = 0;
    //int atmCount = 0;
    /*if (ceMTDUptimeJson != null) {
      double number = ceMTDUptimeJson['currentUptime']['uptime'] ?? 0;
      percentage = double.parse(number.toStringAsFixed(2));
      atmCount = ceMTDUptimeJson['currentUptime']['atmCount'] ?? 0;
      upAtmCount = ceMTDUptimeJson['atmStatusDto']['upAtmCount'] ?? 0;
      downAtmCount = ceMTDUptimeJson['atmStatusDto']['downAtmCount'] ?? 0;
      percentage = percentage.truncateToDouble();
      atmCount = atmCount;
      //upAtmCount = upAtmCount;
      //downAtmCount = downAtmCount;
    }*/
    //lastUpdateMTDDateTime = _getLastUpdateDateTime();

    int breakDown = 0;
    int service = 0;
    int updated = 0;
    if (ceRaisedTicketCountJson != null) {
      breakDown = ceRaisedTicketCountJson['breakdown'] ?? 0;
      service = ceRaisedTicketCountJson['service'] ?? 0;
      updated = ceRaisedTicketCountJson['updated'] ?? 0;

      breakDown = breakDown;
      service = service;
      updated = updated;
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        MachinesWidget(
          upMachines: upAtmCount ?? 0,
          downMachines: downAtmCount ?? 0,
          isLoader: isActiveMachineLoader,
          isData: getActiveMachine == null,
        ),
        const SizedBox(
          width: 12,
        ),
        CurrentUpTimeWidget(
          // percentage: _ticketSamptiDetailsResponseModel?.data.actualData.actualUpTime ?? 0.0,
          percentage: percentage,
          upTime: lastUpdateMTDDateTime,

          atmCount: atmCount,
          isLoader: isMTDLoader,
          isData: ceMTDUptimeJson == null,
          // isLoader: isSamptiDetailsLoaded || isMTDLoader,
          // isData: _ticketSamptiDetailsResponseModel == null || ceMTDUptimeJson == null,
        ),
        const SizedBox(
          width: 12,
        ),
        TicketRaisedsWidget(
          breakDown: breakDown,
          service: service,
          updated: updated,
          isLoader: isRaisedTicketLoader,
          isData: ceRaisedTicketCountJson == null,
        ),
        const SizedBox(
          width: 12,
        ),
        Expanded(
          child: Container(),
        )
      ],
    );
  }

  bool isSortButtonActivated = false;
  int isSortedItemSelected = -1;
  List sortByTitleList = [
    "Bank Name",
    "Grade",
    "Location",
    "Machine Status",
    "Error Category",
    " OwnerShip",
    "Ticket Aging",
    " Transaction Trend",
    "UpTime Status",
    "Uptime Trend",
    "MTD Txn.",
    "Performance",
    "MTD UpTime",
    "Last Visited On"
  ];
  Widget getCustomecard(String icon, String title) {
    return Container(
      width: title.contains('Search by') ? 400 : 100,
      height: title.contains('Search by')
          ? 30
          : isSortButtonActivated
              ? 40
              : 30,
      alignment: Alignment.centerLeft,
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
              padding: const EdgeInsets.only(top: 7.0),
              // child: Image(
              //   // width: 32,
              //   // height: 32,
              //   image: Svg('assets/images/$icon.svg'),
              // ),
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
                  style: GoogleFonts.lato(
                    textStyle: const TextStyle(
                      fontSize: 14,
                      fontWeight: AppSize.fw600,
                      letterSpacing: -0.4,
                      color: Color(0XFF2D2D2D),
                    ),
                  ),
                  decoration: InputDecoration(
                    isDense: true,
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

  Widget sortByFilters() {
    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          //height: 70,
          //width: 250.px,
          decoration: const BoxDecoration(
            color: AppColor.whiteColor,
            border: Border(
                top: BorderSide(strokeAlign: BorderSide.strokeAlignInside, color: AppColor.redColor, width: 0.8),
                bottom: BorderSide(strokeAlign: BorderSide.strokeAlignInside, color: AppColor.redColor, width: 0.8)),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
                //mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List<Widget>.generate(
                    14,
                    (index) => Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                          ),
                          child: sortByTile(sortByTitleList[index], index),
                          // sortByKeyList[index], index),
                        ))),
          ),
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

  Widget sortByTile(String title, int index) {
    return InkWell(
      // onTap: () => onFilterTap(key, index),
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        decoration: BoxDecoration(
            color:
                (isSortedItemSelected == index && isSortedItemSelected >= 0) ? AppColor.redColor : AppColor.whiteColor,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey, width: 0.5)),
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: GoogleFonts.lato(
            textStyle: TextStyle(
              fontSize: 16,
              fontWeight: AppSize.fw400,
              color: (isSortedItemSelected == index && isSortedItemSelected >= 0)
                  ? AppColor.whiteColor
                  : const Color(0XFF2D2D2D),
            ),
          ),
        ),
      ),
    );
  }

  fetchCEDetails() async {
    final ceDetailsMain = await CEDetails.apiCall(ceUserName: userId);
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

  initData() async {
    name = widget.name;
    userId = widget.userId;
    // name = (await SharedPrefUtils.getString("ceUserName")) ?? "";
    // userId = (await SharedPrefUtils.getString("ce_name")) ?? "";

    setState(() {
      loadLocalData = false;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // executes after build
      checkParamAvailable();
      fetchCEDetails();
      getActiveMachines();
      fetchCEsMTDActive();
      fetchCERaisedTicketCount();
      fetchCesATMDetails();
      //machineUpDownCount();
      //getSampatiUptimeTrend();
      // smaptiDetails();
    });
  }

  checkParamAvailable() {
    if (widget.name.isEmpty || widget.userId.isEmpty) {
      print("name is empty ${widget.name} == ${widget.userId}");
      context.router.replace(const DashboardRoute());
    }
  }

  ///machine up-down count api
  machineUpDownCount() async {
    try {
      isMachinesLoaded = true;

      final responseData = await CEDetails.machineCount(ceUserName: userId);

      if (responseData == null) {
        Fluttertoast.showToast(msg: 'Something went wrong');
        return;
      }

      debugPrint("machine up down count ${responseData}");

      _machineCountResponse = machineCountResponseFromJson(jsonEncode(responseData));

      isMachinesLoaded = false;

      setState(() {});
    } catch (e) {
      _ticketSamptiDetailsResponseModel = null;
      isMachinesLoaded = false;
      // getSampatiUptimeTrend();
      setState(() {});
    }
  }

  smaptiDetails() async {
    try {
      isSamptiDetailsLoaded = true;

      Map<String, String> requestBody = {"username": userId};

      _ticketSamptiDetailsResponseModel = await BreakDownTicketData.smaptiDetails(requestBody: requestBody);

      if (_ticketSamptiDetailsResponseModel == null) {
        Fluttertoast.showToast(msg: 'Something went wrong');
        return;
      }

      debugPrint("ticket allocation details response ${_ticketSamptiDetailsResponseModel?.toJson()}");
      isSamptiDetailsLoaded = false;
      getSampatiUptimeTrend();

      setState(() {});
    } catch (e) {
      _ticketSamptiDetailsResponseModel = null;
      isSamptiDetailsLoaded = false;
      getSampatiUptimeTrend();
      setState(() {});
    }
  }

  getSampatiUptimeTrend() async {
    ///
    ///
    try {
      _isDateLoaded = true;
      Map<String, dynamic> requestBody = {"userId": userId};
      final getDate = await GetDashBoardData.getSamptiUptimetrend(requestBody);
      print("getSampatiTrasactionDate >>>>>>>>>>>>>>>>>>: $getDate");
      if (getDate.isEmpty) {
        Fluttertoast.showToast(msg: 'Something went wrong');
        return;
      }

      upTImeTrendResponse = utdm.upTImeTrendResponseFromJson(getDate);
      _isDateLoaded = false;
      setState(() {});
    } catch (e) {
      upTImeTrendResponse == null;
      _isDateLoaded = false;
      setState(() {});
    }
  }

  downLoadCSVFile() async {
    try {
      setState(() {
        isCsvFileDownloaded = true;
      });
      var response = await CEDetails.downLoadCSVFileApiCall(ceUserName: userId);

      print("downLoadSummaryReport$response");

      DownloadFileFromResponse().downLoadFile(base64Data: response, extension: 'CeData.csv');
      setState(() {
        isCsvFileDownloaded = false;
      });
    } catch (e) {
      setState(() {
        isCsvFileDownloaded = false;
      });
      print("Download CSV Error $e");
    }
  }

  downLoadExcelFile() async {
    try {
      setState(() {
        isExcelFileDownloaded = true;
      });
      var response = await CEDetails.downLoadExcelFileApiCall(ceUserName: userId);

      if (response == null) {
        setState(() {
          isExcelFileDownloaded = false;
        });
        print("Download failed: No data received.");
        Fluttertoast.showToast(msg: 'Download failed: No data received');
        return;
      }
      String? base64Data;

      if (response is Map) {
        base64Data = response['data'];
      } else if (response is String) {
        base64Data = response;
      }

      if (base64Data != null && base64Data.isNotEmpty) {
        DownloadFileFromResponse().downLoadFile(base64Data: base64Data, extension: 'CeData.xlsx');
        print("Download Successfully");
        Fluttertoast.showToast(msg: 'Download Successfully');
      } else {
        print("Download failed: Invalid data received.");
        Fluttertoast.showToast(msg: 'Download failed: Invalid data received.');
      }

      // DownloadFileFromResponse()
      //     .downLoadFile(base64Data: response, extension: 'CeData.xlsx');
      setState(() {
        isExcelFileDownloaded = false;
      });
    } catch (e) {
      setState(() {
        isExcelFileDownloaded = false;
      });
      print("Download Excel Error $e");
    }
  }

  getActiveMachines() async {
    ///
    getActiveMachine = await GetDashBoardData.getActiveMachineForCeApiCall(userId);
    print("getActiveMachine >>>>>>>>>>>>>>>>>>: $getActiveMachine");
    if (getActiveMachine == null) {
      Fluttertoast.showToast(msg: 'Something went wrong');
      return;
    }

    if (getActiveMachine != null) {
      final Map<String, dynamic> jsonData = json.decode(getActiveMachine);
      final atmStatus = AtmStatus.fromJson(jsonData);
      upAtmCount = atmStatus.upAtmCount ?? 0;
      downAtmCount = atmStatus.downAtmCount ?? 0;
      setState(() {
        isActiveMachineLoader = false;
      });
    }
  }

  fetchCEsMTDActive() async {
    try {
      log("ce_name1${name}");
      final ceMTDUptimeMain = await CEMTDUptime.getMtdDataSingleUser(username: userId);
      log('Abhishek >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>$ceMTDUptimeMain');
      if (ceMTDUptimeMain != null && ceMTDUptimeMain.toString().isNotEmpty) {
        //var ceMTDUptimeJson = jsonDecode(ceMTDUptimeMain);

        // Parse JSON and return AtmStatus object
        Map<String, dynamic> parsedJson = json.decode(ceMTDUptimeMain);
        final getMtdDataSingleUser = GetMtdDataSingleUser.fromJson(parsedJson);

        /*setState(() {*/
        ceMTDUptimeJson = parsedJson;

        percentage = double.tryParse(getMtdDataSingleUser.uptime!.replaceAll('%', '') ?? "") ?? 0.0;
        // DateTime parsedDate = DateTime.parse(getMtdDataSingleUser.lastUpdated!);
        // lastUpdateMTDDateTime = DateFormat("dd MMMM yyyy, HH:mm:ss").format(parsedDate);
        lastUpdateMTDDateTime = getMtdDataSingleUser.lastUpdated!;
        atmCount = getMtdDataSingleUser.atmCount ?? 0;
        isMTDLoader = false;
        setState(() {});

        /*});*/
        // ref.watch(cePersonalDetailsController).cePersonalDetails = ceMTDUptimeJson;
        // ref.watch(raisedTicketsController).notifyListeners();
      }
    } catch (e) {
      isMTDLoader = false;
      setState(() {});
    }

    // print('ceDetails---> $ceMTDUptimeJson');
  }

  fetchCERaisedTicketCount() async {
    final ceRaisedTicketCountMain = await CERaisedTicketCount.apiCall(ceUserName: userId);
    print("ceRaisedTicketCountMain $ceRaisedTicketCountMain");
    if (ceRaisedTicketCountMain.toString().isNotEmpty) {
      var ceRaisedTicketCountJson = jsonDecode(ceRaisedTicketCountMain);

      setState(() {
        this.ceRaisedTicketCountJson = ceRaisedTicketCountJson;
        this.isRaisedTicketLoader = false;
      });
      // ref.watch(cePersonalDetailsController).cePersonalDetails = ceMTDUptimeJson;
      // ref.watch(raisedTicketsController).notifyListeners();
    }
    // print('ceDetails---> $ceMTDUptimeJson');
  }

  fetchCesATMDetails() async {
    try {
      setState(() {
        isAtmDataLoading = true;
      });

      final _ATMDataListMain = await CEsATMDataList.apiCall(ceUserName: userId);
      if (_ATMDataListMain.toString().isNotEmpty) {
        final cesATMDataJson = jsonDecode(_ATMDataListMain);
        List dataList = cesATMDataJson;
        List<BankData> cesATMData = [];
        for (int i = 0; i < dataList.length; i++) {
          BankData bankData = BankData(
            '${dataList.elementAt(i)['atmid'] ?? 'NA'}',
            dataList.elementAt(i)['bankname'].toString() ?? '',
            dataList.elementAt(i)['grade'].toString() ?? '',
            dataList.elementAt(i)['address'].toString() ?? '',
            dataList.elementAt(i)['machineStatus'] ?? 'NA',
            dataList.elementAt(i)['openTickets'].toString() ?? "",
            dataList.elementAt(i)['errorCategory'] ?? 'NA',
            dataList.elementAt(i)['ownership'] ?? 'NA',
            dataList.elementAt(i)['ticketAging'] ?? 'NA',
            dataList.elementAt(i)['transactionTrend'].toString(),
            // ValueNotifier<String>(dataList.elementAt(i)['uptimeStatus'] ?? 'NA'),
            dataList.elementAt(i)['uptimeTrend'] ?? 'NA',
            dataList.elementAt(i)['mtdPerformance'].toString() ?? '',
            dataList.elementAt(i)['mtdUptime'] ?? 'NA',
            //dataList.elementAt(i)['totalUptime']?? 'NA',
            dataList.elementAt(i)['nameOfChannelExecutive'].toString() ?? '',
            dataList.elementAt(i)['nameOfSecondaryChannelExecutive'].toString() ?? '',
            dataList.elementAt(i)['lastVisitedOn'] ?? '-',
            "",
            dataList.elementAt(i)['uptimeStatus'] ?? 'NA',
          );
          cesATMData.add(bankData);
        }
        print('cesATMData length------------> ${cesATMData.length}');
        setState(() {
          isAtmDataLoading = false;
          this._ATMDataList = cesATMData;
          this._ATMDataListMain = cesATMData;
        });

        // for (int i = 0; i < _ATMDataList.length; i++) {
        //   // fetchUptimeStatus(_ATMDataList[i].atmId).then((result) => _ATMDataList[i].uptimeStatus!.value = result ?? 'N/A');
        //   _ATMDataList[i].uptimeStatus!.value = await fetchUptimeStatus(_ATMDataList[i].atmId) ?? 'N/A';
        // }
        // setState(() {});

        // print("New Uptime Status => ${_ATMDataList.map((e)=> e.uptimeStatus).toList()}");

        // ref.watch(cePersonalDetailsController).cePersonalDetails = ceMTDUptimeJson;
        // ref.watch(raisedTicketsController).notifyListeners();
      }
    } catch (e) {
      isAtmDataLoading = false;
      this._ATMDataList = [];
      this._ATMDataListMain = [];
      setState(() {});
    }
  }

  // Future<String?> fetchUptimeStatus(String atmId) async {
  //   Map<String, dynamic> map = {"atmId": atmId};
  //
  //   final uptimeStatusModel = await CEsATMUptimeStatus.apiCall(requestBody: map);
  //   if (uptimeStatusModel == null) {
  //     return "";
  //   }
  //
  //   return json.decode(uptimeStatusModel)['monthtotilldateuptime'].toString();
  // }

  searchTickets(String searchText) {
    if (searchText.isEmpty) {
      _ATMDataList = _ATMDataListMain;
    }

    setState(() {
      _ATMDataList = _ATMDataListMain.where((atmData) {
        String atmId = atmData.atmId.toString().toLowerCase();
        String nameOfChannelExecutive = atmData.nameOfChannelExecutive.toString().toLowerCase();
        String address = atmData.address.toString().toLowerCase();
        String bankName = atmData.bankName.toString().toLowerCase();

        return atmId.contains(searchText.toLowerCase()) ||
            nameOfChannelExecutive.contains(searchText.toLowerCase()) ||
            address.contains(searchText.toLowerCase()) ||
            bankName.contains(searchText.toLowerCase());
      }).toList();
    });
  }
}

Color getStatusColor(String val) {
  String dummy = val.replaceAll("%", "").trim();
  double? value = double.tryParse(dummy) ?? -1;

  if (value >= 95.00) {
    return AppColor.greenFlagColor;
  } else if (value case >= 92.00 && < 95.0) {
    return AppColor.orangeFlagColor;
  } else if (value case >= 0 && < 92.00) {
    return ColorWrapper.primaryColor;
  } else {
    return AppColor.greyLightColor;
  }
}

Widget uptimeStatusWidget(String dataValue) {
  if (dataValue.isEmpty) {
    return Text(
      "N/A",
      style: GoogleFonts.lato(
        textStyle: TextStyle(
          fontSize: 15,
          fontWeight: AppSize.fw600,
          letterSpacing: -0.4,
          color: getStatusColor(dataValue),
        ),
      ),
    );
  }

  return SvgPicture.asset(
    "assets/images/fire_image.svg",
    colorFilter: ColorFilter.mode(getStatusColor(dataValue), BlendMode.srcIn),
  );
}

class BankData {
  String atmId;
  String bankName;
  String grade;
  String address;
  String machineStatus;

  String openTickets;

  String errorCategory;

  String Ownership;
  //String totalTime;
  String ticketAging;

  String transactionTrend;

  String uptimeStatus;

  String uptimeTrend;

  String mtdTxnPerformance;

  //

  // String mtdTxnPerformance;

  String mtdUptime;

  String nameOfChannelExecutive;

  String nameOfSecondaryChannelExecutive;

  String lastVisitedOn;

  String nextBtn;

  BankData(
      this.atmId,
      this.bankName,
      this.grade,
      this.address,
      this.machineStatus,
      this.openTickets,
      this.errorCategory,
      this.Ownership,
      this.ticketAging,
      this.transactionTrend,
      this.uptimeTrend,
      //this.totalTime,
      this.mtdTxnPerformance,
      this.mtdUptime,
      this.nameOfChannelExecutive,
      this.nameOfSecondaryChannelExecutive,
      this.lastVisitedOn,
      this.nextBtn,
      this.uptimeStatus
      //     {
      //   this.uptimeStatus,
      // }
      );
  // {
  //   uptimeStatus = ValueNotifier<String>('');
  // }
}
