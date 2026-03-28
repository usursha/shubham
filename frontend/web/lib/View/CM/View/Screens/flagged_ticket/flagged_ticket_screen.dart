import 'dart:convert';
import 'dart:developer';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:ops360/Common_Widgets/double_click_to_copy_widget.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/Common_Widgets/tooltip_widget.dart';
import 'package:ops360/Data/Local/shared_preference.dart';
import 'package:ops360/Utils/Constants/colors.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';
import 'package:ops360/Utils/sidebar_stack_container/sidebar_stack_container.dart';
import 'package:ops360/models/get_all_flagged_ticket.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../Common_Widgets/back_button.dart';
import '../../../../../Data/Remote/Network/retrofit/api_calls.dart';
import '../../../../../Utils/Constants/constants.dart';
import '../../../../../Utils/Constants/size.dart';
import '../../../../../Utils/utils.dart';
import '../../Sidebar/cm_sidebar_widget.dart';
import 'package:ops360/View/CM/Controllers/side_bar_controller.dart';
import 'package:flutter_riverpod/src/consumer.dart';

import '../CE_Details/Widgets/ticket_details_breakdown_screen.dart';

@RoutePage()
class AllFlaggedTicketScreen extends ConsumerStatefulWidget {
  static const String route = '/flagged_ticket';

  const AllFlaggedTicketScreen({super.key});

  @override
  _AllFlaggedTicketScreenState createState() => _AllFlaggedTicketScreenState();
}

class _AllFlaggedTicketScreenState extends ConsumerState<AllFlaggedTicketScreen> {
  ScrollController scrollController = ScrollController(initialScrollOffset: -1, keepScrollOffset: true);

  AllFlaggedTickeModel? _allFlaggedTickeModel;
  List<String> ceList = [];
  bool _isDataLoading = false;
  final ValueNotifier<bool> _isPageLoading = ValueNotifier(false);
  List<String> dropdownItems = [];
  String selectedValue = "All";
  Map<int, bool> selectedItems = {};
  TextEditingController search = TextEditingController();
  String cesFirstName = "";
  List<FlaggedData>? flaggedData = [];
  AllFlaggedTickeModel? filterFlaggedData;
  String name = "";
  bool isSortButtonActivated = false;
  List sortByTitleList = ["Newest", "Oldest"];
  List sortByKeyList = ['date', 'date'];
  int isSortedItemSelected = -1;
  ValueNotifier<bool> isGridView = ValueNotifier(false);

  int get getFilteredTicketCount =>
      filterFlaggedData?.data?.fold(
          0,
          (agitator, next) =>
              (agitator ?? 0) + next.flagStatusGroups.fold(0, (agt, val) => agt + val.ticketDetails.length)) ??
      0;

  initData() async {
    name = await SharedPrefUtils.getString(UserDetails.userName) ?? "";

    String lastName = await SharedPrefUtils.getString(UserDetails.userLastName) ?? "";
    setState(() {
      //cesFirstName = name.substring(0, 1).toUpperCase() + name.substring(1)+lastName.substring(0, 1).toUpperCase() + lastName.substring(1);
      cesFirstName = name;
      indexFlaggedTicket(cesFirstName, "CM");
    });
    print("CMNAME$cesFirstName");

    // getData();
    // await getCMSynopsisData();
  }

  indexFlaggedTicket(String userID, String userType) async {
    print("------------> api call started");
    _isPageLoading.value = true;
    Map<String, dynamic> requestBody = {"userId": "$userID", "userType": "$userType"};
    print("Requestbody$requestBody");
    final flaggedResponse = await BreakDownTicketData.flaggedTicket(requestBody: requestBody);
    if (flaggedResponse == null) {
      Fluttertoast.showToast(msg: 'Something went wrong');
      return;
    }
    print('flaggedResponse $flaggedResponse');

    if (flaggedResponse.data != null) {
      if (flaggedResponse.responseCode == 200) {
        try {
          //_allFlaggedTickeModel = allFlaggedTickeModelFromJson(flaggedResponse.data);

          flaggedData = flaggedResponse.data;
          print("FLaggedResponseData ${flaggedData}");
          // setState(() {
          //   flaggedData = _allFlaggedTickeModel.data;
          // });

          print("----------------------------------------------------->");
          setState(() {
            print("------------> api call assigning data");
            _allFlaggedTickeModel = flaggedResponse;
            filterFlaggedData = _allFlaggedTickeModel?.copy();
            print("------------> api call processing");

            // if(_allFlaggedTickeModel!.data.isEmpty || _allFlaggedTickeModel!.data == null){
            _isPageLoading.value = false;
            print("------------> api call ended");
            // }
          });
          //print("after calling ${filterFlaggedData?.toJson()}");
        } catch (e) {
          Fluttertoast.showToast(msg: 'Failed to process response data');
          print("Error processing response: $e");
        }
      } else {
        print("flagged else condition called");
        _isPageLoading.value = false;
        return;
      }
    } else {
      Fluttertoast.showToast(msg: flaggedResponse.message);

      _isPageLoading.value = false;

      return;
    }
  }

  TextStyle listValueStyle({Color? color}) {
    return GoogleFonts.lato(
      fontSize: 15.px,
      fontWeight: AppSize.fw600,
      letterSpacing: -0.4.px,
      color: color ?? ColorWrapper.onLayerPrimary,
      // color: Color(0XFF2D2D2D),
    );
  }

  void filterTickets(String query) {
    isSortedItemSelected = -1;
    isSortButtonActivated = false;

    if (query.isEmpty) {
      setState(() {
        filterFlaggedData = _allFlaggedTickeModel?.copy(); // If query is empty, show all tickets
      });
    } else {
      setState(() {
        List<FlaggedData> fd = [];

        AllFlaggedTickeModel tempm = _allFlaggedTickeModel!.copy();

        for (int i = 0; i < tempm!.data!.length; i++) {
          List<FlagStatusGroup> fsg = tempm!.data![i].flagStatusGroups;
          for (int j = 0; j < fsg.length; j++) {
            List<TicketDetail> td = fsg[j]
                .ticketDetails
                .where((e) =>
                    e.atmId!.toLowerCase().contains(query.toLowerCase()) ||
                    e.ticketNumber!.toLowerCase().contains(query.toLowerCase()))
                .toList();
            fsg[j].ticketDetails = td;
          }
          tempm!.data![i].flagStatusGroups = fsg;
        }

        // List<FlaggedData> fd = flaggedData.where((e){
        //   return e.flagStatusGroups.where((ee){
        //     return ee.ticketDetails.where((td){
        //       return td.atmId.toLowerCase().contains(query.toLowerCase()) || td.ticketNumber.toLowerCase().contains(query.toLowerCase());
        //     }).isNotEmpty;
        //   }).isNotEmpty;
        // }).toList();

        filterFlaggedData = tempm;

        // filterFlaggedData = flaggedData.where((ticket) {
        //   // Filter by ticket number or ATM ID (or any other property)
        //   return ticket.flagStatusGroups.map((e)=>e.ticketDetails.map((item)=>item.ticketNumber.toLowerCase().contains(query.toLowerCase()))).toList();
        //      // ticket.flagStatusGroups.map((e)=>e.ticketDetails.map((item)=>item.ticketNumber.toLowerCase().contains(query.toLowerCase()))).toList();
        // }).toList();
      });
    }
  }

  onChangedCEFlaggedTicket(String userID, String userType) async {
    _isDataLoading = true;
    isSortedItemSelected = -1;
    isSortButtonActivated = false;
    search.clear();
    Map<String, dynamic> requestBody = {"userId": "$userID", "userType": "$userType"};
    print("CLICKRequestbody$requestBody");
    final flaggedResponse = await BreakDownTicketData.flaggedTicket(requestBody: requestBody);
    if (flaggedResponse == null) {
      Fluttertoast.showToast(msg: 'Something went wrong');
      return;
    }
    print('flaggedResponse $flaggedResponse');
    if (flaggedResponse.responseCode == 200 /*&& flaggedResponse.data!.isNotEmpty*/) {
      try {
        flaggedData = flaggedResponse.data;
        print("FLaggedResponseData ${flaggedData}");

        print("before calling ${filterFlaggedData?.toJson()}");

        setState(() {
          _allFlaggedTickeModel = flaggedResponse;
          filterFlaggedData = _allFlaggedTickeModel?.copy();
          print("_allFlaggedTickeModel ${_allFlaggedTickeModel}");
          _isDataLoading = false;
        });
        print("after calling ${filterFlaggedData?.toJson()}");
      } catch (e) {
        Fluttertoast.showToast(msg: 'Failed to process response data');
        print("Error processing response: $e");
      }
    } else {
      Fluttertoast.showToast(msg: flaggedResponse.message);
      setState(() {
        _isDataLoading = false;
      });
      return;
    }
  }

  getCeList() async {
    log("ceListFlagged${ceList.length}");
    final prefs = await SharedPreferences.getInstance();
    ceList = prefs.getStringList('ceList') ?? [];
    print("ceList FLagged Data ${ceList.length}");
    //ceList = await SharedPrefUtils.getStringList('ceList') ?? [];
    setState(() {
      selectedItems = {
        for (int i = 0; i < ceList.length; i++) i: false,
      };
    });
  }

  @override
  void initState() {
    super.initState();
    initData();
    getCeList();
  }

  @override
  Widget build(BuildContext context) {
    //log("totalcount ${filterFlaggedData!.data[0].totalCounts}");
    return Scaffold(
        backgroundColor: const Color(0XFFF2F2F2),
        body: _isPageLoading.value
            ? const Center(
                child: SmallCircularLoader(),
              )
            : RawScrollbar(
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
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                CustomBackButton(
                                  onTap: () {
                                    context.router.navigate(const DashboardRoute());
                                  },
                                  buildContext: context,
                                ),
                                const SizedBox(
                                  width: 10,
                                ),
                                Text(
                                  "Flagged Ticket History",
                                  style: GoogleFonts.lato(
                                    textStyle: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: AppSize.fw600,
                                        color: Color(0XFF2D2D2D),
                                        letterSpacing: -0.4),
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Text(
                                  "Number of Tickets: ",
                                  style: GoogleFonts.lato(
                                      letterSpacing: -0.4.px,
                                      fontWeight: AppSize.fw400,
                                      fontSize: 13.px,
                                      color: AppColor.blackColor),
                                ),
                                Text(
                                  "$getFilteredTicketCount",
                                  // filterFlaggedData?.data?.firstOrNull?.totalCounts == null
                                  //   ?"0": filterFlaggedData?.data?.firstOrNull?.totalCounts.toString() ?? "0",
                                  style: GoogleFonts.lato(
                                      letterSpacing: -0.4.px,
                                      fontWeight: AppSize.fw400,
                                      fontSize: 13.px,
                                      color: AppColor.redColor),
                                )
                              ],
                            )
                          ],
                        ),
                        Text(
                          "Find below list of flagged tickets",
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                                fontSize: 15,
                                fontWeight: AppSize.fw400,
                                color: ColorWrapper.greyColor,
                                letterSpacing: -0.4),
                          ),
                        ),
                        SizedBox(
                          height: 24.px,
                        ),
                        filter(),
                        SizedBox(
                          height: 2.px,
                        ),
                        Visibility(
                            visible: isSortButtonActivated,
                            child: Padding(
                              padding: EdgeInsets.only(left: 266.5.px),
                              child: sortByFilters(),
                            )),
                        SizedBox(
                          height: 8.px,
                        ),
                        _isDataLoading
                            ?
                            // Center(child: Text("No Flagged Ticked"),):
                            SizedBox(
                                height: MediaQuery.of(context).size.height * 0.8,
                                child: const Center(
                                  child: SmallCircularLoader(
                                      // color: AppColor.redColor,
                                      ),
                                ),
                              )
                            : filterFlaggedData == null ||
                                    filterFlaggedData!.data!.isEmpty ||
                                    getFilteredTicketCount == 0
                                // !.data!.isEmpty || filterFlaggedData!.data!.fold(0, (agitator, next) => agitator + next.flagStatusGroups.fold(0, (agt, val) => agt + val.ticketDetails.length)) == 0
                                ? Container(
                                    child: Text("No Flagged Ticked"),
                                  )
                                : Container(
                                    width: 1252.px,
                                    child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        mainAxisSize: MainAxisSize.min,
                                        children: filterFlaggedData!.data!.map((item) {
                                          // log("Total${item.totalCounts}");
                                          return item.flagStatusGroups.every((group) => group.ticketDetails.isEmpty)
                                              ? const SizedBox()
                                              : Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  mainAxisAlignment: MainAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      item.ceUserName ?? "",
                                                      style: GoogleFonts.lato(
                                                          fontSize: 15.px,
                                                          fontWeight: AppSize.fw600,
                                                          letterSpacing: -0.4.px,
                                                          color: Color(0XFF4D4D4D)),
                                                    ),
                                                    SizedBox(
                                                      height: 8.px,
                                                    ),
                                                    Column(
                                                      children: item.flagStatusGroups.map((flagstatus) {
                                                        return Column(
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          mainAxisAlignment: MainAxisAlignment.start,
                                                          children: [
                                                            if (flagstatus.ticketDetails.isNotEmpty) ...[
                                                              Text(
                                                                flagstatus.flagStatusInsertTime,
                                                                style: GoogleFonts.lato(
                                                                    fontSize: 15.px,
                                                                    fontWeight: AppSize.fw600,
                                                                    letterSpacing: -0.4.px,
                                                                    color: Color(0XFF4D4D4D)),
                                                              ),
                                                              SizedBox(
                                                                height: 8.px,
                                                              ),
                                                            ],
                                                            ValueListenableBuilder(
                                                                valueListenable: isGridView,
                                                                builder: (context, isGridViewValue, widget) {
                                                                  if (isGridViewValue) {
                                                                    return Align(
                                                                      alignment: Alignment.topLeft,
                                                                      child: Wrap(
                                                                        // runAlignment: WrapAlignment.start,
                                                                        children:
                                                                            flagstatus.ticketDetails.map((ticket) {
                                                                          return gridTile(
                                                                            ticketDetails: ticket,
                                                                            context: context,
                                                                          );
                                                                        }).toList(),
                                                                      ),
                                                                    );
                                                                    // return GridView.builder(
                                                                    //   shrinkWrap: true,
                                                                    //   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3),
                                                                    //   itemCount: flagstatus.ticketDetails.length,
                                                                    //   itemBuilder: (context, index) {
                                                                    //     return gridTile(
                                                                    //         ticketDetails: flagstatus.ticketDetails[index],
                                                                    //         context: context,
                                                                    //     );
                                                                    //   },
                                                                    // );
                                                                  }

                                                                  return ListView.builder(
                                                                    shrinkWrap: true,
                                                                    itemCount: flagstatus.ticketDetails.length,
                                                                    itemBuilder: (context, index) {
                                                                      var ticketDetails =
                                                                          flagstatus.ticketDetails[index];
                                                                      return Container(
                                                                        height: 76.px,
                                                                        margin: EdgeInsets.only(bottom: 3),
                                                                        color: Color(
                                                                            int.parse("${ticketDetails.borderColor}")),
                                                                        child: Container(
                                                                          margin: EdgeInsets.only(left: 5.px),
                                                                          color: Color(
                                                                              int.parse("${ticketDetails.fillColor}")),
                                                                          child: Row(
                                                                            children: [
                                                                              Padding(
                                                                                padding: const EdgeInsets.all(12.0),
                                                                                child: GestureDetector(
                                                                                  onTap: () async {
                                                                                    // if (ticketDetails.flagStatus == 0) {
                                                                                    //   final result = await updateFlagStatus(userName: valueData!, ticketNumber: ticket.ticketNumber, flagStatus: ticket.flagStatus == 1 ? 0 : 1);
                                                                                    //   if (result != null) {
                                                                                    //     ticket.flagStatus = result;
                                                                                    //   }
                                                                                    // }
                                                                                    // setState(() {});
                                                                                  },
                                                                                  child: SvgPicture.asset(
                                                                                      'assets/images/flag_red.svg'),
                                                                                ),
                                                                              ),
                                                                              Expanded(
                                                                                child: SingleChildScrollView(
                                                                                  scrollDirection: Axis.horizontal,
                                                                                  child: Row(
                                                                                    children: [
                                                                                      Padding(
                                                                                        padding:
                                                                                            const EdgeInsets.all(12.0),
                                                                                        child: Container(
                                                                                          width: 200.px,
                                                                                          child: Column(
                                                                                            crossAxisAlignment:
                                                                                                CrossAxisAlignment
                                                                                                    .start,
                                                                                            children: [
                                                                                              Text("Ticket No.",
                                                                                                  style: GoogleFonts.lato(
                                                                                                      fontSize: 15.px,
                                                                                                      fontWeight:
                                                                                                          AppSize.fw400,
                                                                                                      letterSpacing:
                                                                                                          -0.4.px,
                                                                                                      color: Color(
                                                                                                          0XFF4D4D4D))),
                                                                                              SizedBox(
                                                                                                height: 4.px,
                                                                                              ),
                                                                                              TooltipWidget(
                                                                                                child:
                                                                                                    DoubleClickToCopyWidget(
                                                                                                  clipboardData:
                                                                                                      ticketDetails
                                                                                                          .ticketNumber
                                                                                                          .toString(),
                                                                                                  child: Text(
                                                                                                      ticketDetails
                                                                                                              .ticketNumber
                                                                                                              .toString()
                                                                                                              .isEmpty
                                                                                                          ? "N/A"
                                                                                                          : ticketDetails
                                                                                                              .ticketNumber
                                                                                                              .toString(),
                                                                                                      // maxLines: 1,
                                                                                                      // overflow: TextOverflow.ellipsis,
                                                                                                      style: GoogleFonts.lato(
                                                                                                          fontSize:
                                                                                                              15.px,
                                                                                                          fontWeight:
                                                                                                              AppSize
                                                                                                                  .fw600,
                                                                                                          letterSpacing:
                                                                                                              -0.4.px,
                                                                                                          color: Color(
                                                                                                              0XFF2D2D2D))),
                                                                                                ),
                                                                                              )
                                                                                            ],
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                      Padding(
                                                                                        padding:
                                                                                            const EdgeInsets.all(12.0),
                                                                                        child: Container(
                                                                                          width: 120.px,
                                                                                          child: Column(
                                                                                            crossAxisAlignment:
                                                                                                CrossAxisAlignment
                                                                                                    .start,
                                                                                            children: [
                                                                                              Text("ATM ID",
                                                                                                  style: GoogleFonts.lato(
                                                                                                      fontSize: 15.px,
                                                                                                      fontWeight:
                                                                                                          AppSize.fw400,
                                                                                                      letterSpacing:
                                                                                                          -0.4.px,
                                                                                                      color: Color(
                                                                                                          0XFF4D4D4D))),
                                                                                              SizedBox(
                                                                                                height: 4.px,
                                                                                              ),
                                                                                              TooltipWidget(
                                                                                                child: DoubleClickToCopyWidget(
                                                                                                    clipboardData:
                                                                                                        ticketDetails
                                                                                                                .atmId
                                                                                                                .isEmpty
                                                                                                            ? "N/A"
                                                                                                            : ticketDetails
                                                                                                                .atmId,
                                                                                                    child: Text(
                                                                                                        ticketDetails
                                                                                                            .atmId
                                                                                                            .toString(),
                                                                                                        style: GoogleFonts.lato(
                                                                                                            fontSize:
                                                                                                                15.px,
                                                                                                            fontWeight:
                                                                                                                AppSize
                                                                                                                    .fw600,
                                                                                                            letterSpacing:
                                                                                                                -0.4.px,
                                                                                                            color: Color(
                                                                                                                0XFF2D2D2D)))),
                                                                                              )
                                                                                            ],
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                      Padding(
                                                                                        padding:
                                                                                            const EdgeInsets.all(12.0),
                                                                                        child: Container(
                                                                                          width: 150.px,
                                                                                          child: Column(
                                                                                            crossAxisAlignment:
                                                                                                CrossAxisAlignment
                                                                                                    .start,
                                                                                            children: [
                                                                                              Text("CE Name",
                                                                                                  style: GoogleFonts.lato(
                                                                                                      fontSize: 15.px,
                                                                                                      fontWeight:
                                                                                                          AppSize.fw400,
                                                                                                      letterSpacing:
                                                                                                          -0.4.px,
                                                                                                      color: Color(
                                                                                                          0XFF4D4D4D))),
                                                                                              SizedBox(
                                                                                                height: 4.px,
                                                                                              ),
                                                                                              Text(
                                                                                                  ticketDetails
                                                                                                          .ceUserName
                                                                                                          .isEmpty
                                                                                                      ? 'N/A'
                                                                                                      : ticketDetails
                                                                                                          .ceUserName,
                                                                                                  style: GoogleFonts.lato(
                                                                                                      fontSize: 15.px,
                                                                                                      fontWeight:
                                                                                                          AppSize.fw600,
                                                                                                      letterSpacing:
                                                                                                          -0.4.px,
                                                                                                      color: Color(
                                                                                                          0XFF2D2D2D)))
                                                                                            ],
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                      Padding(
                                                                                        padding:
                                                                                            const EdgeInsets.all(12.0),
                                                                                        child: Container(
                                                                                          width: 120.px,
                                                                                          child: Column(
                                                                                            crossAxisAlignment:
                                                                                                CrossAxisAlignment
                                                                                                    .start,
                                                                                            children: [
                                                                                              Text("Owner",
                                                                                                  style: GoogleFonts.lato(
                                                                                                      fontSize: 15.px,
                                                                                                      fontWeight:
                                                                                                          AppSize.fw400,
                                                                                                      letterSpacing:
                                                                                                          -0.4.px,
                                                                                                      color: Color(
                                                                                                          0XFF4D4D4D))),
                                                                                              SizedBox(
                                                                                                height: 4.px,
                                                                                              ),
                                                                                              Text(
                                                                                                  ticketDetails
                                                                                                          .owner.isEmpty
                                                                                                      ? "N/A"
                                                                                                      : ticketDetails
                                                                                                          .owner
                                                                                                          .toString(),
                                                                                                  style: GoogleFonts.lato(
                                                                                                      fontSize: 15.px,
                                                                                                      fontWeight:
                                                                                                          AppSize.fw600,
                                                                                                      letterSpacing:
                                                                                                          -0.4.px,
                                                                                                      color: Color(
                                                                                                          0XFF2D2D2D)))
                                                                                            ],
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                      Padding(
                                                                                        padding:
                                                                                            const EdgeInsets.all(12.0),
                                                                                        child: Container(
                                                                                          width: 150.px,
                                                                                          child: Column(
                                                                                            crossAxisAlignment:
                                                                                                CrossAxisAlignment
                                                                                                    .start,
                                                                                            children: [
                                                                                              Text("Sub Call Type",
                                                                                                  style: GoogleFonts.lato(
                                                                                                      fontSize: 15.px,
                                                                                                      fontWeight:
                                                                                                          AppSize.fw400,
                                                                                                      letterSpacing:
                                                                                                          -0.4.px,
                                                                                                      color: Color(
                                                                                                          0XFF4D4D4D))),
                                                                                              SizedBox(
                                                                                                height: 4.px,
                                                                                              ),
                                                                                              Text(
                                                                                                  ticketDetails
                                                                                                          .subcallType
                                                                                                          .isEmpty
                                                                                                      ? "N/A"
                                                                                                      : ticketDetails
                                                                                                          .subcallType
                                                                                                          .toString(),
                                                                                                  overflow: TextOverflow
                                                                                                      .ellipsis,
                                                                                                  style: GoogleFonts.lato(
                                                                                                      fontSize: 15.px,
                                                                                                      fontWeight:
                                                                                                          AppSize.fw600,
                                                                                                      letterSpacing:
                                                                                                          -0.4.px,
                                                                                                      color: Color(
                                                                                                          0XFF2D2D2D)))
                                                                                            ],
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                      Padding(
                                                                                        padding:
                                                                                            const EdgeInsets.all(12.0),
                                                                                        child: Container(
                                                                                          width: 150.px,
                                                                                          child: Column(
                                                                                            crossAxisAlignment:
                                                                                                CrossAxisAlignment
                                                                                                    .start,
                                                                                            children: [
                                                                                              Text("Error",
                                                                                                  style: GoogleFonts.lato(
                                                                                                      fontSize: 15.px,
                                                                                                      fontWeight:
                                                                                                          AppSize.fw400,
                                                                                                      letterSpacing:
                                                                                                          -0.4.px,
                                                                                                      color: Color(
                                                                                                          0XFF4D4D4D))),
                                                                                              SizedBox(
                                                                                                height: 4.px,
                                                                                              ),
                                                                                              Text(
                                                                                                  ticketDetails
                                                                                                          .eventcode
                                                                                                          .isEmpty
                                                                                                      ? "N/A"
                                                                                                      : ticketDetails
                                                                                                          .eventcode
                                                                                                          .toString(),
                                                                                                  overflow: TextOverflow
                                                                                                      .ellipsis,
                                                                                                  style: GoogleFonts.lato(
                                                                                                      fontSize: 15.px,
                                                                                                      fontWeight:
                                                                                                          AppSize.fw600,
                                                                                                      letterSpacing:
                                                                                                          -0.4.px,
                                                                                                      color: Color(
                                                                                                          0XFF2D2D2D)))
                                                                                            ],
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                      Padding(
                                                                                        padding:
                                                                                            const EdgeInsets.all(12.0),
                                                                                        child: Container(
                                                                                          width: 150.px,
                                                                                          child: Column(
                                                                                            crossAxisAlignment:
                                                                                                CrossAxisAlignment
                                                                                                    .start,
                                                                                            children: [
                                                                                              Text(
                                                                                                  "Latest Resolution ETA",
                                                                                                  style: GoogleFonts.lato(
                                                                                                      fontSize: 15.px,
                                                                                                      fontWeight:
                                                                                                          AppSize.fw400,
                                                                                                      letterSpacing:
                                                                                                          -0.4.px,
                                                                                                      color: Color(
                                                                                                          0XFF4D4D4D))),
                                                                                              SizedBox(
                                                                                                height: 4.px,
                                                                                              ),
                                                                                              Text(
                                                                                                  ticketDetails
                                                                                                          .etaDateTime
                                                                                                          .isEmpty
                                                                                                      ? "N/A"
                                                                                                      : ticketDetails
                                                                                                          .etaDateTime
                                                                                                          .toString(),
                                                                                                  overflow: TextOverflow
                                                                                                      .ellipsis,
                                                                                                  style: GoogleFonts.lato(
                                                                                                      fontSize: 15.px,
                                                                                                      fontWeight:
                                                                                                          AppSize.fw600,
                                                                                                      letterSpacing:
                                                                                                          -0.4.px,
                                                                                                      color: Color(
                                                                                                          0XFF2D2D2D))),
                                                                                            ],
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                      Padding(
                                                                                        padding:
                                                                                            const EdgeInsets.all(12.0),
                                                                                        child: Container(
                                                                                          width: 100.px,
                                                                                          child: Column(
                                                                                            crossAxisAlignment:
                                                                                                CrossAxisAlignment
                                                                                                    .start,
                                                                                            children: [
                                                                                              Text("Vendor",
                                                                                                  style: GoogleFonts.lato(
                                                                                                      fontSize: 15.px,
                                                                                                      fontWeight:
                                                                                                          AppSize.fw400,
                                                                                                      letterSpacing:
                                                                                                          -0.4.px,
                                                                                                      color: Color(
                                                                                                          0XFF4D4D4D))),
                                                                                              SizedBox(
                                                                                                height: 4.px,
                                                                                              ),
                                                                                              Text(
                                                                                                  ticketDetails.vendor
                                                                                                          .isEmpty
                                                                                                      ? "N/A"
                                                                                                      : ticketDetails
                                                                                                          .vendor
                                                                                                          .toString(),
                                                                                                  style: GoogleFonts.lato(
                                                                                                      fontSize: 15.px,
                                                                                                      fontWeight:
                                                                                                          AppSize.fw600,
                                                                                                      letterSpacing:
                                                                                                          -0.4.px,
                                                                                                      color: Color(
                                                                                                          0XFF2D2D2D)))
                                                                                            ],
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                      Padding(
                                                                                        padding:
                                                                                            const EdgeInsets.all(12.0),
                                                                                        child: SizedBox(
                                                                                          width: 300,
                                                                                          child: Column(
                                                                                            crossAxisAlignment:
                                                                                                CrossAxisAlignment
                                                                                                    .start,
                                                                                            children: [
                                                                                              Text("ETA for Travel",
                                                                                                  style: GoogleFonts.lato(
                                                                                                      fontSize: 15.px,
                                                                                                      fontWeight:
                                                                                                          AppSize.fw400,
                                                                                                      letterSpacing:
                                                                                                          -0.4.px,
                                                                                                      color: Color(
                                                                                                          0XFF4D4D4D))),
                                                                                              SizedBox(
                                                                                                height: 4.px,
                                                                                              ),
                                                                                              Utils.naWidget()
                                                                                              //Utils.etaForTravel(travelEta: ticketDetails.travelHours == null ? ""  : ticketDetails.travelHours.toString(), travelTime: ticketDetails.createdTime ?? "")

                                                                                              // Text.rich(
                                                                                              //   TextSpan(
                                                                                              //     children: [
                                                                                              //       if(ticketDetails.createdTime.isEmpty && ticketDetails.travelHours.isEmpty)
                                                                                              //         TextSpan(
                                                                                              //           text: "N/A",
                                                                                              //           style: listValueStyle(),
                                                                                              //         )
                                                                                              //         else
                                                                                              //         ...[
                                                                                              //           TextSpan(
                                                                                              //             text: "Started @ ",
                                                                                              //             style: listValueStyle(),
                                                                                              //           ),
                                                                                              //           TextSpan(
                                                                                              //             text: ticketDetails.createdTime.isEmpty ? "N/A" : ticketDetails.createdTime,
                                                                                              //             style: listValueStyle(color: ColorWrapper.primaryColor),
                                                                                              //           ),
                                                                                              //           TextSpan(
                                                                                              //             text: " Duration: ",
                                                                                              //             style: listValueStyle(),
                                                                                              //           ),
                                                                                              //           TextSpan(
                                                                                              //             text: ticketDetails.travelHours.isEmpty ? "N/A" : "${ticketDetails.travelHours} hrs",
                                                                                              //             style: listValueStyle(color: ColorWrapper.primaryColor),
                                                                                              //           ),
                                                                                              //         ],
                                                                                              //     ]
                                                                                              // ),
                                                                                              //   overflow: TextOverflow.ellipsis,
                                                                                              //   maxLines: 1,
                                                                                              // ),
                                                                                            ],
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                    ],
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                              TooltipWidget(
                                                                                message:
                                                                                    '${ticketDetails.downTime.isEmpty ? 0 : ticketDetails.downTime} HRS',
                                                                                child: Padding(
                                                                                  padding: const EdgeInsets.all(12.0),
                                                                                  child: Container(
                                                                                    width: 50.px,
                                                                                    child: Column(
                                                                                      crossAxisAlignment:
                                                                                          CrossAxisAlignment.start,
                                                                                      children: [
                                                                                        Container(
                                                                                          decoration:
                                                                                              const BoxDecoration(
                                                                                            color: Color(0XFFFFEBEE),
                                                                                            borderRadius:
                                                                                                BorderRadius.all(
                                                                                              Radius.circular(10),
                                                                                            ),
                                                                                          ),
                                                                                          child: Padding(
                                                                                            padding:
                                                                                                const EdgeInsets.all(4),
                                                                                            child: Column(
                                                                                              children: [
                                                                                                SvgPicture.asset(
                                                                                                    'assets/images/eta_clock.svg'),
                                                                                                Text(
                                                                                                  '${ticketDetails.downTime.isEmpty ? 0 : ticketDetails.downTime} HRS',
                                                                                                  overflow: TextOverflow
                                                                                                      .ellipsis,
                                                                                                  style:
                                                                                                      GoogleFonts.lato(
                                                                                                    textStyle:
                                                                                                        const TextStyle(
                                                                                                      fontSize: 12,
                                                                                                      letterSpacing:
                                                                                                          -0.4,
                                                                                                      fontWeight:
                                                                                                          AppSize.fw400,
                                                                                                      color: Color(
                                                                                                          0XFF2D2D2D),
                                                                                                    ),
                                                                                                  ),
                                                                                                ),
                                                                                              ],
                                                                                            ),
                                                                                          ),
                                                                                        ),
                                                                                      ],
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                              Padding(
                                                                                padding: const EdgeInsets.all(12.0),
                                                                                child: Container(
                                                                                  width: 50.px,
                                                                                  child: Column(
                                                                                    crossAxisAlignment:
                                                                                        CrossAxisAlignment.start,
                                                                                    children: [
                                                                                      InkWell(
                                                                                        onTap: () async {
                                                                                          // final result = await Navigator.of(context).push(
                                                                                          //     MaterialPageRoute(
                                                                                          //         builder: (context) =>
                                                                                          //             TicketDetailsBreakdownScreen(
                                                                                          //                 true,
                                                                                          //                 '${ticketDetails.ticketNumber}',
                                                                                          //                 '${ticketDetails.atmId}',
                                                                                          //                 '$valueData')));
                                                                                          // if (result != null || result != "") {
                                                                                          //   setState(() {
                                                                                          //     valueData = result;
                                                                                          //     fetchTickets(result, ticketCategory);
                                                                                          //   });
                                                                                          // }
                                                                                        },
                                                                                        child: Container(
                                                                                            decoration:
                                                                                                const BoxDecoration(
                                                                                              color: Colors.transparent,
                                                                                              borderRadius:
                                                                                                  BorderRadius.all(
                                                                                                Radius.circular(40),
                                                                                              ),
                                                                                            ),
                                                                                            child: Padding(
                                                                                                padding:
                                                                                                    EdgeInsets.all(4),
                                                                                                child: SvgPicture.asset(
                                                                                                    'assets/images/arrow.svg'))),
                                                                                      )
                                                                                    ],
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ],
                                                                          ),
                                                                        ),
                                                                      );
                                                                    },
                                                                  );
                                                                }),
                                                          ],
                                                        );
                                                      }).toList(),
                                                    )
                                                  ],
                                                );
                                        }).toList()),
                                  )
                      ],
                    ),
                  ),
                ),
              ));
  }

  updateFilter() {
    final selected = selectedItems.entries.where((entry) => entry.value).map((entry) => ceList[entry.key]).toList();
    selectedValue = selectedValue == "All" || selected.isEmpty || selected.length == ceList.length
        ? "All"
        : selected.join(",").replaceAll(" ", "");

    String userId = selectedValue == "All" ? name : selected.join(",").replaceAll(" ", "");
    String userType = selectedValue == "All" ? "CM" : "CE";

    onChangedCEFlaggedTicket(userId, userType);
  }

  Widget filter() {
    return Container(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            height: 40.px,
            width: 490.px,
            child: Row(
              children: [
                Container(
                  width: 257.px,
                  height: 37.px,
                  padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Color(0XFFD9D9D9)),

                    borderRadius: BorderRadius.circular(8.px), // Rounded corners
                  ),
                  child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                    icon: const Icon(Icons.arrow_drop_down, color: Colors.red),
                    value: null,
                    hint: Text(
                      "Select CE",
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.lato(),
                    ),
                    items: [
                      DropdownMenuItem(
                          value: 'All',
                          child: Row(children: [
                            SvgPicture.asset(
                              'assets/images/user.svg',
                              height: 16.px,
                              width: 16.px,
                            ),
                            SizedBox(
                              width: 8.px,
                            ),
                            Text(
                              "All",
                              style: GoogleFonts.lato(),
                            ),
                          ])),
                      ...ceList.map((item) {
                        final index = ceList.indexOf(item);
                        return DropdownMenuItem<String>(
                          value: item,
                          child: Row(
                            children: [
                              Checkbox(
                                // value: selectedItems.values.every((isSelected) => isSelected),
                                value: selectedItems[index] ?? false,
                                fillColor: WidgetStateProperty.all(
                                    selectedItems[index] ?? false ? ColorWrapper.primaryColor : Colors.transparent),
                                checkColor: ColorWrapper.whiteColor,
                                side: BorderSide(color: Colors.black, width: 2),
                                onChanged: true
                                    ? null
                                    : (value) {
                                        // for (var key in selectedItems.keys) {
                                        //   selectedItems[key] = value!;
                                        // }
                                        // selectedValue = value! ? "All" : "";

                                        setState(() {
                                          selectedItems[index] = value!;

                                          if (selectedItems.values.every((isSelected) => isSelected)) {
                                            selectedValue = "All";
                                          } else {
                                            final selected = selectedItems.entries
                                                .where((entry) => entry.value)
                                                .map((entry) => ceList[entry.key])
                                                .toList();
                                            selectedValue =
                                                selected.isNotEmpty ? selected.join(",").replaceAll(" ", "") : "All";
                                          }

                                          // updateFilter();
                                          // print("selectedValue1 ${selectedValue}");
                                          // String userId = selectedValue == "All" ? name : selectedValue;
                                          // String userType = selectedValue == "All" ? "CM" : "CE";
                                          //
                                          // onChangedCEFlaggedTicket(userId,userType);
                                        });
                                      },
                              ),
                              Text(
                                item,
                                style: GoogleFonts.lato(
                                    letterSpacing: -0.4.px,
                                    fontSize: 17.px,
                                    fontWeight: AppSize.fw400,
                                    color: AppColor.blackColor),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ],
                    onChanged: _isDataLoading
                        ? null
                        : (String? newValue) {
                            setState(() {
                              selectedValue = newValue!;
                              var isAllChecked = selectedItems.values.every((isSelected) => isSelected);
                              var isAllUnChecked = selectedItems.values.every((isSelected) => !isSelected);

                              if (newValue == "All") {
                                // Select all items when "All" is chosen
                                for (var key in selectedItems.keys) {
                                  selectedItems[key] = !isAllChecked;
                                }
                                if (isAllChecked || isAllUnChecked) return;
                              } else {
                                // Handle individual selection logic if needed
                                final index = ceList.indexOf(newValue);
                                if (index != -1) {
                                  selectedItems[index] = !selectedItems[index]!;
                                }
                              }

                              updateFilter();

                              // final selected = selectedItems.entries
                              //     .where((entry) => entry.value)
                              //     .map((entry) => ceList[entry.key])
                              //     .toList();
                              // selectedValue = selectedValue == "All"
                              //     ? "All"
                              //     : selected.join(",").replaceAll(" ", "");
                              //
                              // String userId = selectedValue == "All" ? name : selected.join(",").replaceAll(" ", "");
                              // String userType = selectedValue == "All" ? "CM" : "CE";
                              //
                              // onChangedCEFlaggedTicket(userId,userType);
                            });
                          },
                  )),
                ),
                SizedBox(width: 8.px),
                InkWell(
                  onTap: _isDataLoading
                      ? null
                      : () {
                          setState(() {
                            isSortButtonActivated = !isSortButtonActivated;
                            if (!isSortButtonActivated) {
                              isSortedItemSelected = -1;
                            }
                          });
                        },
                  child: Container(
                      width: 110.px,
                      height: 37.px,
                      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: Color(0XFFD9D9D9)),

                        borderRadius: BorderRadius.circular(8.px), // Rounded corners
                      ),
                      child: Row(children: [
                        SvgPicture.asset(
                          'assets/images/sort_arrow.svg',
                          height: 16.px,
                          width: 16.px,
                        ),
                        SizedBox(
                          width: 8.px,
                        ),
                        Text(
                          "Sort by",
                          style: GoogleFonts.lato(
                              letterSpacing: -0.4.px,
                              fontSize: 16.px,
                              fontWeight: AppSize.fw600,
                              color: AppColor.blackColor),
                        ),
                      ])),
                ),
                SizedBox(width: 8.px),
                Container(
                    width: 98.px,
                    height: 37.px,
                    padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Color(0XFFD9D9D9)),

                      borderRadius: BorderRadius.circular(8.px), // Rounded corners
                    ),
                    child: Row(children: [
                      SvgPicture.asset(
                        'assets/images/filter.svg',
                        height: 16.px,
                        width: 16.px,
                      ),
                      SizedBox(
                        width: 8.px,
                      ),
                      Text(
                        "Filter",
                        style: GoogleFonts.lato(
                            letterSpacing: -0.4.px,
                            fontSize: 16.px,
                            fontWeight: AppSize.fw600,
                            color: AppColor.blackColor),
                      ),
                    ]))
              ],
            ),
          ),
          Row(
            children: [
              Container(
                width: 300.px,
                height: 37.px,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    color: Color(0XFFD9D9D9),
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: TextFormField(
                  controller: search,
                  enabled: !_isDataLoading,
                  onChanged: (value) {
                    filterTickets(value);
                  },
                  decoration: InputDecoration(
                      hintText: "ATM ID, Ticket No.",
                      hintStyle: GoogleFonts.lato(
                        fontSize: 16.px,
                        fontWeight: AppSize.fw400,
                        letterSpacing: -0.4.px,
                        color: AppColor.greyLightColor,
                      ),
                      contentPadding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                      prefixIcon: Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 10,
                          ),
                          child: SvgPicture.asset(
                            'assets/images/search.svg',
                          )),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(
                          width: 0,
                          style: BorderStyle.none,
                          color: Color(0XFFD9D9D9),
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(
                          width: 0,
                          style: BorderStyle.none,
                          color: Color(0XFFD9D9D9),
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(
                          width: 0,
                          style: BorderStyle.none,
                          color: Color(0XFFD9D9D9),
                        ),
                      )),
                ),
              ),
              SizedBox(
                width: 8.px,
              ),
              ValueListenableBuilder(
                  valueListenable: isGridView,
                  builder: (context, isGridViewValue, widget) {
                    return Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              isGridView.value = false;
                            });
                          },
                          child: Container(
                            height: 32.px,
                            width: 48.px,
                            decoration: BoxDecoration(
                                color: !isGridViewValue ? AppColor.redColor : AppColor.whiteColor,
                                borderRadius: BorderRadius.horizontal(left: Radius.circular(4))),
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 12.px, vertical: 4.px),
                              child: SvgPicture.asset(
                                "assets/images/list_view.svg",
                                color: !isGridViewValue ? Colors.white : Colors.grey,
                              ),
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              isGridView.value = true;
                            });
                          },
                          child: Container(
                            height: 32.px,
                            width: 48.px,
                            decoration: BoxDecoration(
                                color: isGridViewValue ? AppColor.redColor : AppColor.whiteColor,
                                borderRadius: BorderRadius.horizontal(right: Radius.circular(4))),
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 12.px, vertical: 4.px),
                              child: SvgPicture.asset(
                                "assets/images/grid_view.svg",
                                color: isGridViewValue ? Colors.white : Colors.grey,
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  }),
            ],
          )
        ],
      ),
    );
  }

  Widget sortByFilters() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      //height: 70,
      width: 240.px,
      decoration: BoxDecoration(
          color: AppColor.whiteColor,
          border: Border.all(color: AppColor.blackColor, width: 0.2),
          borderRadius: BorderRadius.circular(8.0)),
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
    );

    //   Stack(
    //   children: [
    //
    //     Positioned(
    //       top: 0,
    //       left: 0,
    //       child: Align(
    //         alignment: Alignment.topLeft,
    //         child: Container(height: 6, width: 100, color: Colors.white),
    //       ),
    //     ),
    //   ],
    // );
  }

  Widget gridTile({required TicketDetail ticketDetails, required BuildContext context}) {
    return Container(
      width: 412,
      margin: const EdgeInsets.only(bottom: 10, right: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.0),
        border: Border(
          top: BorderSide(color: Color(int.parse(ticketDetails.borderColor)), width: 4), // Top border color
        ),
        color: Color(int.parse(ticketDetails.fillColor)).withOpacity(0.9),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // Row(
                //   crossAxisAlignment: CrossAxisAlignment.start,
                //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //   children: [
                //     SizedBox(
                //       width: 250,
                //       child: Row(
                //         crossAxisAlignment: CrossAxisAlignment.start,
                //         children: [
                //           Text(
                //             "Ticket No: ",
                //             style: GoogleFonts.lato(fontSize: 15.px, fontWeight: AppSize.fw400, color: AppColor.greyLightColor, letterSpacing: -0.4.px),
                //           ),
                //           TooltipWidget(
                //             child: DoubleClickToCopyWidget(
                //               clipboardData: ticketDetails.ticketNumber.toString(),
                //               child: Text(ticketDetails.ticketNumber.toString().isEmpty?"N/A":
                //               ticketDetails.ticketNumber.toString(),
                //                   // maxLines: 1,
                //                   // overflow: TextOverflow.ellipsis,
                //                   style: GoogleFonts.lato(fontSize: 15.px, fontWeight: AppSize.fw600, letterSpacing: -0.4.px, color: Color(0XFF2D2D2D))),
                //             ),
                //           )
                //
                //         ],
                //       ),
                //     ),
                //     SvgPicture.asset('assets/images/flag_red.svg'),
                //   ],
                // ),
                // const SizedBox(height: 8,),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 250,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Ticket No: ",
                                style: GoogleFonts.lato(
                                    fontSize: 15.px,
                                    fontWeight: AppSize.fw400,
                                    color: AppColor.greyLightColor,
                                    letterSpacing: -0.4.px),
                              ),
                              TooltipWidget(
                                child: DoubleClickToCopyWidget(
                                  clipboardData: ticketDetails.ticketNumber.toString(),
                                  child: Text(
                                      ticketDetails.ticketNumber.toString().isEmpty
                                          ? "N/A"
                                          : ticketDetails.ticketNumber.toString(),
                                      // maxLines: 1,
                                      // overflow: TextOverflow.ellipsis,
                                      style: GoogleFonts.lato(
                                          fontSize: 15.px,
                                          fontWeight: AppSize.fw600,
                                          letterSpacing: -0.4.px,
                                          color: Color(0XFF2D2D2D))),
                                ),
                              )
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 8,
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _TicketFieldElement(
                              title: "CE Name",
                              value: ticketDetails.ceUserName,
                            ),
                            const SizedBox(
                              width: 8,
                            ),
                            _TicketFieldElement(
                              title: "ATM ID",
                              value: ticketDetails.atmId,
                              hasTooltip: true,
                              hasDoubleTapCopy: true,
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
                            _TicketFieldElement(
                              title: "Owner",
                              value: ticketDetails.owner,
                            ),
                            const SizedBox(
                              width: 8,
                            ),
                            _TicketFieldElement(
                              title: "Sub Call Type",
                              value: ticketDetails.subcallType,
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
                            _TicketFieldElement(
                              title: "Latest Resolution ETA",
                              value: ticketDetails.etaDateTime,
                            ),
                            const SizedBox(
                              width: 8,
                            ),
                            _TicketFieldElement(
                              title: "Vendor",
                              value: ticketDetails.vendor,
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 8,
                        ),
                      ],
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SvgPicture.asset('assets/images/flag_red.svg'),
                        SizedBox(
                          height: 16,
                        ),
                        TooltipWidget(
                          message: '${ticketDetails.downTime.isEmpty ? 0 : ticketDetails.downTime} HRS',
                          child: Container(
                            width: 50.px,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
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
                                        SvgPicture.asset('assets/images/eta_clock.svg'),
                                        Text(
                                          '${ticketDetails.downTime.isEmpty ? 0 : ticketDetails.downTime} HRS',
                                          overflow: TextOverflow.ellipsis,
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
                              ],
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
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(8.px), // Round bottom-left corner
                bottomRight: Radius.circular(8.px), // Round bottom-right corner
              ),
              color: AppColor.whiteColor,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      "Error ",
                      style: GoogleFonts.lato(
                          fontSize: 15.px,
                          fontWeight: AppSize.fw400,
                          color: AppColor.greyLightColor,
                          letterSpacing: -0.4.px),
                    ),
                    SizedBox(
                      height: 4.px,
                    ),
                    Text(ticketDetails.eventcode.isEmpty ? "N/A" : ticketDetails.eventcode.toString(),
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.lato(
                            fontSize: 15.px,
                            fontWeight: AppSize.fw600,
                            letterSpacing: -0.4.px,
                            color: Color(0XFF2D2D2D)))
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
                          style: GoogleFonts.lato(
                              fontSize: 15.px,
                              fontWeight: AppSize.fw400,
                              color: AppColor.greyLightColor,
                              letterSpacing: -0.4.px),
                        ),
                        SizedBox(
                          height: 4.px,
                        ),
                        Utils.naWidget()
                        //Utils.etaForTravel(travelEta: ticketDetails.travelHours == null ? ""  : ticketDetails.travelHours.toString(), travelTime: ticketDetails.createdTime ?? "")
                      ],
                    ),
                    InkWell(
                      onTap: () async {},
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

  Widget sortByTile(String title, String key, int index) {
    return InkWell(
      onTap: () => onFilterTap(key, index),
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
                  : Color(0XFF2D2D2D),
            ),
          ),
        ),
      ),
    );
  }

  void onFilterTap(String key, int index) {
    if (index == 0) {
      _isDataLoading = true;
      AllFlaggedTickeModel tempm = filterFlaggedData!;

      for (int i = 0; i < tempm!.data!.length; i++) {
        List<FlagStatusGroup> fsg = tempm!.data![i].flagStatusGroups;
        fsg.sort((a, b) {
          DateTime timeA = customFormatDate(a.flagStatusInsertTime);
          DateTime timeB = customFormatDate(b.flagStatusInsertTime);
          return timeB.compareTo(timeA);
        });
        tempm!.data![i].flagStatusGroups = fsg;
      }

      filterFlaggedData = tempm;
      _isDataLoading = false;
    } else if (index == 1) {
      _isDataLoading = true;
      AllFlaggedTickeModel tempm = filterFlaggedData!;

      for (int i = 0; i < tempm!.data!.length; i++) {
        List<FlagStatusGroup> fsg = tempm!.data![i].flagStatusGroups;
        fsg.sort((a, b) {
          DateTime timeA = customFormatDate(a.flagStatusInsertTime);
          DateTime timeB = customFormatDate(b.flagStatusInsertTime);
          return timeA.compareTo(timeB);
        });
        tempm!.data![i].flagStatusGroups = fsg;
      }

      filterFlaggedData = tempm;
      _isDataLoading = false;
    }
    isSortedItemSelected = index;

    setState(() {});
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
    DateFormat inputFormat = DateFormat("dd MMMM yyyy");
    try {
      DateTime dateTime = inputFormat.parse(result.trim());
      return dateTime;
    } catch (e) {
      print("DateFormat Error : $e");
      return DateTime.now();
    }
  }
}

class _TicketFieldElement extends StatelessWidget {
  final String title;
  final String value;
  final bool hasTooltip;
  final bool hasDoubleTapCopy;
  const _TicketFieldElement(
      {super.key, required this.title, required this.value, this.hasTooltip = false, this.hasDoubleTapCopy = false});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 160,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.lato(
                fontSize: 15.px, fontWeight: AppSize.fw400, color: AppColor.greyLightColor, letterSpacing: -0.4.px),
          ),
          SizedBox(
            height: 4.px,
          ),
          DoubleClickToCopyWidget(
            enabled: hasDoubleTapCopy,
            clipboardData: value.isEmpty ? 'N/A' : value,
            child: TooltipWidget(
                enabled: hasTooltip,
                child: Text(value.isEmpty ? 'N/A' : value,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.lato(
                        fontSize: 15.px, fontWeight: AppSize.fw600, letterSpacing: -0.4.px, color: Color(0XFF2D2D2D)))),
          ),
        ],
      ),
    );
  }
}
