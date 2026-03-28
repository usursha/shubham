// import 'dart:convert';
// import 'dart:developer';
// import 'dart:ui';
//
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
// import 'package:flutter_framework/app/core/utils/colors.dart';
// import 'package:flutter_framework/app/core/utils/text_style.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:flutter_svg_provider/flutter_svg_provider.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:intl/intl.dart';
// import 'package:ops360/Common_Widgets/loaders.dart';
// import 'package:ops360/Common_Widgets/no_data_found_widget.dart';
// import 'package:ops360/Data/Local/shared_preference.dart';
// import 'package:ops360/Data/Remote/Network/retrofit/api_calls.dart';
// import 'package:ops360/Utils/Constants/colors.dart';
// import 'package:ops360/Utils/Constants/size.dart';
// import 'package:ops360/View/CM/Controllers/side_bar_controller.dart';
// import 'package:ops360/View/CM/View/Screens/CE_Details/Widgets/ticket_details_breakdown_screen.dart';
// import 'package:ops360/View/CM/riverpod_controllers.dart';
// import 'package:ops360/app/feature/ticket_details_tab/data/models/n_ticket_history_response_model.dart';
// import 'package:ops360/models/nticket_history_model.dart' as nTicketHistory;
// import 'package:ops360/models/ticket_history_details_model.dart';
// import 'package:ops360/models/ticket_sort_details_model.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import '../../../../../app/feature/ticket_details_tab/presentation/widgets/tab_tile_widget.dart';
//
// class TicketDetailsTab extends ConsumerStatefulWidget {
//   const TicketDetailsTab({super.key});
//
//   @override
//   ConsumerState<TicketDetailsTab> createState() => _TicketDetailsTabState();
// }
//
// class _TicketDetailsTabState extends ConsumerState<TicketDetailsTab> {
//   bool showProgress = true;
//   bool _isGrid = false;
//   var lastUpdatedTime;
//   var getActiveMachine;
//   var upAtmCount = 0;
//   var downAtmCount = 0;
//   var recentTicketSelected = 0;
//   var historyTicketSelected = 0;
//   var selectedKey = "Total";
//   var ceMTDUptimeJson;
//   var ceRaisedTicketCountJson;
//   List<dynamic> getCeOpenTicketDetailsAllList = [];
//   TicketData? ticketData;
//   List<TicketShortDetails> ticketSortData = [];
//   List<nTicketHistory.TicketShortDetailsData> nTicketSortData = [];
//   List<nTicketHistory.TicketShortDetailsData> nTicketSortData1 = [];
//   NTicketHistoryResponseModel? nTicketHistoryResponseModel;
//   final List<TicketShortDetails> sortList = [];
//   List<Map<String, dynamic>>? categoryCounts;
//   List<int> counts = [];
//   List<int> countsHistory = [];
//   List<String> countKeys = [
//     'total',
//     'cash',
//     'communication',
//     'hardware Fault',
//     'supervisor',
//     'others'
//   ];
//   Map<String, int> countMap = {};
//   Map<String, int> countMapHistory = {};
//
//   final Map<String, dynamic> statusGuideMap = {
//     // "Open": const Color(0xffffffff),
//     "Travelling": const Color(0xff23A36D),
//     "Update": const Color(0xff2FB8E1),
//     "Time Out": const Color(0xffE23A3A),
//   };
//   var ceName = "";
//   var atmId = "";
//   nTicketHistory.NTicketDetailsData? nTicketDetailsData;
//
//   ///For searchFunctionality
//   TextEditingController ticketSearchController =
//       TextEditingController(text: '');
//   List<nTicketHistory.TicketShortDetailsData> nTicketList = [];
//
//   @override
//   void initState() {
//     getCeData();
//     super.initState();
//   }
//
//   getCeData() async {
//     final SharedPreferences prefs = await SharedPreferences.getInstance();
//     ceName = await (SharedPrefUtils.getString('ce_name')) ?? "";
//     atmId = await (SharedPrefUtils.getString('atmId')) ?? "";
//     if (prefs.getString('last_updated_at') != null) {
//       lastUpdatedTime = prefs.getString('last_updated_at');
//     }
//
//     getCeAllTicketDetailsAllData();
//   }
//
//   getCeAllTicketDetailsAllData() async {
//     final SharedPreferences prefs = await SharedPreferences.getInstance();
//     final data = prefs.getString("atmId");
//     final ceId = prefs.getString('ce_name');
//     final getCeAllTicketDetailsAll =
//         await CesSingleAtmTicketDetails.getSingleAtmTicketDetails(
//             atmId: '$data', ceId: '$ceId');
//     if (getCeAllTicketDetailsAll!.isEmpty) {
//       Fluttertoast.showToast(msg: 'Something went wrong');
//       return;
//     }
//
//     log("Abhishek >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>: ${ticketData?.ticketShortDetails.map((e) {
//       e.atmId;
//       e.ticketNumber;
//       e.vendor;
//     })}");
//
//     log("atmId: $data");
//     final getnticketsHostory = await RaisedTicket.getnticketsHostoryApiCall(
//         atmid: '$data', nticket: 10);
//     if (getnticketsHostory.isEmpty) {
//       Fluttertoast.showToast(msg: 'Something went wrong');
//       return;
//     }
//
//     log("History >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>.$getnticketsHostory");
//     //recentTickets = parseTicketDetails(getnticketsHostory);
//
//     nTicketHistoryResponseModel = nTicketHistoryResponseModelFromJson(json.decode(getnticketsHostory));
//
//     setState(() {
//       showProgress = false;
//     });
//
//
//     // nTicketDetailsData = nTicketHistory.NTicketDetailsData.fromJson(
//     //     json.decode(getnticketsHostory));
//     //
//     // nTicketSortData = nTicketDetailsData!.ticketShortDetails;
//     // nTicketSortData1 = nTicketDetailsData!.ticketShortDetails;
//
//     /*if (getCeOpenTicketDetailsAll.isNotEmpty) {
//       log('getCeOpenTicketDetailsAll >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>$getCeOpenTicketDetailsAll');
//       ticketData = parseTicketData(getCeOpenTicketDetailsAll);
//       log('message >>>>>>>>>>>>>>>>> ${ticketData?.ticketCategoryCount.total}');
//     }*/
//
//     // if (getCeAllTicketDetailsAll.isNotEmpty) {
//     //   //log('getCeAllTicketDetailsAll >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>$getCeAllTicketDetailsAll');
//     //   ticketData = parseTicketData(getCeAllTicketDetailsAll);
//     //   //getCeOpenTicketDetailsAllList = ticketData.;
//     //   //log(ticketData.ticketShortDetails[0].ticketNumber); // Example usage
//     //   //log('Testing >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>${ticketData?.ticketShortDetails[0].ticketNumber}');
//     //   //categoryCounts = jsonDecode(getCeOpenTicketDetailsAll)['ticketCategoryCount'];
//     //
//     //   //log('message >>>>>>>>>>>>>>>>> ${ticketData?.ticketCategoryCount.total}');
//     //   // Add non-null count values to the counts list
//     //   if (ticketData?.ticketCategoryCount != null) {
//     //     counts.add(ticketData!.ticketCategoryCount.total ?? 0);
//     //     counts.add(ticketData!.ticketCategoryCount.cash ?? 0);
//     //     counts.add(ticketData!.ticketCategoryCount.communication ?? 0);
//     //     counts.add(ticketData!.ticketCategoryCount.hardwareFault ?? 0);
//     //     counts.add(ticketData!.ticketCategoryCount.supervisory ?? 0);
//     //     counts.add(ticketData!.ticketCategoryCount.others ?? 0);
//     //   }
//     //
//     //   for (int i = 0; i < counts.length; i++) {
//     //     countMap[countKeys[i]] = counts[i];
//     //   }
//     //
//     //   if (nTicketDetailsData?.ticketCategoryCount != null) {
//     //     countsHistory.add(nTicketDetailsData!.ticketCategoryCount.total ?? 0);
//     //     countsHistory.add(nTicketDetailsData!.ticketCategoryCount.cash ?? 0);
//     //     countsHistory
//     //         .add(nTicketDetailsData!.ticketCategoryCount.communication ?? 0);
//     //     countsHistory
//     //         .add(nTicketDetailsData!.ticketCategoryCount.hardwareFault ?? 0);
//     //     countsHistory
//     //         .add(nTicketDetailsData!.ticketCategoryCount.supervisory ?? 0);
//     //     countsHistory.add(nTicketDetailsData!.ticketCategoryCount.others ?? 0);
//     //   }
//     //
//     //   for (int i = 0; i < countsHistory.length; i++) {
//     //     countMapHistory[countKeys[i]] = countsHistory[i];
//     //   }
//     //
//     //   //getCeOpenTicketDetailsAllList = jsonDecode(getCeOpenTicketDetailsAll);
//     //   ref.watch(getCETicketsController).raisedTickets =
//     //       getCeOpenTicketDetailsAllList;
//     //   ref.watch(getCETicketsController).notifyListeners();
//     //
//     //   //log('History ????????????????????????????????????/${parseTicketDetails(getnticketsHostory).length}');
//     //
//     //   /*if (ticketData != null) {
//     //     ticketSortData = selectedKey.toLowerCase() == "total"
//     //         ? ticketData!.ticketShortDetails
//     //         : ticketData!.ticketShortDetails
//     //             .where((value) => value.eventGroup
//     //                 .toLowerCase()
//     //                 .contains(selectedKey.toLowerCase()))
//     //             .toList();
//     //   }*/
//     //
//     //   print("ticketData ${ticketData!.ticketShortDetails.length}");
//     //
//     //   showProgress = false;
//     // }
//
//     //setState(() {});
//   }
//
//   List<TicketDetails> parseTicketDetails(String responseBody) {
//     final parsed = jsonDecode(responseBody).cast<Map<String, dynamic>>();
//
//     log('History ????????????????????????????????????/$parsed');
//
//     return parsed
//         .map<TicketDetails>((json) => TicketDetails.fromJson(json))
//         .toList();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       // color: Colors.white,
//       // elevation: 8,
//       // shadowColor: Colors.grey[400]!,
//       // shape: RoundedRectangleBorder(
//       //   borderRadius:
//       //   BorderRadius.circular(6),
//       // ),
//       child: Column(
//         children: [
//           showProgress
//               ? SizedBox(
//                   // height: MediaQuery.of(context).size.height * 0.5,
//                   width: MediaQuery.of(context).size.width -
//                       (ref.watch(sideBarController).isExpanded
//                           ? 260
//                           : ref.watch(sideBarController).showMenu
//                               ? 200
//                               : 110),
//                   child: Center(child: SmallCircularLoader()))
//               : Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       recentTask(),
//                       const SizedBox(
//                         height: 4,
//                       ),
//                       Row(
//                         children: [
//                           Text("Status  ",
//                           style: GoogleFonts.lato(
//                             letterSpacing: -0.4.px,
//                             fontSize: 13.px,fontWeight: AppSize.fw600
//                           ),),
//                           statusGuide(),
//                         ],
//                       ),
//                       const SizedBox(
//                         height: 4,
//                       ),
//                       Align(
//                         alignment: Alignment.centerLeft,
//                         child: Text(
//                           "Tickets History",
//                           style: GoogleFonts.lato(
//                             textStyle: const TextStyle(
//                               fontSize: 17,
//                               fontWeight: AppSize.fw600,
//                               color: Color(0XFF2D2D2D),
//                             ),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 10),
//                       SizedBox(
//                         height: 64,
//                         child: ListView.builder(
//                           scrollDirection: Axis.horizontal,
//                           shrinkWrap: false,
//                           itemCount: nTicketHistoryResponseModel!.data.tabData.length,
//                           itemBuilder: (BuildContext ctx, int index) =>
//                               GestureDetector(
//                             onTap: () {
//                               setState(() {
//                                 // historyTicketSelected = index;
//                                 // ticketSearchController.text = "";
//                                 // selectedKey = countMapHistory.keys.elementAt(index);
//                                 // print("selectedKey: $selectedKey");
//                                 // nTicketSortData1 =
//                                 //     selectedKey.toLowerCase() == "total"
//                                 //         ? nTicketDetailsData!.ticketShortDetails
//                                 //         : nTicketDetailsData!.ticketShortDetails
//                                 //             .where((value) => value.eventGroup!
//                                 //                 .toLowerCase()
//                                 //                 .contains(
//                                 //                     selectedKey.toLowerCase()))
//                                 //             .toList();
//                                 // nTicketSortData = nTicketSortData1;
//                                 // print(
//                                 //     "ticketSortData ${ticketSortData.length}");
//                               });
//                             },
//                             child: TabTileWidget(
//                                 headerText: '${nTicketHistoryResponseModel!.data.tabData[index].tabCount}',
//                                 footerText: nTicketHistoryResponseModel!.data.tabData[index].tabName.toUpperCase(),
//                                 index: index,
//                                 toggleIndex: historyTicketSelected),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(
//                         height: 16,
//                       ),
//                       Row(
//                         children: [
//                           GestureDetector(
//                               onTap: () {
//                                 // setState(() {
//                                 //   isSortButtonActivated =
//                                 //   !isSortButtonActivated;
//                                 //   if (!isSortButtonActivated) {
//                                 //     isSortedItemSelected = -1;
//                                 //   }
//                                 // });
//                               },
//                               child: getCustomecard('sort', 'Sort by')),
//
//                           const SizedBox(width: 10),
//
//                           GestureDetector(
//                               onTap: () {
//                                 // setState(() {
//                                 //   isSortButtonActivated =
//                                 //   !isSortButtonActivated;
//                                 //   if (!isSortButtonActivated) {
//                                 //     isSortedItemSelected = -1;
//                                 //   }
//                                 // });
//                               },
//                               child: getCustomecard(
//                                   'filter', 'Filter')),
//
//                           const SizedBox(width: 10),
//                           getCustomecard('search',
//                               'Search by Ticket No., Vendor Name, Owner Name'),
//                         ],
//                       ),
//                       const SizedBox(
//                         height: 16,
//                       ),
//                       nTicketSortData.isEmpty
//                           ? const NoDataFoundWidget()
//                           : GridView.builder(
//                                 shrinkWrap: true,
//                                 itemCount: /*nTicketDetailsData
//                                                 ?.ticketShortDetails.length*/
//                                 nTicketSortData.length,
//                                 //padding:const EdgeInsets.symmetric(horizontal: 8),
//                                 gridDelegate:
//                                 const SliverGridDelegateWithFixedCrossAxisCount(
//                                   mainAxisSpacing: 8,
//                                   crossAxisSpacing: 8,
//                                   crossAxisCount: 3,
//                                   childAspectRatio: 2.5,
//                                 ),
//                                 itemBuilder: (BuildContext context, int itemCount) {
//                                   return nTicketSortData.length == 0
//                                       ? const NoDataFoundWidget()
//                                       : Padding(
//                                     padding: const EdgeInsets.symmetric(
//                                         horizontal: 0),
//                                     child: Container(
//                                       height: 264.px,
//                                       // width: 408,
//                                       width: 404.px,
//                                       decoration: BoxDecoration(
//                                         borderRadius:
//                                         BorderRadius.circular(8),
//                                       ),
//                                       child: Stack(
//                                         children: [
//                                           Container(
//                                             // width: 408,
//                                             width: 380,
//                                             height: 150,
//                                             decoration: BoxDecoration(
//                                               borderRadius:
//                                               BorderRadius.circular(
//                                                   8),
//                                               color: Colors.white,
//                                             ),
//                                             child: InkWell(
//                                               onTap: () {
//                                                 Navigator.push(
//                                                     context,
//                                                     MaterialPageRoute(
//                                                         builder: (context) => TicketDetailsBreakdownScreen(
//                                                             false,
//                                                             nTicketSortData[
//                                                             itemCount]
//                                                                 .ticketNumber ??
//                                                                 "",
//                                                             nTicketSortData[
//                                                             itemCount]
//                                                                 .atmId ??
//                                                                 "",
//                                                             "",
//                                                             nTicketSortData[
//                                                             itemCount]
//                                                                 .flagStatus)));
//                                               },
//                                               child:
//                                               ticketHistoryListCardItemsSecondary(
//                                                   index: itemCount,
//                                                   colorCardBg: AppColor
//                                                       .whiteColor),
//                                             ),
//                                           )
//                                         ],
//                                       ),
//                                     ),
//                                   );
//                                 },
//                               ),
//
//                     ],
//                   ),
//                 ),
//         ],
//       ),
//     );
//   }
//
//   Widget ticketHistoryListCardItemsSecondary(
//           {required Color? colorCardBg, required int index}) =>
//       Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Container(
//             height: 88.px,
//             // width: 408,
//             width: 404.px,
//             color: colorCardBg,
//             padding: const EdgeInsets.all(8),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 SizedBox(
//                   height: 20,
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       RichText(
//                         text: TextSpan(
//                           style: const TextStyle(
//                             fontSize: 15,
//                             color: Color(0xff737373),
//                           ),
//                           children: <TextSpan>[
//                             const TextSpan(text: 'Ticket No. '),
//                             TextSpan(
//                               text: nTicketSortData[index].ticketNumber != null
//                                   ? '${nTicketSortData[index].ticketNumber}'
//                                   : 'N/A',
//                               style: const TextStyle(
//                                 fontSize: 13,
//                                 color: Color(0xff2D2D2D),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       const Spacer(),
//                       RichText(
//                         text: TextSpan(
//                           style: const TextStyle(
//                             fontSize: 13,
//                             color: Color(0xff737373),
//                           ),
//                           children: <TextSpan>[
//                             TextSpan(
//                               text: nTicketSortData[index].etaDateTime != null
//                                   ? '${nTicketSortData[index].etaDateTime}'
//                                   : '',
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 const Expanded(
//                     child: SizedBox(
//                   height: 20,
//                 )),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         const Text(
//                           'Owner',
//                           overflow: TextOverflow.ellipsis,
//                           style: TextStyle(
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         Text(
//                           nTicketSortData[index].owner != null
//                               ? '${nTicketSortData[index].owner}'
//                               : 'N/A',
//                           style: const TextStyle(
//                             fontSize: 16.0,
//                           ),
//                         ),
//                       ],
//                     ),
//                     const Spacer(),
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         const Text(
//                           'Sub Call Type',
//                           style: TextStyle(
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         Text(
//                           nTicketSortData[index].subCall != null
//                               ? '${nTicketSortData[index].subCall}'
//                               : 'N/A',
//                           overflow: TextOverflow.ellipsis,
//                           style: const TextStyle(
//                             fontSize: 16.0,
//                           ),
//                         ),
//                       ],
//                     ),
//                     const Spacer(),
//                     Container(
//                       // width: 48,
//                       height: 48,
//                       // decoration: BoxDecoration(
//                       //     borderRadius: BorderRadius.circular(2),
//                       //     color: const Color(0xffFFEBEE)),
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         crossAxisAlignment: CrossAxisAlignment.center,
//                         children: [
//                           // const Icon(
//                           //   Icons.update,
//                           //   color: Colors.red,
//                           //   size: 16,
//                           // ),
//
//                           const Text(
//                             'Time',
//                             style: TextStyle(
//                               fontSize: 12.0,
//                             ),
//                           ),
//
//                           Text(
//                             nTicketSortData[index].downTime != null
//                                 ? '${nTicketSortData[index].downTime}'
//                                 : 'N/A',
//                             style: const TextStyle(
//                               fontSize: 12.0,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: RichText(
//               text: TextSpan(
//                 style: const TextStyle(
//                   fontSize: 15,
//                   color: Color(0xff737373),
//                 ),
//                 children: <TextSpan>[
//                   const TextSpan(
//                     text: 'Issue ',
//                   ),
//                   TextSpan(
//                     text: nTicketSortData[index].error != null
//                         ? '${nTicketSortData[index].error}'
//                         : 'N/A',
//                     style: const TextStyle(
//                       fontSize: 15,
//                       color: Color(0xff2D2D2D),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 8.0),
//             child: Row(
//               children: [
//                 RichText(
//                   text: TextSpan(
//                     style: const TextStyle(
//                       fontSize: 15,
//                       color: Color(0xff737373),
//                     ),
//                     children: <TextSpan>[
//                       const TextSpan(
//                         text: 'Resolution ',
//                       ),
//                       TextSpan(
//                         text: nTicketSortData[index].travelEta != null
//                             ? '${nTicketSortData[index].travelEta}'
//                             : 'N/A',
//                         style: const TextStyle(
//                           fontSize: 15,
//                           color: Colors.black,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 const Spacer(),
//                 InkWell(
//                   onTap: () {
//                     //TODO():""
//                   },
//                   child: Container(
//                     height: 24,
//                     width: 24,
//                     //padding: const EdgeInsets.symmetric(horizontal: 12),
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(100),
//                       color: const Color(0xffF9F9F9),
//                     ),
//                     child: const Center(
//                       child: Icon(
//                         Icons.keyboard_arrow_right_sharp,
//                         color: Colors.red,
//                         size: 18,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       );
//
//   Widget getCustomecard(String icon, String title) {
//     return Container(
//       width: title.contains('Search by') ? 400 : 100,
//       height: title.contains('Search by') ? 40 : 40,
//       alignment: Alignment.centerLeft,
//       decoration: BoxDecoration(
//           color: Colors.white,
//           boxShadow: [
//             BoxShadow(
//                 color: Colors.black.withOpacity(0.1),
//                 blurRadius: 3.0,
//                 offset: const Offset(0.0, 1.0)),
//           ],
//           borderRadius: const BorderRadius.all(
//             Radius.circular(10),
//           ),
//           border: Border.all(width: 0.3, color: ColorWrapper.onLayerPrimary)),
//       child: Padding(
//         padding: const EdgeInsets.only(left: 10, right: 10),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             SvgPicture.asset(
//               'assets/images/$icon.svg',
//               color: ColorWrapper.primaryColor,
//             ),
//             // Image(
//             //   alignment: Alignment.center,
//             //   // width: 32,
//             //   // height: 32,
//             //   image: Svg('assets/images/$icon.svg',color: ColorWrapper.primaryColor),
//             // ),
//             const SizedBox(width: 5),
//             if (title.contains('Search by'))
//               Expanded(
//                 child: TextField(
//                   controller: ticketSearchController,
//                   onChanged: (value) {
//                     searchTickets(value);
//                   },
//                   style: TextStyleWrapper.textStyle600(
//                       fontSize: 14, color: ColorWrapper.onLayerPrimary),
//                   decoration: InputDecoration(
//                     //contentPadding: EdgeInsets.symmetric(vertical: 10),
//                     contentPadding:  EdgeInsets.only(bottom: 8.px),
//                     hintText: title,
//                     hintStyle: TextStyleWrapper.textStyle500(
//                       letterSpacing: -0.4.px,
//                         fontSize: 14, color: ColorWrapper.onLayerPrimary),
//                     border: InputBorder.none, // Removes underline
//                     enabledBorder:
//                         InputBorder.none, // Removes underline when enabled
//                     focusedBorder: InputBorder.none, // Your hint text
//                   ),
//                 ),
//               ),
//             if (!title.contains('Search by'))
//               Expanded(
//                 child: Padding(
//                   padding: const EdgeInsets.only(top: 1.5),
//                   child: Text(
//                     title,
//                     style: GoogleFonts.lato(
//                       textStyle: const TextStyle(
//                         fontSize: 16,
//                         letterSpacing: -0.4,
//                         fontWeight: AppSize.fw600,
//                         color: Color(0XFF2D2D2D),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             // Text(
//             //   title,
//             //   style: GoogleFonts.lato(
//             //     textStyle: const TextStyle(
//             //       fontSize: 16,
//             //       fontWeight: AppSize.fw600,
//             //       color: Color(0XFF2D2D2D),
//             //     ),
//             //   ),
//             // ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   ///Search Widget
//   // Widget getCustomecard(String icon, String title) {
//   //   return Container(
//   //     width: title.contains('Search by') ? 400 : 50,
//   //     height: title.contains('Search by') ? 30 : 30,
//   //     decoration: BoxDecoration(
//   //       color: Colors.white,
//   //       boxShadow: [
//   //         BoxShadow(
//   //             color: Colors.black.withOpacity(0.1),
//   //             blurRadius: 3.0,
//   //             offset: const Offset(0.0, 1.0)),
//   //       ],
//   //       borderRadius: const BorderRadius.all(
//   //         Radius.circular(10),
//   //       ),
//   //     ),
//   //     child: Padding(
//   //       padding: const EdgeInsets.only(top: 4, bottom: 4, left: 10, right: 10),
//   //       child: Row(
//   //         children: [
//   //           Image(
//   //             // width: 32,
//   //             // height: 32,
//   //             image: Svg('assets/images/$icon.svg'),
//   //           ),
//   //           const SizedBox(width: 5),
//   //           if (title.contains('Search by'))
//   //             Expanded(
//   //               child: TextField(
//   //                 controller: ticketSearchController,
//   //                 onChanged: (value) {
//   //                   searchTickets(value);
//   //                 },
//   //                 decoration: InputDecoration(
//   //                   contentPadding: EdgeInsets.symmetric(vertical: 10),
//   //                   hintText: title, // Your hint text
//   //                 ),
//   //               ),
//   //             ),
//   //           // Text(
//   //           //   title,
//   //           //   style: GoogleFonts.lato(
//   //           //     textStyle: const TextStyle(
//   //           //       fontSize: 16,
//   //           //       fontWeight: AppSize.fw600,
//   //           //       color: Color(0XFF2D2D2D),
//   //           //     ),
//   //           //   ),
//   //           // ),
//   //         ],
//   //       ),
//   //     ),
//   //   );
//   // }
//
//   searchTickets(String searchText) {
//     if (searchText.isEmpty) {
//       setState(() {
//         nTicketSortData = nTicketSortData1;
//       });
//     }
//
//     setState(() {
//       nTicketSortData = nTicketSortData1.where((atmData) {
//         String atmId = atmData.ticketNumber.toString().toLowerCase();
//         String nameOfChannelExecutive = atmData.vendor.toString().toLowerCase();
//         String address = atmData.atmId.toString().toLowerCase();
//         String owner = atmData.owner.toString().toLowerCase();
//
//         return atmId.contains(searchText.toLowerCase()) ||
//             nameOfChannelExecutive.contains(searchText.toLowerCase()) ||
//             owner.contains(searchText.toLowerCase()) ||
//             address.contains(searchText.toLowerCase());
//       }).toList();
//     });
//   }
//
//   Widget recentTask() => Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: <Widget>[
//           const SizedBox(
//             height: 10,
//           ),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               // Align(
//               //   alignment: Alignment.centerLeft,
//               //   child: Text(
//               //     "Recent Tickets",
//               //     style: GoogleFonts.lato(
//               //       textStyle: const TextStyle(
//               //         fontSize: 17,
//               //         letterSpacing: -0.4,
//               //         fontWeight: AppSize.fw600,
//               //         color: Color(0XFF2D2D2D),
//               //       ),
//               //     ),
//               //   ),
//               // ),
//               Align(
//                 alignment: Alignment.centerRight,
//                 child: Text(
//                   "Recent Tickets",
//                   style: GoogleFonts.lato(
//                     textStyle: const TextStyle(
//                       fontSize: 17,
//                       letterSpacing: -0.4,
//                       fontWeight: AppSize.fw600,
//                       color: Color(0XFF2D2D2D),
//                     ),
//                   ),
//                 ),
//               ),
//               Row(
//                 children: [
//                   GestureDetector(
//                     onTap: () {
//                       setState(() {
//                         _isGrid = false;
//                       });
//                     },
//                     child: Container(
//                       height: 32.px,
//                       width: 48.px,
//                       color: !_isGrid ? AppColor.redColor : AppColor.whiteColor,
//                       child: Padding(
//                         padding: EdgeInsets.symmetric(
//                             horizontal: 12.px, vertical: 4.px),
//                         child: SvgPicture.asset(
//                           "assets/images/list_view.svg",
//                           color: !_isGrid ? Colors.white : Colors.grey,
//                         ),
//                       ),
//                     ),
//                   ),
//                   GestureDetector(
//                     onTap: () {
//                       setState(() {
//                         _isGrid = true;
//                       });
//                     },
//                     child: Container(
//                       height: 32.px,
//                       width: 48.px,
//                       color: _isGrid ? AppColor.redColor : AppColor.whiteColor,
//                       child: Padding(
//                         padding: EdgeInsets.symmetric(
//                             horizontal: 12.px, vertical: 4.px),
//                         child: SvgPicture.asset(
//                           "assets/images/grid_view.svg",
//                           color: _isGrid ? Colors.white : Colors.grey,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               )
//             ],
//           ),
//           const SizedBox(
//             height: 8,
//           ),
//
//           ///Top Menus
//           SizedBox(
//               height: 64,
//               width: MediaQuery.of(context).size.width,
//               child: ListView.builder(
//                 scrollDirection: Axis.horizontal,
//                 shrinkWrap: false,
//                 itemCount: counts.length,
//                 itemBuilder: (BuildContext ctx, int index) => GestureDetector(
//                   onTap: () {
//                     setState(() {
//                       recentTicketSelected = index;
//                       selectedKey = countMap.keys.elementAt(index);
//                       print("selectedKey: $selectedKey");
//                       ticketSortData = selectedKey.toLowerCase() == "total"
//                           ? ticketData!.ticketShortDetails
//                           : ticketData!.ticketShortDetails
//                               .where((value) => value.eventGroup
//                                   .toLowerCase()
//                                   .contains(selectedKey.toLowerCase()))
//                               .toList();
//
//                       print("ticketSortData ${ticketSortData.length}");
//                     });
//                   },
//                   child: TabTileWidget(
//                       headerText: countMap.values.elementAt(index).toString(),
//                       footerText: countMap.keys.elementAt(index).toUpperCase(),
//                       index: index,
//                       toggleIndex: recentTicketSelected),
//                 ),
//               )),
//
//           Visibility(
//               visible: recentTicketSelected >= 1 ? true : false,
//               child: showProgress
//                   ? const CircularProgressIndicator()
//                   : ticketSortData.isEmpty || ticketSortData == null
//                       ? /*Center(
//                         child: Padding(
//                           padding: const EdgeInsets.symmetric(vertical: 16),
//                           child: RichText(
//                             text: const TextSpan(
//                               style: TextStyle(
//                                 fontSize: 18,
//                                 color: Colors.red,
//                               ),
//                               children: <TextSpan>[
//                                 TextSpan(
//                                   text: 'No Data Found',
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       )*/
//                       const NoDataFoundWidget()
//                       : SingleChildScrollView(
//                           scrollDirection: Axis.horizontal,
//                           child: Container(
//                             margin: EdgeInsets.only(top: 10),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.center,
//                               children: ticketSortData.map((e) {
//                                 return Container(
//                                   margin: EdgeInsets.only(bottom: 10),
//                                   //width: 1252.px,
//                                   //height: 0.px,
//                                   decoration: BoxDecoration(
//                                     borderRadius: BorderRadius.circular(8),
//                                     color:
//                                         Color(int.parse("${e.color.border}")),
//                                   ),
//                                   child: Container(
//                                     margin: EdgeInsets.only(left: 5),
//                                     //width: 1248.px,
//                                     color: Color(int.parse("${e.color.fill}"))
//                                         .withOpacity(0.9),
//                                     child: Padding(
//                                       padding: EdgeInsets.only(
//                                           top: 15.px, bottom: 15.px),
//                                       child: Row(
//                                         crossAxisAlignment:
//                                             CrossAxisAlignment.start,
//                                         mainAxisAlignment:
//                                             MainAxisAlignment.start,
//                                         children: [
//                                           e.flagStatus == 1
//                                               ? Container(
//                                                   margin: EdgeInsets.only(
//                                                       left: 10,
//                                                       top: 16,
//                                                       bottom: 16),
//                                                   child: SvgPicture.asset(
//                                                       "assets/images/flag_red.svg"))
//                                               : Container(
//                                                   margin: EdgeInsets.only(
//                                                       left: 10,
//                                                       top: 16,
//                                                       bottom: 16),
//                                                   child: SvgPicture.asset(
//                                                       "assets/images/flag_grey.svg")),
//                                           Container(
//                                             margin:
//                                                 EdgeInsets.only(left: 16.px),
//                                             child: Row(
//                                               children: [
//                                                 Container(
//                                                   width: 200,
//                                                   child: Column(
//                                                     crossAxisAlignment:
//                                                         CrossAxisAlignment
//                                                             .start,
//                                                     children: [
//                                                       Text("Ticket No.",
//                                                           style: commonTextStyle(
//                                                               fontSize: 15,
//                                                               fontWeight:
//                                                                   AppSize.fw400,
//                                                               textColor:
//                                                                   ColorWrapper
//                                                                       .greyColor)),
//                                                       Text(
//                                                           e.ticketNumber != null
//                                                               ? e.ticketNumber
//                                                               : "NA",
//                                                           style: commonTextStyle(
//                                                               fontSize: 15,
//                                                               fontWeight:
//                                                                   AppSize.fw600,
//                                                               textColor:
//                                                                   ColorWrapper
//                                                                       .onLayerPrimary))
//                                                     ],
//                                                   ),
//                                                 ),
//                                                 Container(
//                                                   width: 150,
//                                                   margin: EdgeInsets.only(
//                                                       right: 10, left: 10),
//                                                   child: Column(
//                                                     crossAxisAlignment:
//                                                         CrossAxisAlignment
//                                                             .start,
//                                                     children: [
//                                                       Text("Owner",
//                                                           style: commonTextStyle(
//                                                               fontSize: 15,
//                                                               fontWeight:
//                                                                   AppSize.fw400,
//                                                               textColor:
//                                                                   ColorWrapper
//                                                                       .greyColor)),
//                                                       Text(
//                                                           e.owner != null
//                                                               ? e.owner
//                                                               : "NA",
//                                                           style: commonTextStyle(
//                                                               fontSize: 15,
//                                                               fontWeight:
//                                                                   AppSize.fw600,
//                                                               textColor:
//                                                                   ColorWrapper
//                                                                       .onLayerPrimary))
//                                                     ],
//                                                   ),
//                                                 ),
//                                                 Container(
//                                                   width: 120,
//                                                   margin: EdgeInsets.only(
//                                                       right: 10),
//                                                   child: Column(
//                                                     crossAxisAlignment:
//                                                         CrossAxisAlignment
//                                                             .start,
//                                                     children: [
//                                                       Text("Sub Call Type",
//                                                           style: commonTextStyle(
//                                                               fontSize: 15,
//                                                               fontWeight:
//                                                                   AppSize.fw400,
//                                                               textColor:
//                                                                   ColorWrapper
//                                                                       .greyColor)),
//                                                       Text(
//                                                           e.subCall != null
//                                                               ? e.subCall
//                                                               : "NA",
//                                                           style: commonTextStyle(
//                                                               fontSize: 15,
//                                                               fontWeight:
//                                                                   AppSize.fw600,
//                                                               textColor:
//                                                                   ColorWrapper
//                                                                       .onLayerPrimary))
//                                                     ],
//                                                   ),
//                                                 ),
//                                                 Container(
//                                                   width: 200,
//                                                   margin: EdgeInsets.only(
//                                                       right: 10, left: 10),
//                                                   child: Column(
//                                                     crossAxisAlignment:
//                                                         CrossAxisAlignment
//                                                             .start,
//                                                     children: [
//                                                       Text("Error",
//                                                           style: commonTextStyle(
//                                                               fontSize: 15,
//                                                               fontWeight:
//                                                                   AppSize.fw400,
//                                                               textColor:
//                                                                   ColorWrapper
//                                                                       .greyColor)),
//                                                       Text(
//                                                           e.error != null
//                                                               ? e.error
//                                                               : "NA",
//                                                           style: commonTextStyle(
//                                                               fontSize: 15,
//                                                               fontWeight:
//                                                                   AppSize.fw600,
//                                                               textColor:
//                                                                   ColorWrapper
//                                                                       .onLayerPrimary))
//                                                     ],
//                                                   ),
//                                                 ),
//                                                 Container(
//                                                   width: 120,
//                                                   margin: EdgeInsets.only(
//                                                       right: 10, left: 10),
//                                                   child: Column(
//                                                     crossAxisAlignment:
//                                                         CrossAxisAlignment
//                                                             .start,
//                                                     children: [
//                                                       Text(
//                                                           "Latest ETA Resolution",
//                                                           style: commonTextStyle(
//                                                               fontSize: 15,
//                                                               fontWeight:
//                                                                   AppSize.fw400,
//                                                               textColor:
//                                                                   ColorWrapper
//                                                                       .greyColor)),
//                                                       Text(
//                                                           e.etaDateTime != null
//                                                               ? e.etaDateTime
//                                                               : "NA",
//                                                           style: commonTextStyle(
//                                                               fontSize: 15,
//                                                               fontWeight:
//                                                                   AppSize.fw600,
//                                                               textColor:
//                                                                   ColorWrapper
//                                                                       .onLayerPrimary))
//                                                     ],
//                                                   ),
//                                                 ),
//                                                 Container(
//                                                   width: 120,
//                                                   margin: EdgeInsets.only(
//                                                       right: 10, left: 10),
//                                                   child: Column(
//                                                     crossAxisAlignment:
//                                                         CrossAxisAlignment
//                                                             .start,
//                                                     children: [
//                                                       Text("Vendor",
//                                                           style: commonTextStyle(
//                                                               fontSize: 15,
//                                                               fontWeight:
//                                                                   AppSize.fw400,
//                                                               textColor:
//                                                                   ColorWrapper
//                                                                       .greyColor)),
//                                                       Text(
//                                                           e.vendor != null
//                                                               ? e.vendor
//                                                               : "NA",
//                                                           style: commonTextStyle(
//                                                               fontSize: 15,
//                                                               fontWeight:
//                                                                   AppSize.fw600,
//                                                               textColor:
//                                                                   ColorWrapper
//                                                                       .onLayerPrimary))
//                                                     ],
//                                                   ),
//                                                 ),
//                                                 Container(
//                                                   width: 120,
//                                                   margin: EdgeInsets.only(
//                                                       right: 10, left: 10),
//                                                   child: Column(
//                                                     crossAxisAlignment:
//                                                         CrossAxisAlignment
//                                                             .start,
//                                                     children: [
//                                                       Text("ETA for Travel",
//                                                           style: commonTextStyle(
//                                                               fontSize: 15,
//                                                               fontWeight:
//                                                                   AppSize.fw400,
//                                                               textColor:
//                                                                   ColorWrapper
//                                                                       .greyColor)),
//                                                       Text(
//                                                           e.travelEta != null
//                                                               ? e.travelEta
//                                                                   .toString()
//                                                               : "NA",
//                                                           style: commonTextStyle(
//                                                               fontSize: 15,
//                                                               fontWeight:
//                                                                   AppSize.fw600,
//                                                               textColor:
//                                                                   ColorWrapper
//                                                                       .onLayerPrimary))
//                                                     ],
//                                                   ),
//                                                 ),
//                                                 Container(
//                                                   width: 50,
//                                                   margin: EdgeInsets.only(
//                                                       right: 10, left: 10),
//                                                   child: Column(
//                                                     crossAxisAlignment:
//                                                         CrossAxisAlignment
//                                                             .start,
//                                                     children: [
//                                                       InkWell(
//                                                         onTap: () {
//                                                           Navigator.push(
//                                                               context,
//                                                               MaterialPageRoute(
//                                                                   builder: (context) => TicketDetailsBreakdownScreen(
//                                                                       false,
//                                                                       e.ticketNumber ??
//                                                                           "",
//                                                                       e.atmId ??
//                                                                           "",
//                                                                       "",
//                                                                       e.flagStatus)));
//                                                         },
//                                                         child: Container(
//                                                             decoration:
//                                                                 const BoxDecoration(
//                                                               color: Colors
//                                                                   .transparent,
//                                                               borderRadius:
//                                                                   BorderRadius
//                                                                       .all(
//                                                                 Radius.circular(
//                                                                     40),
//                                                               ),
//                                                             ),
//                                                             child: Padding(
//                                                                 padding:
//                                                                     EdgeInsets
//                                                                         .all(4),
//                                                                 child: SvgPicture
//                                                                     .asset(
//                                                                         'assets/images/arrow.svg'))),
//                                                       )
//                                                     ],
//                                                   ),
//                                                 )
//                                               ],
//                                             ),
//                                           )
//                                         ],
//                                       ),
//                                     ),
//                                   ),
//                                 );
//                               }).toList(),
//                             ),
//                           ),
//                         )
//
//               // Padding(
//               //             padding: const EdgeInsets.only(top: 16.0),
//               //             child: SizedBox(
//               //               height: ticketSortData.length <= 3 ? 165 : 340,
//               //               child: GridView.builder(
//               //                 shrinkWrap: true,
//               //                 itemCount: /*sortList.length ??*/
//               //                     ticketSortData.length,
//               //                 gridDelegate:
//               //                     const SliverGridDelegateWithFixedCrossAxisCount(
//               //                   mainAxisSpacing: 16,
//               //                   crossAxisSpacing: 20,
//               //                   crossAxisCount: 3,
//               //                   childAspectRatio: 2.5,
//               //                 ),
//               //                 itemBuilder: (BuildContext context, int itemCount) {
//               //                   return InkWell(
//               //                     onTap: () {
//               //                       Navigator.push(
//               //                           context,
//               //                           MaterialPageRoute(
//               //                               builder: (context) =>
//               //                                   TicketDetailsBreakdownScreen(
//               //                                       true,
//               //                                       ticketSortData[itemCount]
//               //                                           .ticketNumber,
//               //                                       ticketSortData[itemCount]
//               //                                           .atmId,
//               //                                       "")));
//               //                     },
//               //                     child: Center(
//               //                       child: Container(
//               //                         height: 153,
//               //                         width: 408,
//               //                         decoration: BoxDecoration(
//               //                           borderRadius: BorderRadius.circular(8),
//               //                           color: const Color(0xff23A36D),
//               //                         ),
//               //                         child: Stack(
//               //                           children: [
//               //                             Positioned(
//               //                               top: 4,
//               //                               child: Container(
//               //                                 width: 408,
//               //                                 height: 150,
//               //                                 decoration: BoxDecoration(
//               //                                   borderRadius:
//               //                                       BorderRadius.circular(8),
//               //                                   color: Colors.white,
//               //                                 ),
//               //                                 child:
//               //                                     recentTaskListCardItemsSecondary(
//               //                                         index: itemCount,
//               //                                         colorCardBg: const Color(
//               //                                             0xffEFFFF8)),
//               //                               ),
//               //                             )
//               //                           ],
//               //                         ),
//               //                       ),
//               //                     ),
//               //                   );
//               //                 },
//               //               ),
//               //             ),
//               //           ),
//
//               ),
//
//           Visibility(
//               visible: recentTicketSelected == 0 ? true : false,
//               child: showProgress
//                   ? const CircularProgressIndicator()
//                   : ticketData!.ticketShortDetails.isEmpty
//                       ? Center(
//                           child: Padding(
//                             padding: const EdgeInsets.symmetric(vertical: 16),
//                             child: RichText(
//                               text: const TextSpan(
//                                 style: TextStyle(
//                                   fontSize: 18,
//                                   color: Colors.red,
//                                 ),
//                                 children: <TextSpan>[
//                                   TextSpan(
//                                     text: 'No Data Found',
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         )
//                       : SingleChildScrollView(
//                           scrollDirection: Axis.horizontal,
//                           child: Container(
//                             width: !_isGrid ? 1185.px : 1252.px,
//                             margin: EdgeInsets.only(top: 10),
//                             child: !_isGrid
//                                 ? Column(
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.center,
//                                     children:
//                                         ticketData!.ticketShortDetails.map((e) {
//                                       String latest = "NA";
//
//                                       String formatDate(String apiDate) {
//                                         if (apiDate == null ||
//                                             apiDate.isEmpty) {
//                                           return "N/A"; // Return a default value for null or empty dates
//                                         }
//                                         try {
//                                           DateTime parsedDate =
//                                               DateTime.parse(apiDate);
//                                           DateFormat outputFormat =
//                                               DateFormat("dd MMM ‘yy, h:mm a");
//                                           return outputFormat
//                                               .format(parsedDate);
//                                         } catch (e) {
//                                           return "N/A";
//                                         }
//                                       }
//
//                                       String apiDate = e.etaDateTime;
//
//                                       latest = formatDate(apiDate);
//                                       return Container(
//                                         margin: EdgeInsets.only(bottom: 10),
//                                         //width: 1252.px,
//                                         height: 76.px,
//                                         decoration: BoxDecoration(
//                                           border: Border(
//                                             left: BorderSide(
//                                               color: Color(int.parse(
//                                                   "${e.color.border}")),
//                                               width: 2.0,
//                                             ),
//                                           ),
//                                           color: Color(
//                                                   int.parse("${e.color.fill}"))
//                                               .withOpacity(0.9),
//                                         ),
//                                         child: Padding(
//                                           padding: EdgeInsets.only(
//                                               top: 15.px, bottom: 15.px),
//                                           child: Row(
//                                             crossAxisAlignment:
//                                                 CrossAxisAlignment.start,
//                                             mainAxisAlignment:
//                                                 MainAxisAlignment.start,
//                                             children: [
//                                               e.flagStatus == 1
//                                                   ? Container(
//                                                       width: 32.px,
//                                                       height: 46.px,
//                                                       padding:
//                                                           EdgeInsets.all(8.px),
//                                                       child: SvgPicture.asset(
//                                                           "assets/images/flag_red.svg"))
//                                                   : Container(
//                                                       width: 32.px,
//                                                       height: 46.px,
//                                                       padding:
//                                                           EdgeInsets.all(8.px),
//                                                       child: SvgPicture.asset(
//                                                           "assets/images/flag_grey.svg")),
//                                               Container(
//                                                 margin: EdgeInsets.only(
//                                                     left: 16.px),
//                                                 child: Row(
//                                                   children: [
//                                                     SizedBox(
//                                                       width: 12.px,
//                                                     ),
//                                                     Container(
//                                                       width: 150.px,
//                                                       height: 46.px,
//                                                       child: Column(
//                                                         crossAxisAlignment:
//                                                             CrossAxisAlignment
//                                                                 .start,
//                                                         children: [
//                                                           Text("Ticket No.",
//                                                               style: GoogleFonts.lato(
//                                                                   fontSize:
//                                                                       15.px,
//                                                                   fontWeight:
//                                                                       AppSize
//                                                                           .fw400,
//                                                                   letterSpacing:
//                                                                       -0.4.px,
//                                                                   color: Color(
//                                                                       0XFF4D4D4D))),
//                                                           SizedBox(
//                                                             height: 4.px,
//                                                           ),
//
//                                                           Tooltip(
//                                                               message:
//                                                                   "double tap to copy",
//                                                               textAlign:
//                                                                   TextAlign
//                                                                       .right,
//                                                               preferBelow:
//                                                                   false,
//                                                               excludeFromSemantics:
//                                                                   false,
//                                                               verticalOffset:
//                                                                   10,
//                                                               child: InkWell(
//                                                                 onDoubleTap:
//                                                                     () {
//                                                                   Clipboard.setData(
//                                                                       ClipboardData(
//                                                                           text:
//                                                                               e.ticketNumber));
//                                                                   ScaffoldMessenger.of(
//                                                                           context)
//                                                                       .showSnackBar(
//                                                                     SnackBar(
//                                                                         content:
//                                                                             Text('Copied to clipboard')),
//                                                                   );
//                                                                 },
//                                                                 child: Text(
//                                                                     e.ticketNumber ==
//                                                                                 null ||
//                                                                             e.ticketNumber
//                                                                                 .isEmpty
//                                                                         ? "N/A"
//                                                                         : e
//                                                                             .ticketNumber,
//                                                                     // maxLines: 1,
//                                                                     overflow:
//                                                                         TextOverflow
//                                                                             .ellipsis,
//                                                                     style: GoogleFonts.lato(
//                                                                         fontSize: 15
//                                                                             .px,
//                                                                         fontWeight:
//                                                                             AppSize
//                                                                                 .fw600,
//                                                                         letterSpacing:
//                                                                             -0.4
//                                                                                 .px,
//                                                                         color: Color(
//                                                                             0XFF2D2D2D))),
//                                                               )),
//                                                           // Text(ticket.ticketNumber == null || ticket.ticketNumber.isEmpty?
//                                                           //     "N/A":
//                                                           // ticket.ticketNumber,
//                                                           //     // maxLines: 1,
//                                                           //     // overflow: TextOverflow.ellipsis,
//                                                           //     style: GoogleFonts.lato(fontSize: 15.px, fontWeight: AppSize.fw600, letterSpacing: -0.4.px, color: Color(0XFF2D2D2D)))
//                                                         ],
//                                                       ),
//                                                     ),
//                                                     SizedBox(
//                                                       width: 12.px,
//                                                     ),
//
//                                                     Container(
//                                                       width: 94.px,
//                                                       height: 46.px,
//                                                       child: Column(
//                                                         crossAxisAlignment:
//                                                             CrossAxisAlignment
//                                                                 .start,
//                                                         children: [
//                                                           Text("Owner",
//                                                               style: GoogleFonts.lato(
//                                                                   fontSize:
//                                                                       15.px,
//                                                                   fontWeight:
//                                                                       AppSize
//                                                                           .fw400,
//                                                                   letterSpacing:
//                                                                       -0.4.px,
//                                                                   color: Color(
//                                                                       0XFF4D4D4D))),
//                                                           SizedBox(
//                                                             height: 4.px,
//                                                           ),
//                                                           Tooltip(
//                                                             message:
//                                                                 "double tap to copy",
//                                                             textAlign:
//                                                                 TextAlign.right,
//                                                             preferBelow: false,
//                                                             excludeFromSemantics:
//                                                                 false,
//                                                             verticalOffset: 10,
//                                                             child: InkWell(
//                                                               onDoubleTap: () {
//                                                                 Clipboard.setData(
//                                                                     ClipboardData(
//                                                                         text: e
//                                                                             .owner));
//                                                                 ScaffoldMessenger.of(
//                                                                         context)
//                                                                     .showSnackBar(
//                                                                   SnackBar(
//                                                                       content: Text(
//                                                                           'Copied to clipboard')),
//                                                                 );
//                                                               },
//                                                               child: Text(
//                                                                   e.owner == null ||
//                                                                           e.owner
//                                                                               .isEmpty
//                                                                       ? "N/A"
//                                                                       : e.owner,
//                                                                   overflow:
//                                                                       TextOverflow
//                                                                           .ellipsis,
//                                                                   style: GoogleFonts.lato(
//                                                                       fontSize:
//                                                                           15.px,
//                                                                       fontWeight:
//                                                                           AppSize
//                                                                               .fw600,
//                                                                       letterSpacing:
//                                                                           -0.4
//                                                                               .px,
//                                                                       color: Color(
//                                                                           0XFF2D2D2D))),
//                                                             ),
//                                                           )
//                                                         ],
//                                                       ),
//                                                     ),
//                                                     SizedBox(
//                                                       width: 12.px,
//                                                     ),
//                                                     // Container(
//                                                     //   width: 150,
//                                                     //   margin: EdgeInsets.only(right: 10,left: 10),
//                                                     //   child:Column(
//                                                     //     crossAxisAlignment: CrossAxisAlignment.start,
//                                                     //
//                                                     //     children: [
//                                                     //       Text("Owner",
//                                                     //           style: commonTextStyle(
//                                                     //               fontSize: 15,
//                                                     //               fontWeight: AppSize.fw400,
//                                                     //               textColor: ColorWrapper.greyColor)
//                                                     //       ),
//                                                     //       Text(
//                                                     //           e.owner != null?
//                                                     //           e.owner:
//                                                     //           "NA",
//                                                     //           style: commonTextStyle(
//                                                     //               fontSize: 15,
//                                                     //               fontWeight: AppSize.fw600,
//                                                     //               textColor: ColorWrapper.onLayerPrimary)
//                                                     //
//                                                     //       )
//                                                     //
//                                                     //     ],
//                                                     //   ),
//                                                     // ),
//                                                     Container(
//                                                       width: 94.px,
//                                                       height: 46.px,
//                                                       child: Column(
//                                                         crossAxisAlignment:
//                                                             CrossAxisAlignment
//                                                                 .start,
//                                                         children: [
//                                                           Text("Vendor",
//                                                               style: GoogleFonts.lato(
//                                                                   fontSize:
//                                                                       15.px,
//                                                                   fontWeight:
//                                                                       AppSize
//                                                                           .fw400,
//                                                                   letterSpacing:
//                                                                       -0.4.px,
//                                                                   color: Color(
//                                                                       0XFF4D4D4D))),
//                                                           SizedBox(
//                                                             height: 4.px,
//                                                           ),
//                                                           Tooltip(
//                                                             message:
//                                                                 "double tap to copy",
//                                                             textAlign:
//                                                                 TextAlign.right,
//                                                             preferBelow: false,
//                                                             excludeFromSemantics:
//                                                                 false,
//                                                             verticalOffset: 10,
//                                                             child: InkWell(
//                                                               onDoubleTap: () {
//                                                                 Clipboard.setData(
//                                                                     ClipboardData(
//                                                                         text: e
//                                                                             .vendor));
//                                                                 ScaffoldMessenger.of(
//                                                                         context)
//                                                                     .showSnackBar(
//                                                                   SnackBar(
//                                                                       content: Text(
//                                                                           'Copied to clipboard')),
//                                                                 );
//                                                               },
//                                                               child: Text(
//                                                                   e.vendor == null ||
//                                                                           e.vendor
//                                                                               .isEmpty
//                                                                       ? "N/A"
//                                                                       : e
//                                                                           .vendor,
//                                                                   overflow:
//                                                                       TextOverflow
//                                                                           .ellipsis,
//                                                                   style: GoogleFonts.lato(
//                                                                       fontSize:
//                                                                           15.px,
//                                                                       fontWeight:
//                                                                           AppSize
//                                                                               .fw600,
//                                                                       letterSpacing:
//                                                                           -0.4
//                                                                               .px,
//                                                                       color: Color(
//                                                                           0XFF2D2D2D))),
//                                                             ),
//                                                           )
//                                                         ],
//                                                       ),
//                                                     ),
//                                                     SizedBox(
//                                                       width: 12.px,
//                                                     ),
//                                                     Container(
//                                                       width: 150.px,
//                                                       height: 46.px,
//                                                       child: Column(
//                                                         crossAxisAlignment:
//                                                             CrossAxisAlignment
//                                                                 .start,
//                                                         children: [
//                                                           Text("Sub Call Type",
//                                                               style: GoogleFonts.lato(
//                                                                   fontSize:
//                                                                       15.px,
//                                                                   fontWeight:
//                                                                       AppSize
//                                                                           .fw400,
//                                                                   letterSpacing:
//                                                                       -0.4.px,
//                                                                   color: Color(
//                                                                       0XFF4D4D4D))),
//                                                           SizedBox(
//                                                             height: 4.px,
//                                                           ),
//                                                           Tooltip(
//                                                             message:
//                                                                 "double tap to copy",
//                                                             textAlign:
//                                                                 TextAlign.right,
//                                                             preferBelow: false,
//                                                             excludeFromSemantics:
//                                                                 false,
//                                                             verticalOffset: 10,
//                                                             child: InkWell(
//                                                                 onDoubleTap:
//                                                                     () {
//                                                                   Clipboard.setData(
//                                                                       ClipboardData(
//                                                                           text:
//                                                                               e.subCall));
//                                                                   ScaffoldMessenger.of(
//                                                                           context)
//                                                                       .showSnackBar(
//                                                                     SnackBar(
//                                                                         content:
//                                                                             Text('Copied to clipboard')),
//                                                                   );
//                                                                 },
//                                                                 child: Text(
//                                                                     e.subCall ==
//                                                                                 null ||
//                                                                             e.subCall
//                                                                                 .isEmpty
//                                                                         ? "N/A"
//                                                                         : e
//                                                                             .subCall,
//                                                                     overflow:
//                                                                         TextOverflow
//                                                                             .ellipsis,
//                                                                     style: GoogleFonts.lato(
//                                                                         fontSize: 15
//                                                                             .px,
//                                                                         fontWeight:
//                                                                             AppSize
//                                                                                 .fw600,
//                                                                         letterSpacing:
//                                                                             -0.4
//                                                                                 .px,
//                                                                         color: Color(
//                                                                             0XFF2D2D2D)))),
//                                                           )
//                                                         ],
//                                                       ),
//                                                     ),
//                                                     SizedBox(
//                                                       width: 12.px,
//                                                     ),
//                                                     // Container(
//                                                     //    width: 120,
//                                                     //   margin: EdgeInsets.only(right: 10),
//                                                     //   child:Column(
//                                                     //     crossAxisAlignment: CrossAxisAlignment.start,
//                                                     //
//                                                     //     children: [
//                                                     //       Text("Sub Call Type",
//                                                     //           style: commonTextStyle(
//                                                     //               fontSize: 15,
//                                                     //               fontWeight: AppSize.fw400,
//                                                     //               textColor: ColorWrapper.greyColor)
//                                                     //       ),
//                                                     //       Text(
//                                                     //           e.subCall != null?
//                                                     //           e.subCall:
//                                                     //           "NA",
//                                                     //           style: commonTextStyle(
//                                                     //               fontSize: 15,
//                                                     //               fontWeight: AppSize.fw600,
//                                                     //               textColor: ColorWrapper.onLayerPrimary)
//                                                     //
//                                                     //       )
//                                                     //
//                                                     //     ],
//                                                     //   ),
//                                                     // ),
//                                                     Container(
//                                                       width: 150.px,
//                                                       height: 46.px,
//                                                       child: Column(
//                                                         crossAxisAlignment:
//                                                             CrossAxisAlignment
//                                                                 .start,
//                                                         children: [
//                                                           Text("Error",
//                                                               style: GoogleFonts.lato(
//                                                                   fontSize:
//                                                                       15.px,
//                                                                   fontWeight:
//                                                                       AppSize
//                                                                           .fw400,
//                                                                   letterSpacing:
//                                                                       -0.4.px,
//                                                                   color: Color(
//                                                                       0XFF4D4D4D))),
//                                                           SizedBox(
//                                                             height: 4.px,
//                                                           ),
//                                                           Tooltip(
//                                                             message:
//                                                                 "double tap to copy",
//                                                             textAlign:
//                                                                 TextAlign.right,
//                                                             preferBelow: false,
//                                                             excludeFromSemantics:
//                                                                 false,
//                                                             verticalOffset: 10,
//                                                             child: InkWell(
//                                                                 onDoubleTap:
//                                                                     () {
//                                                                   Clipboard.setData(
//                                                                       ClipboardData(
//                                                                           text:
//                                                                               e.error));
//                                                                   ScaffoldMessenger.of(
//                                                                           context)
//                                                                       .showSnackBar(
//                                                                     SnackBar(
//                                                                         content:
//                                                                             Text('Copied to clipboard')),
//                                                                   );
//                                                                 },
//                                                                 child: Text(
//                                                                     e.error ==
//                                                                                 null ||
//                                                                             e.error
//                                                                                 .isEmpty
//                                                                         ? "N/A"
//                                                                         : e
//                                                                             .error,
//                                                                     overflow: TextOverflow
//                                                                         .ellipsis,
//                                                                     style: GoogleFonts.lato(
//                                                                         fontSize: 15
//                                                                             .px,
//                                                                         fontWeight:
//                                                                             AppSize
//                                                                                 .fw600,
//                                                                         letterSpacing:
//                                                                             -0.4
//                                                                                 .px,
//                                                                         color: Color(
//                                                                             0XFF2D2D2D)))),
//                                                           )
//                                                         ],
//                                                       ),
//                                                     ),
//                                                     SizedBox(
//                                                       width: 12.px,
//                                                     ),
//                                                     Container(
//                                                       width: 150.px,
//                                                       height: 46.px,
//                                                       child: Column(
//                                                         crossAxisAlignment:
//                                                             CrossAxisAlignment
//                                                                 .start,
//                                                         children: [
//                                                           Text(
//                                                               "Latest Resolution ETA",
//                                                               style: GoogleFonts.lato(
//                                                                   fontSize:
//                                                                       15.px,
//                                                                   fontWeight:
//                                                                       AppSize
//                                                                           .fw400,
//                                                                   letterSpacing:
//                                                                       -0.4.px,
//                                                                   color: Color(
//                                                                       0XFF4D4D4D))),
//                                                           SizedBox(
//                                                             height: 4.px,
//                                                           ),
//                                                           Tooltip(
//                                                             message:
//                                                                 "double tap to copy",
//                                                             textAlign:
//                                                                 TextAlign.right,
//                                                             preferBelow: false,
//                                                             excludeFromSemantics:
//                                                                 false,
//                                                             verticalOffset: 10,
//                                                             child: InkWell(
//                                                                 onDoubleTap:
//                                                                     () {
//                                                                   Clipboard.setData(
//                                                                       ClipboardData(
//                                                                           text:
//                                                                               e.etaDateTime));
//                                                                   ScaffoldMessenger.of(
//                                                                           context)
//                                                                       .showSnackBar(
//                                                                     SnackBar(
//                                                                         content:
//                                                                             Text('Copied to clipboard')),
//                                                                   );
//                                                                 },
//                                                                 child: Text(
//                                                                     latest,
//                                                                     overflow:
//                                                                         TextOverflow
//                                                                             .ellipsis,
//                                                                     style: GoogleFonts.lato(
//                                                                         fontSize: 15
//                                                                             .px,
//                                                                         fontWeight:
//                                                                             AppSize
//                                                                                 .fw600,
//                                                                         letterSpacing:
//                                                                             -0.4
//                                                                                 .px,
//                                                                         color: Color(
//                                                                             0XFF2D2D2D)))),
//                                                           ),
//                                                         ],
//                                                       ),
//                                                     ),
//                                                     SizedBox(
//                                                       width: 12.px,
//                                                     ),
//                                                     Container(
//                                                       width: 120,
//                                                       margin: EdgeInsets.only(
//                                                           right: 10, left: 10),
//                                                       child: Column(
//                                                         crossAxisAlignment:
//                                                             CrossAxisAlignment
//                                                                 .start,
//                                                         children: [
//                                                           Text("ETA for Travel",
//                                                               style: commonTextStyle(
//                                                                   fontSize: 15,
//                                                                   fontWeight:
//                                                                       AppSize
//                                                                           .fw400,
//                                                                   textColor:
//                                                                       ColorWrapper
//                                                                           .greyColor)),
//                                                           Text(
//                                                               e.travelEta !=
//                                                                       null
//                                                                   ? e.travelEta
//                                                                       .toString()
//                                                                   : "NA",
//                                                               style: commonTextStyle(
//                                                                   fontSize: 15,
//                                                                   fontWeight:
//                                                                       AppSize
//                                                                           .fw600,
//                                                                   textColor:
//                                                                       ColorWrapper
//                                                                           .onLayerPrimary))
//                                                         ],
//                                                       ),
//                                                     ),
//                                                     SizedBox(
//                                                       width: 12.px,
//                                                     ),
//                                                     Container(
//                                                       width: 60.px,
//                                                       height:60.px,
//                                                       child: Column(
//                                                         crossAxisAlignment: CrossAxisAlignment.start,
//                                                         children: [
//                                                           Container(
//                                                             decoration: const BoxDecoration(
//                                                               color: Color(0XFFFFEBEE),
//                                                               borderRadius: BorderRadius.all(
//                                                                 Radius.circular(10),
//                                                               ),
//                                                             ),
//                                                             child: Padding(
//                                                               padding: const EdgeInsets.all(4),
//                                                               child: Column(
//                                                                 children: [
//                                                                   SvgPicture.asset('assets/images/eta_clock.svg'),
//                                                                   Text(
//                                                                     '${e.downTime ?? 0}',
//                                                                     style: GoogleFonts.lato(
//                                                                       textStyle: const TextStyle(
//                                                                         fontSize: 12,
//                                                                         letterSpacing: -0.4,
//                                                                         fontWeight: AppSize.fw400,
//                                                                         color: Color(0XFF2D2D2D),
//                                                                       ),
//                                                                     ),
//                                                                   ),
//                                                                 ],
//                                                               ),
//                                                             ),
//                                                           ),
//                                                         ],
//                                                       ),
//                                                     ),
//                                                     Container(
//                                                       width: 50.px,
//                                                       height: 46.px,
//                                                       child: Column(
//                                                         crossAxisAlignment:
//                                                             CrossAxisAlignment
//                                                                 .start,
//                                                         children: [
//                                                           InkWell(
//                                                             onTap: () {
//                                                               Navigator.push(
//                                                                   context,
//                                                                   MaterialPageRoute(
//                                                                       builder: (context) => TicketDetailsBreakdownScreen(
//                                                                           false,
//                                                                           e.ticketNumber ??
//                                                                               "",
//                                                                           e.atmId ??
//                                                                               "",
//                                                                           "",
//                                                                           e.flagStatus)));
//                                                             },
//                                                             child: Container(
//                                                                 decoration:
//                                                                     const BoxDecoration(
//                                                                   color: Colors
//                                                                       .transparent,
//                                                                   borderRadius:
//                                                                       BorderRadius
//                                                                           .all(
//                                                                     Radius
//                                                                         .circular(
//                                                                             40),
//                                                                   ),
//                                                                 ),
//                                                                 child: Padding(
//                                                                   padding:
//                                                                       EdgeInsets
//                                                                           .all(4
//                                                                               .px),
//                                                                   child: SvgPicture
//                                                                       .asset(
//                                                                           'assets/images/arrow.svg'),
//                                                                 )),
//                                                           )
//                                                         ],
//                                                       ),
//                                                     ),
//                                                     // Container(
//                                                     //   width: 50,
//                                                     //   margin: EdgeInsets.only(right: 10,left: 10),
//                                                     //   child:Column(
//                                                     //     crossAxisAlignment: CrossAxisAlignment.start,
//                                                     //
//                                                     //     children: [
//                                                     //       InkWell(
//                                                     //         onTap: (){
//                                                     //           Navigator.push(
//                                                     //               context,
//                                                     //               MaterialPageRoute(
//                                                     //                   builder: (context) => TicketDetailsBreakdownScreen(
//                                                     //                       false,
//                                                     //
//                                                     //                       e.ticketNumber ??
//                                                     //                           "",
//                                                     //                       e.atmId ??
//                                                     //                           "",
//                                                     //                       "",e.flagStatus)));
//                                                     //         },
//                                                     //         child: Container(
//                                                     //             decoration: const BoxDecoration(
//                                                     //               color: Colors.transparent,
//                                                     //               borderRadius: BorderRadius.all(
//                                                     //                 Radius.circular(40),
//                                                     //               ),
//                                                     //             ),
//                                                     //             child: Padding(
//                                                     //                 padding: EdgeInsets.all(4),
//                                                     //                 child: SvgPicture.asset('assets/images/arrow.svg')
//                                                     //             )
//                                                     //         ),
//                                                     //       )
//                                                     //
//                                                     //     ],
//                                                     //   ),
//                                                     // )
//                                                   ],
//                                                 ),
//                                               )
//                                             ],
//                                           ),
//                                         ),
//                                       );
//                                     }).toList(),
//                                   )
//                                 : Container(
//                                     height: 238.px,
//                                     child: GridView(
//                                       gridDelegate:
//                                           SliverGridDelegateWithFixedCrossAxisCount(
//                                         crossAxisCount:
//                                             3, // Number of columns in the grid
//                                         crossAxisSpacing:
//                                             8.px, // Spacing between columns
//                                         mainAxisSpacing:
//                                             8.px, // Spacing between rows
//                                       ),
//                                       shrinkWrap:
//                                           true, // Allows GridView to shrink-wrap its content
//                                       physics: NeverScrollableScrollPhysics(),
//                                       children: ticketData!.ticketShortDetails
//                                           .map((e) {
//                                         String latest = "NA";
//
//                                         String formatDate(String apiDate) {
//                                           if (apiDate == null ||
//                                               apiDate.isEmpty) {
//                                             return "N/A"; // Return a default value for null or empty dates
//                                           }
//                                           try {
//                                             DateTime parsedDate =
//                                                 DateTime.parse(apiDate);
//                                             DateFormat outputFormat =
//                                                 DateFormat(
//                                                     "dd MMM ‘yy, h:mm a");
//                                             return outputFormat
//                                                 .format(parsedDate);
//                                           } catch (e) {
//                                             return "N/A";
//                                           }
//                                         }
//
//                                         String apiDate = e.etaDateTime;
//
//                                         latest = formatDate(apiDate);
//                                         return Container(
//                                           decoration:
//                                           BoxDecoration(
//                                             borderRadius:
//                                             BorderRadius.circular(8.0),
//                                             border:
//                                             Border(
//                                               top:
//                                               BorderSide(color: Color(int.parse("${e.color.border}")), width: 4), // Top border color
//                                             ),
//                                             color:
//                                             Color(int.parse("${e.color.fill}")).withOpacity(0.9),
//
//                                           ),
//                                           child: Column(
//                                             crossAxisAlignment:
//                                             CrossAxisAlignment.start,
//                                             children: [
//                                               Padding(
//                                                 padding: EdgeInsets.only(
//                                                   right: 12.px,
//                                                   left: 12.px,
//                                                   top: 12.px,
//                                                 ),
//                                                 child: Row(
//                                                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                                   crossAxisAlignment: CrossAxisAlignment.start,
//
//                                                   children: [
//                                                     Row(
//                                                       crossAxisAlignment: CrossAxisAlignment.start,
//                                                       children: [
//                                                         Text(
//                                                           "Ticket No: ",
//                                                           style: GoogleFonts.lato(fontSize: 15.px, fontWeight: AppSize.fw400, color: AppColor.greyLightColor, letterSpacing: -0.4.px),
//                                                         ),
//                                                         Tooltip(
//                                                             message: "double tap to copy",
//                                                             textAlign: TextAlign.right,
//                                                             preferBelow: false,
//                                                             excludeFromSemantics: false,
//                                                             verticalOffset: 10,
//                                                             child: InkWell(
//                                                               onDoubleTap: () {
//                                                                 Clipboard.setData(ClipboardData(text: e.ticketNumber));
//                                                                 ScaffoldMessenger.of(context).showSnackBar(
//                                                                   SnackBar(content: Text('Copied to clipboard')),
//                                                                 );
//                                                               },
//                                                               child: Text(e.ticketNumber == null || e.ticketNumber.isEmpty ? "N/A" : e.ticketNumber,
//                                                                   // maxLines: 1,
//                                                                   // overflow: TextOverflow.ellipsis,
//                                                                   style: GoogleFonts.lato(fontSize: 15.px, fontWeight: AppSize.fw600, letterSpacing: -0.4.px, color: Color(0XFF2D2D2D))),
//                                                             )),
//                                                       ],
//                                                     ),
//                                                     e.flagStatus == 1
//                                                         ? Container(
//                                                         width: 32.px,
//                                                         height: 46.px,
//                                                         padding:
//                                                         EdgeInsets.all(8.px),
//                                                         child: SvgPicture.asset(
//                                                             "assets/images/flag_red.svg"))
//                                                         : Container(
//                                                         width: 32.px,
//                                                         height: 46.px,
//                                                         padding:
//                                                         EdgeInsets.all(8.px),
//                                                         child: SvgPicture.asset(
//                                                             "assets/images/flag_grey.svg")),
//                                                   ],
//                                                 ),
//                                               ),
//                                               Padding(
//                                                 padding: EdgeInsets.only(
//                                                   right: 12.px,
//                                                   left: 12.px,
//                                                   top: 12.px,
//                                                 ),
//                                                 child: Row(
//                                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                                   children: [
//                                                     Container(
//                                                       width: 150.px,
//                                                       child: Column(
//                                                         crossAxisAlignment: CrossAxisAlignment.start,
//                                                         children: [
//                                                           Column(
//                                                             crossAxisAlignment: CrossAxisAlignment.start,
//                                                             children: [
//                                                               Text(
//                                                                 "Owner",
//                                                                 style: GoogleFonts.lato(fontSize: 15.px, fontWeight: AppSize.fw400, color: AppColor.greyLightColor, letterSpacing: -0.4.px),
//                                                               ),
//                                                               SizedBox(
//                                                                 height: 4.px,
//                                                               ),
//                                                               Tooltip(
//                                                                   message: "double tap to copy",
//                                                                   textAlign: TextAlign.right,
//                                                                   preferBelow: false,
//                                                                   excludeFromSemantics: false,
//                                                                   verticalOffset: 10,
//                                                                   child: InkWell(
//                                                                     onDoubleTap: () {
//                                                                       Clipboard.setData(ClipboardData(text: e.owner));
//                                                                       ScaffoldMessenger.of(context).showSnackBar(
//                                                                         SnackBar(content: Text('Copied to clipboard')),
//                                                                       );
//                                                                     },
//                                                                     child: Text(e.owner == null || e.owner.isEmpty ? "N/A" : e.owner,
//                                                                         // maxLines: 1,
//                                                                         // overflow: TextOverflow.ellipsis,
//                                                                         style: GoogleFonts.lato(fontSize: 15.px, fontWeight: AppSize.fw600, letterSpacing: -0.4.px, color: Color(0XFF2D2D2D))),
//                                                                   )),
//                                                             ],
//                                                           ),
//                                                           SizedBox(
//                                                             height: 8.px,
//                                                           ),
//                                                           Column(
//                                                             crossAxisAlignment: CrossAxisAlignment.start,
//                                                             children: [
//                                                               Text(
//                                                                 "Latest Resolution ETA",
//                                                                 style: GoogleFonts.lato(fontSize: 15.px, fontWeight: AppSize.fw400, color: AppColor.greyLightColor, letterSpacing: -0.4.px),
//                                                               ),
//                                                               SizedBox(
//                                                                 height: 4.px,
//                                                               ),
//                                                               Tooltip(
//                                                                   message: "double tap to copy",
//                                                                   textAlign: TextAlign.right,
//                                                                   preferBelow: false,
//                                                                   excludeFromSemantics: false,
//                                                                   verticalOffset: 10,
//                                                                   child: InkWell(
//                                                                     onDoubleTap: () {
//                                                                       Clipboard.setData(ClipboardData(text: e.etaDateTime));
//                                                                       ScaffoldMessenger.of(context).showSnackBar(
//                                                                         SnackBar(content: Text('Copied to clipboard')),
//                                                                       );
//                                                                     },
//                                                                     child: Text(latest == null || latest.isEmpty ? "N/A" : latest,
//                                                                         // maxLines: 1,
//                                                                         // overflow: TextOverflow.ellipsis,
//                                                                         style: GoogleFonts.lato(fontSize: 15.px, fontWeight: AppSize.fw600, letterSpacing: -0.4.px, color: Color(0XFF2D2D2D))),
//                                                                   )),
//                                                             ],
//                                                           ),
//                                                           SizedBox(
//                                                             height: 8.px,
//                                                           ),
//                                                           Container()
//                                                         ],
//                                                       ),
//                                                     ),
//                                                     SizedBox(
//                                                       width: 12.px,
//                                                     ),
//                                                     Container(
//                                                       width: 150.px,
//                                                       child: Column(
//                                                         crossAxisAlignment: CrossAxisAlignment.start,
//                                                         children: [
//                                                           Column(
//                                                             crossAxisAlignment: CrossAxisAlignment.start,
//                                                             children: [
//                                                               Text(
//                                                                 "Sub Call Type",
//                                                                 style: GoogleFonts.lato(fontSize: 15.px, fontWeight: AppSize.fw400, color: AppColor.greyLightColor, letterSpacing: -0.4.px),
//                                                               ),
//                                                               SizedBox(
//                                                                 height: 4.px,
//                                                               ),
//                                                               Tooltip(
//                                                                   message: "double tap to copy",
//                                                                   textAlign: TextAlign.right,
//                                                                   preferBelow: false,
//                                                                   excludeFromSemantics: false,
//                                                                   verticalOffset: 10,
//                                                                   child: InkWell(
//                                                                     onDoubleTap: () {
//                                                                       Clipboard.setData(ClipboardData(text: e.subCall));
//                                                                       ScaffoldMessenger.of(context).showSnackBar(
//                                                                         SnackBar(content: Text('Copied to clipboard')),
//                                                                       );
//                                                                     },
//                                                                     child: Text(e.subCall == null || e.subCall.isEmpty ? "N/A" : e.subCall,
//                                                                         // maxLines: 1,
//                                                                         overflow: TextOverflow.ellipsis,
//                                                                         style: GoogleFonts.lato(fontSize: 15.px, fontWeight: AppSize.fw600, letterSpacing: -0.4.px, color: Color(0XFF2D2D2D))),
//                                                                   )),
//                                                             ],
//                                                           ),
//                                                           SizedBox(height: 8.px),
//                                                           Column(
//                                                             crossAxisAlignment: CrossAxisAlignment.start,
//                                                             children: [
//                                                               Text(
//                                                                 "Vendor",
//                                                                 style: GoogleFonts.lato(fontSize: 15.px, fontWeight: AppSize.fw400, color: AppColor.greyLightColor, letterSpacing: -0.4.px),
//                                                               ),
//                                                               SizedBox(
//                                                                 height: 4.px,
//                                                               ),
//                                                               Tooltip(
//                                                                   message: "double tap to copy",
//                                                                   textAlign: TextAlign.right,
//                                                                   preferBelow: false,
//                                                                   excludeFromSemantics: false,
//                                                                   verticalOffset: 10,
//                                                                   child: InkWell(
//                                                                     onDoubleTap: () {
//                                                                       Clipboard.setData(ClipboardData(text: e.vendor));
//                                                                       ScaffoldMessenger.of(context).showSnackBar(
//                                                                         SnackBar(content: Text('Copied to clipboard')),
//                                                                       );
//                                                                     },
//                                                                     child: Text(e.vendor == null || e.vendor.isEmpty ? "N/A" : e.vendor,
//                                                                         // maxLines: 1,
//                                                                         // overflow: TextOverflow.ellipsis,
//                                                                         style: GoogleFonts.lato(fontSize: 15.px, fontWeight: AppSize.fw600, letterSpacing: -0.4.px, color: Color(0XFF2D2D2D))),
//                                                                   )),
//                                                             ],
//                                                           ),
//                                                         ],
//                                                       ),
//                                                     ),
//                                                     //SizedBox(width: 12.px,),
//                                                     Padding(
//                                                       padding: const EdgeInsets.all(12.0),
//                                                       child: Container(
//                                                         width: 50.px,
//                                                         child: Column(
//                                                           crossAxisAlignment: CrossAxisAlignment.start,
//                                                           children: [
//                                                             Container(
//                                                               decoration: const BoxDecoration(
//                                                                 color: Color(0XFFFFEBEE),
//                                                                 borderRadius: BorderRadius.all(
//                                                                   Radius.circular(10),
//                                                                 ),
//                                                               ),
//                                                               child: Padding(
//                                                                 padding: const EdgeInsets.all(4),
//                                                                 child: Column(
//                                                                   children: [
//                                                                     SvgPicture.asset('assets/images/eta_clock.svg'),
//                                                                     Text(
//                                                                       '${e.downTime ?? 0}',
//                                                                       style: GoogleFonts.lato(
//                                                                         textStyle: const TextStyle(
//                                                                           fontSize: 12,
//                                                                           letterSpacing: -0.4,
//                                                                           fontWeight: AppSize.fw400,
//                                                                           color: Color(0XFF2D2D2D),
//                                                                         ),
//                                                                       ),
//                                                                     ),
//                                                                   ],
//                                                                 ),
//                                                               ),
//                                                             ),
//                                                           ],
//                                                         ),
//                                                       ),
//                                                     ),
//                                                   ],
//                                                 ),
//                                               ),
//                                               Container(
//                                                 height: 61.px,
//                                                 decoration: BoxDecoration(
//                                                   borderRadius: BorderRadius.only(
//                                                     bottomLeft: Radius.circular(8.px), // Round bottom-left corner
//                                                     bottomRight: Radius.circular(8.px), // Round bottom-right corner
//                                                   ),
//                                                   color: AppColor.whiteColor,
//                                                 ),
//                                                 child: Column(
//                                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                                   children: [
//                                                     Padding(
//                                                       padding: EdgeInsets.only(
//                                                         right: 12.px,
//                                                         left: 12.px,
//                                                         top: 4.px,
//                                                       ),
//                                                       child: Row(
//                                                         children: [
//                                                           Text(
//                                                             "Error ",
//                                                             style: GoogleFonts.lato(fontSize: 15.px, fontWeight: AppSize.fw400, color: AppColor.greyLightColor, letterSpacing: -0.4.px),
//                                                           ),
//                                                           SizedBox(
//                                                             height: 4.px,
//                                                           ),
//                                                           Tooltip(
//                                                               message: "double tap to copy",
//                                                               textAlign: TextAlign.right,
//                                                               preferBelow: false,
//                                                               excludeFromSemantics: false,
//                                                               verticalOffset: 10,
//                                                               child: InkWell(
//                                                                 onDoubleTap: () {
//                                                                   Clipboard.setData(ClipboardData(text: e.error));
//                                                                   ScaffoldMessenger.of(context).showSnackBar(
//                                                                     SnackBar(content: Text('Copied to clipboard')),
//                                                                   );
//                                                                 },
//                                                                 child: Text(e.error == null || e.error.isEmpty ? "N/A" : e.error,
//                                                                     // maxLines: 1,
//                                                                     // overflow: TextOverflow.ellipsis,
//                                                                     style: GoogleFonts.lato(fontSize: 15.px, fontWeight: AppSize.fw600, letterSpacing: -0.4.px, color: Color(0XFF2D2D2D))),
//                                                               )),
//                                                         ],
//                                                       ),
//                                                     ),
//                                                     Padding(
//                                                       padding: EdgeInsets.only(right: 12.px, left: 12.px, top: 4.px, bottom: 8.px),
//                                                       child: Row(
//                                                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                                         children: [
//                                                           Row(
//                                                             children: [
//                                                               Text(
//                                                                 "ETA for Travel ",
//                                                                 style: GoogleFonts.lato(fontSize: 15.px, fontWeight: AppSize.fw400, color: AppColor.greyLightColor, letterSpacing: -0.4.px),
//                                                               ),
//                                                               SizedBox(
//                                                                 height: 4.px,
//                                                               ),
//                                                               Tooltip(
//                                                                   message: "double tap to copy",
//                                                                   textAlign: TextAlign.right,
//                                                                   preferBelow: false,
//                                                                   excludeFromSemantics: false,
//                                                                   verticalOffset: 10,
//                                                                   child: InkWell(
//                                                                     onDoubleTap: () {
//                                                                       Clipboard.setData(ClipboardData(text: e.travelEta.toString()));
//                                                                       ScaffoldMessenger.of(context).showSnackBar(
//                                                                         SnackBar(content: Text('Copied to clipboard')),
//                                                                       );
//                                                                     },
//                                                                     child: Text(e.travelEta == null || e.travelEta.toString().isEmpty ? "N/A" : e.travelEta.toString(),
//                                                                         // maxLines: 1,
//                                                                         // overflow: TextOverflow.ellipsis,
//                                                                         style: GoogleFonts.lato(fontSize: 15.px, fontWeight: AppSize.fw600, letterSpacing: -0.4.px, color: Color(0XFF2D2D2D))),
//                                                                   )),
//                                                             ],
//                                                           ),
//                                                           InkWell(
//                                                             onTap: () async {
//                                                               Navigator.push(
//                                                                   context,
//                                                                   MaterialPageRoute(
//                                                                       builder: (context) => TicketDetailsBreakdownScreen(
//                                                                           false,
//                                                                           e.ticketNumber ??
//                                                                               "",
//                                                                           e.atmId ??
//                                                                               "",
//                                                                           "",
//                                                                           e.flagStatus)));
//                                                             },
//                                                             child: Container(
//                                                               height: 24.px,
//                                                               width: 24.px,
//                                                               padding: EdgeInsets.all(4.px),
//                                                               decoration: BoxDecoration(
//                                                                 color: AppColor.greyColor, // Background color of the circle
//                                                                 shape: BoxShape.circle, // Makes the container circular
//                                                               ),
//                                                               child: SvgPicture.asset("assets/images/arrow.svg"),
//                                                             ),
//                                                           )
//                                                         ],
//                                                       ),
//                                                     ),
//                                                   ],
//                                                 ),
//                                               )
//                                             ],
//                                           ),
//                                         );
//
//                                       }).toList(),
//                                     ),
//                                   ),
//                           ),
//                         )),
//         ],
//       );
//
//   Widget recentTaskListCardItemsPrimary(
//           {required Color? colorCardBg, required int index}) =>
//       Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Container(
//           //   height: 130,
//           //   width: 390,
//           //   color: colorCardBg,
//           //   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//           //   child: Column(
//           //     crossAxisAlignment: CrossAxisAlignment.start,
//           //     children: [
//           //       SizedBox(
//           //         height: 20,
//           //         child: Row(
//           //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           //           children: [
//           //             RichText(
//           //               text: TextSpan(
//           //                 style: const TextStyle(
//           //                   fontSize: 12,
//           //                   color: Color(0xff737373),
//           //                 ),
//           //                 children: <TextSpan>[
//           //                   TextSpan(
//           //                       text: 'Ticket No. ',
//           //                       style: commonTextStyle(
//           //                           fontSize: 15,
//           //                           fontWeight: AppSize.fw400,
//           //                           textColor: ColorWrapper.greyColor)),
//           //                   TextSpan(
//           //                       text: ticketData?.ticketShortDetails[index]
//           //                                   .ticketNumber !=
//           //                               null
//           //                           ? '${ticketData?.ticketShortDetails[index].ticketNumber}'
//           //                           : 'N/A',
//           //                       style: commonTextStyle(
//           //                           fontSize: 15,
//           //                           fontWeight: AppSize.fw600,
//           //                           textColor: ColorWrapper.onLayerPrimary)),
//           //                 ],
//           //               ),
//           //             ),
//           //             // RichText(
//           //             //   text: TextSpan(
//           //             //     style: const TextStyle(
//           //             //       fontSize: 12,
//           //             //       color: Color(0xff737373),
//           //             //     ),
//           //             //     children: <TextSpan>[
//           //             //       TextSpan(
//           //             //         text: getDateTime(ticketData
//           //             //             ?.ticketShortDetails[index].etaDateTime
//           //             //             .toString()),
//           //             //       ),
//           //             //     ],
//           //             //   ),
//           //             // ),
//           //             ticketData?.ticketShortDetails[index].flagStatus == 1
//           //                 ? SvgPicture.asset("assets/images/red_flag.svg")
//           //                 : Container()
//           //           ],
//           //         ),
//           //       ),
//           //       const Expanded(
//           //           child: SizedBox(
//           //         height: 20,
//           //       )),
//           //       Row(
//           //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           //         children: [
//           //           Column(
//           //             crossAxisAlignment: CrossAxisAlignment.start,
//           //             children: [
//           //               Text('Owner',
//           //                   style: commonTextStyle(
//           //                       fontSize: 15,
//           //                       fontWeight: AppSize.fw400,
//           //                       textColor: ColorWrapper.greyColor)),
//           //               Text(
//           //                 ticketData?.ticketShortDetails[index].owner != null
//           //                     ? '${ticketData?.ticketShortDetails[index].owner}'
//           //                     : 'N/A',
//           //                 style: commonTextStyle(
//           //                     fontSize: 15,
//           //                     fontWeight: AppSize.fw600,
//           //                     textColor: ColorWrapper.onLayerPrimary),
//           //               ),
//           //             ],
//           //           ),
//           //           Column(
//           //             crossAxisAlignment: CrossAxisAlignment.start,
//           //             children: [
//           //               Text(
//           //                 'Sub Call Type',
//           //                 style: commonTextStyle(
//           //                     fontSize: 15,
//           //                     fontWeight: AppSize.fw400,
//           //                     textColor: ColorWrapper.greyColor),
//           //               ),
//           //               Text(
//           //                 ticketData?.ticketShortDetails[index].subCall != null
//           //                     ? '${ticketData?.ticketShortDetails[index].subCall}'
//           //                     : 'N/A',
//           //                 style: commonTextStyle(
//           //                     fontSize: 15,
//           //                     fontWeight: AppSize.fw600,
//           //                     textColor: ColorWrapper.onLayerPrimary),
//           //               ),
//           //             ],
//           //           ),
//           //           Container(
//           //             width: 50,
//           //             height: 50,
//           //             margin: const EdgeInsets.symmetric(horizontal: 8),
//           //             padding: const EdgeInsets.symmetric(horizontal: 4),
//           //             decoration: BoxDecoration(
//           //                 borderRadius: BorderRadius.circular(2),
//           //                 color: const Color(0xffFFEBEE)),
//           //             child: Column(
//           //               mainAxisAlignment: MainAxisAlignment.center,
//           //               crossAxisAlignment: CrossAxisAlignment.center,
//           //               children: [
//           //                 const Icon(
//           //                   Icons.update,
//           //                   color: AppColor.darkRedColor,
//           //                   size: 16,
//           //                 ),
//           //                 Text(
//           //                   ticketData?.ticketShortDetails[index].downTime !=
//           //                           null
//           //                       ? '${ticketData?.ticketShortDetails[index].downTime}'
//           //                       : 'N/A',
//           //                   textAlign: TextAlign.center,
//           //                   style: commonTextStyle(
//           //                       fontSize: 12,
//           //                       fontWeight: AppSize.fw400,
//           //                       textColor: AppColor.darkRedColor),
//           //                 ),
//           //               ],
//           //             ),
//           //           ),
//           //         ],
//           //       ),
//           //       const Expanded(
//           //           child: SizedBox(
//           //         height: 8,
//           //       )),
//           //       Column(
//           //         crossAxisAlignment: CrossAxisAlignment.start,
//           //         children: [
//           //           Text('Latest Resolution ETA',
//           //               style: commonTextStyle(
//           //                   fontSize: 15,
//           //                   fontWeight: AppSize.fw400,
//           //                   textColor: ColorWrapper.greyColor)),
//           //           Text(
//           //             ticketData?.ticketShortDetails[index].etaDateTime != null
//           //                 ? '${ticketData?.ticketShortDetails[index].etaDateTime}'
//           //                 : 'N/A',
//           //             style: commonTextStyle(
//           //                 fontSize: 15,
//           //                 fontWeight: AppSize.fw600,
//           //                 textColor: ColorWrapper.onLayerPrimary),
//           //           ),
//           //         ],
//           //       ),
//           //     ],
//           //   ),
//           // ),
//           // Padding(
//           //   padding: const EdgeInsets.all(8.0),
//           //   child: RichText(
//           //     text: TextSpan(
//           //       style: const TextStyle(
//           //         fontSize: 15,
//           //         color: Color(0xff737373),
//           //       ),
//           //       children: <TextSpan>[
//           //         TextSpan(
//           //             text: 'Error ',
//           //             style: commonTextStyle(
//           //                 fontSize: 15,
//           //                 fontWeight: AppSize.fw400,
//           //                 textColor: ColorWrapper.greyColor)),
//           //         TextSpan(
//           //           text: ticketData?.ticketShortDetails[index].error != null
//           //               ? '${ticketData?.ticketShortDetails[index].error}'
//           //               : 'N/A',
//           //           style: commonTextStyle(
//           //               fontSize: 15,
//           //               fontWeight: AppSize.fw600,
//           //               textColor: ColorWrapper.onLayerPrimary),
//           //         ),
//           //       ],
//           //     ),
//           //   ),
//           // ),
//           // Container(
//           //   width: 390,
//           //   padding: const EdgeInsets.symmetric(horizontal: 8.0),
//           //   child: Row(
//           //     children: [
//           //       RichText(
//           //         text: TextSpan(
//           //           style: const TextStyle(
//           //             fontSize: 15,
//           //             color: Color(0xff737373),
//           //           ),
//           //           children: <TextSpan>[
//           //             TextSpan(
//           //                 text: 'ETA for Travel ',
//           //                 style: commonTextStyle(
//           //                     fontSize: 15,
//           //                     fontWeight: AppSize.fw400,
//           //                     textColor: ColorWrapper.greyColor)),
//           //             TextSpan(
//           //               text:
//           //                   ticketData?.ticketShortDetails[index].travelTime !=
//           //                           null
//           //                       ? 'Started @ '
//           //                       : '',
//           //               style: commonTextStyle(
//           //                   fontSize: 15,
//           //                   fontWeight: AppSize.fw600,
//           //                   textColor: ColorWrapper.onLayerPrimary),
//           //             ),
//           //             TextSpan(
//           //                 text: ticketData
//           //                             ?.ticketShortDetails[index].travelTime.toString() !=
//           //                         null
//           //                     ? ticketData?.ticketShortDetails[index].travelTime.toString()
//           //                     : '',
//           //                 style: commonTextStyle(
//           //                     fontSize: 15,
//           //                     fontWeight: AppSize.fw600,
//           //                     textColor: ColorWrapper.primaryColor)),
//           //             TextSpan(
//           //               text:
//           //                   ticketData?.ticketShortDetails[index].travelTime !=
//           //                           null
//           //                       ? ' Duration : '
//           //                       : '',
//           //               style: commonTextStyle(
//           //                   fontSize: 15,
//           //                   fontWeight: AppSize.fw600,
//           //                   textColor: ColorWrapper.onLayerPrimary),
//           //             ),
//           //             TextSpan(
//           //               text: (ticketData?.ticketShortDetails[index]
//           //                               .travelTime !=
//           //                           null &&
//           //                       ticketData
//           //                               ?.ticketShortDetails[index].travelEta !=
//           //                           null)
//           //                   ? '${ticketData?.ticketShortDetails[index].travelEta} Hrs'
//           //                   : '',
//           //               style: commonTextStyle(
//           //                   fontSize: 15,
//           //                   fontWeight: AppSize.fw600,
//           //                   textColor: ColorWrapper.primaryColor),
//           //             ),
//           //           ],
//           //         ),
//           //       ),
//           //       const Spacer(),
//           //       InkWell(
//           //         onTap: () {
//           //           //TODO():""
//           //         },
//           //         child: Container(
//           //           height: 24,
//           //           width: 24,
//           //           //padding: const EdgeInsets.symmetric(horizontal: 12),
//           //           decoration: BoxDecoration(
//           //             borderRadius: BorderRadius.circular(100),
//           //             color: const Color(0xffF9F9F9),
//           //           ),
//           //           child: const Center(
//           //             child: Icon(
//           //               Icons.keyboard_arrow_right_sharp,
//           //               color: Colors.red,
//           //               size: 18,
//           //             ),
//           //           ),
//           //         ),
//           //       ),
//           //     ],
//           //   ),
//           // ),
//         ],
//       );
//
//   Widget recentTaskListCardItemsSecondary(
//           {required Color? colorCardBg, required int index}) =>
//       Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Container(
//             //height: 88.px,
//             width: double.infinity,
//             // width: 404.px,
//             color: colorCardBg,
//             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 SizedBox(
//                   height: 20,
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       RichText(
//                         text: TextSpan(
//                           style: const TextStyle(
//                             fontSize: 12,
//                             color: Color(0xff737373),
//                           ),
//                           children: <TextSpan>[
//                             TextSpan(
//                                 text: 'Ticket No. ',
//                                 style: commonTextStyle(
//                                     fontSize: 15,
//                                     fontWeight: AppSize.fw400,
//                                     textColor: ColorWrapper.greyColor)),
//                             TextSpan(
//                                 text: ticketSortData[index].ticketNumber != null
//                                     ? '${ticketSortData[index].ticketNumber}'
//                                     : 'N/A',
//                                 style: commonTextStyle(
//                                     fontSize: 15,
//                                     fontWeight: AppSize.fw600,
//                                     textColor: ColorWrapper.onLayerPrimary)),
//                           ],
//                         ),
//                       ),
//                       ticketSortData[index].flagStatus == 1
//                           ? SvgPicture.asset("assets/images/red_flag/svg")
//                           : Container()
//
//                       // RichText(
//                       //   text: TextSpan(
//                       //     style: const TextStyle(
//                       //       fontSize: 12,
//                       //       color: Color(0xff737373),
//                       //     ),
//                       //     children: <TextSpan>[
//                       //       TextSpan(
//                       //         text: getDateTime(ticketSortData[index].etaDateTime
//                       //             .toString()),
//                       //       ),
//                       //     ],
//                       //   ),
//                       // ),
//                     ],
//                   ),
//                 ),
//                 const Expanded(
//                     child: SizedBox(
//                   height: 20,
//                 )),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text('Owner',
//                             style: commonTextStyle(
//                                 fontSize: 15,
//                                 fontWeight: AppSize.fw400,
//                                 textColor: ColorWrapper.greyColor)),
//                         Text(
//                           ticketSortData[index].owner != null
//                               ? '${ticketSortData[index].owner}'
//                               : 'N/A',
//                           style: commonTextStyle(
//                               fontSize: 15,
//                               fontWeight: AppSize.fw600,
//                               textColor: ColorWrapper.onLayerPrimary),
//                         ),
//                       ],
//                     ),
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           'Sub Call Type',
//                           style: commonTextStyle(
//                               fontSize: 15,
//                               fontWeight: AppSize.fw400,
//                               textColor: ColorWrapper.greyColor),
//                         ),
//                         Text(
//                           ticketSortData[index].subCall != null
//                               ? '${ticketSortData[index].subCall}'
//                               : 'N/A',
//                           style: commonTextStyle(
//                               fontSize: 15,
//                               fontWeight: AppSize.fw600,
//                               textColor: ColorWrapper.onLayerPrimary),
//                         ),
//                       ],
//                     ),
//                     Container(
//                       width: 50,
//                       height: 50,
//                       margin: const EdgeInsets.symmetric(horizontal: 8),
//                       padding: const EdgeInsets.symmetric(horizontal: 4),
//                       decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(2),
//                           color: const Color(0xffFFEBEE)),
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         crossAxisAlignment: CrossAxisAlignment.center,
//                         children: [
//                           const Icon(
//                             Icons.update,
//                             color: AppColor.darkRedColor,
//                             size: 16,
//                           ),
//                           Text(
//                             ticketSortData[index].downTime != null
//                                 ? '${ticketSortData[index].downTime}'
//                                 : 'N/A',
//                             textAlign: TextAlign.center,
//                             style: commonTextStyle(
//                                 fontSize: 12,
//                                 fontWeight: AppSize.fw400,
//                                 textColor: AppColor.darkRedColor),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: RichText(
//               text: TextSpan(
//                 style: const TextStyle(
//                   fontSize: 15,
//                   color: Color(0xff737373),
//                 ),
//                 children: <TextSpan>[
//                   TextSpan(
//                       text: 'Error ',
//                       style: commonTextStyle(
//                           fontSize: 15,
//                           fontWeight: AppSize.fw400,
//                           textColor: ColorWrapper.greyColor)),
//                   TextSpan(
//                     text: ticketSortData[index].error != null
//                         ? '${ticketSortData[index].error}'
//                         : 'N/A',
//                     style: commonTextStyle(
//                         fontSize: 15,
//                         fontWeight: AppSize.fw600,
//                         textColor: ColorWrapper.onLayerPrimary),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           Container(
//             width: 390,
//             padding: const EdgeInsets.symmetric(horizontal: 8.0),
//             child: Row(
//               children: [
//                 RichText(
//                   text: TextSpan(
//                     style: const TextStyle(
//                       fontSize: 15,
//                       color: Color(0xff737373),
//                     ),
//                     children: <TextSpan>[
//                       TextSpan(
//                           text: 'ETA for Travel ',
//                           style: commonTextStyle(
//                               fontSize: 15,
//                               fontWeight: AppSize.fw400,
//                               textColor: ColorWrapper.greyColor)),
//                       TextSpan(
//                         text: ticketSortData[index].travelTime != null
//                             ? 'Started @ '
//                             : '',
//                         style: commonTextStyle(
//                             fontSize: 15,
//                             fontWeight: AppSize.fw600,
//                             textColor: ColorWrapper.onLayerPrimary),
//                       ),
//                       TextSpan(
//                           text: ticketSortData[index].travelTime.toString() !=
//                                   null
//                               ? ticketSortData[index].travelTime.toString()
//                               : '',
//                           style: commonTextStyle(
//                               fontSize: 15,
//                               fontWeight: AppSize.fw600,
//                               textColor: ColorWrapper.primaryColor)),
//                       TextSpan(
//                         text: ticketSortData[index].travelTime != null
//                             ? ' Duration : '
//                             : '',
//                         style: commonTextStyle(
//                             fontSize: 15,
//                             fontWeight: AppSize.fw600,
//                             textColor: ColorWrapper.onLayerPrimary),
//                       ),
//                       TextSpan(
//                         text: (ticketSortData[index].travelTime != null &&
//                                 ticketSortData[index].travelEta != null)
//                             ? '${ticketSortData[index].travelEta} Hrs'
//                             : '',
//                         style: commonTextStyle(
//                             fontSize: 15,
//                             fontWeight: AppSize.fw600,
//                             textColor: ColorWrapper.primaryColor),
//                       ),
//                     ],
//                   ),
//                 ),
//                 const Spacer(),
//                 InkWell(
//                   onTap: () {
//                     //TODO():""
//                   },
//                   child: Container(
//                     height: 24,
//                     width: 24,
//                     //padding: const EdgeInsets.symmetric(horizontal: 12),
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(100),
//                       color: const Color(0xffF9F9F9),
//                     ),
//                     child: const Center(
//                       child: Icon(
//                         Icons.keyboard_arrow_right_sharp,
//                         color: Colors.red,
//                         size: 18,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       );
//
//   Widget statusGuide() => SizedBox(
//         width: 450,
//         height: 20,
//         child: ListView.builder(
//           scrollDirection: Axis.horizontal,
//           itemCount: statusGuideMap.length,
//           itemBuilder: (BuildContext ctx, int index) => Row(
//             children: [
//               Container(
//                 width: 10,
//                 height: 10,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   color: statusGuideMap.values.elementAt(index),
//                 ),
//               ),
//               const SizedBox(width: 5),
//               Text(statusGuideMap.keys.elementAt(index),
//                   style: const TextStyle(fontSize: 15)),
//               const SizedBox(width: 20),
//             ],
//           ),
//         ),
//       );
//
//   String getDateTime(String? data) {
//     if (data == null || data == '') {
//       return "";
//     }
//     DateTime dateTime = DateTime.parse(data ?? "");
//     String result = DateFormat('dd-MM-yyyy HH:mm').format(dateTime) ?? "";
//     return result ?? "";
//   }
//
//   TextStyle commonTextStyle(
//       {required double fontSize,
//       required FontWeight fontWeight,
//       required Color textColor}) {
//     return GoogleFonts.lato(
//       textStyle: TextStyle(
//         fontSize: fontSize,
//         fontWeight: fontWeight,
//         letterSpacing: -0.4,
//         color: textColor,
//       ),
//     );
//   }
// }
