import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ops360/Common_Widgets/bottom.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/Utils/sidebar_stack_container/sidebar_stack_container.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../Common_Widgets/back_button.dart';
import '../../../../../Data/Remote/Network/retrofit/api_calls.dart';
import '../../../../../Utils/Constants/colors.dart';
import '../../../../../Utils/Constants/size.dart';
import '../../../../../Utils/navigation_service.dart';
import '../../../../../models/get_all_atm_list_model.dart';
import '../../../Controllers/side_bar_controller.dart';
import '../../../riverpod_controllers.dart';
import '../../Sidebar/cm_sidebar_widget.dart';
import '../atm_details/atm_details_screen.dart';

class IndexOfATM extends ConsumerStatefulWidget {
  final String status;
  const IndexOfATM({required this.status, super.key});

  @override
  _IndexOfATMState createState() => _IndexOfATMState();
}

class _IndexOfATMState extends ConsumerState<IndexOfATM> {
  ScrollController scrollController = ScrollController(initialScrollOffset: -1, keepScrollOffset: true);
  ScrollController horizontalScrollController = ScrollController(initialScrollOffset: -1, keepScrollOffset: true);
  ScrollController verticalScrollController = ScrollController(initialScrollOffset: -1, keepScrollOffset: true);
  bool _loadData = false;
  TextEditingController search = TextEditingController();
  List<AllAtmListModel> allAtmModel = [];

  Future<void> getAllAtm() async {
    final atmCounts = await RaisedTicket.getAllAtmUpAndDownAPICall();
    print("AllATMLIST$atmCounts");

    _loadData = true;
    if (atmCounts == null) {
      Fluttertoast.showToast(msg: 'Something went wrong');
      return;
    }
    if (atmCounts != null || atmCounts.isNotEmpty) {
      List<dynamic> jsonData = jsonDecode(atmCounts);
      // allAtmModel = atmCounts;

      print("ALLatmrepsone$allAtmModel");
      setState(() {
        allAtmModel = jsonData.map((jsonItem) => AllAtmListModel.fromJson(jsonItem)).toList();
        _loadData = false;
      });
    }
  }

  void initState() {
    super.initState();
    getAllAtm();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0XFFF2F2F2),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: SidebarStackContainer(
              child: Container(
                margin: EdgeInsets.only(right: 60.px),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      margin: EdgeInsets.only(top: 24.px),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          CustomBackButton(
                            buildContext: context,
                            onTap: () {},
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "Index of ATMs",
                                      style: GoogleFonts.lato(
                                        textStyle: const TextStyle(
                                            fontSize: 20,
                                            fontWeight: AppSize.fw600,
                                            color: Color(0XFF2D2D2D),
                                            letterSpacing: -0.4),
                                      ),
                                    ),
                                    Container(
                                      child: Row(
                                        children: [
                                          Text(
                                            "Number of CEs: ",
                                            style: GoogleFonts.lato(
                                              textStyle: TextStyle(
                                                  fontSize: 13.px,
                                                  fontWeight: AppSize.fw400,
                                                  color: Color(0XFF2D2D2D),
                                                  letterSpacing: -0.4),
                                            ),
                                          ),
                                          Text(
                                            "${ref.watch(flagStatusController).CmSynopsisList.length}",
                                            style: GoogleFonts.lato(
                                              textStyle: TextStyle(
                                                  fontSize: 13.px,
                                                  fontWeight: AppSize.fw600,
                                                  color: Color(0XFFFF0026),
                                                  letterSpacing: -0.4),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                Text(
                                  "List of ATMs along with their details.",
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
                                filterSort(),
                                SizedBox(
                                  height: 16.px,
                                ),
                                _loadData
                                    ? Container(
                                        child: Row(
                                          children: [
                                            SmallCircularLoader(
                                                //   color: AppColor.redColor,
                                                ),
                                            SizedBox(
                                              width: 10.px,
                                            ),
                                            Text(
                                              "Please Wait ATM List Loading",
                                              style: GoogleFonts.lato(
                                                  letterSpacing: -0.4.px,
                                                  fontSize: 16.px,
                                                  fontWeight: AppSize.fw600,
                                                  color: AppColor.blackColor),
                                            )
                                          ],
                                        ),
                                      )
                                    : allAtmModel.isEmpty
                                        ? Center(
                                            child: Container(
                                              child: Text("No ATM List Found"),
                                            ),
                                          )
                                        : RawScrollbar(
                                            controller: verticalScrollController,
                                            thumbVisibility: true,
                                            thumbColor: Colors.grey[800],
                                            child: SizedBox(
                                              //height: 814.px,
                                              child: SingleChildScrollView(
                                                scrollDirection: Axis.vertical,
                                                controller: verticalScrollController,
                                                child: RawScrollbar(
                                                  controller: horizontalScrollController,
                                                  child: SingleChildScrollView(
                                                    scrollDirection: Axis.horizontal,
                                                    controller: horizontalScrollController,
                                                    child: DataTable(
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
                                                              label: SizedBox(
                                                            height: 56.px,
                                                            width: 124.px,

                                                            // padding: EdgeInsets.only(left: 16.px,top: 8.px,right: 8.px,bottom: 8.px),
                                                            child: Padding(
                                                              padding: EdgeInsets.only(
                                                                  left: 16.px, top: 8.px, right: 8.px, bottom: 8.px),
                                                              child: getHeaderText('ATM ID'),
                                                            ),
                                                            // child: Text("ATM ID",
                                                            //   style: GoogleFonts.lato(
                                                            //     textStyle: const TextStyle(
                                                            //       fontSize: 15,
                                                            //       fontWeight: AppSize.fw600,
                                                            //       letterSpacing: -0.4,
                                                            //       color: Color(0XFF2D2D2D),
                                                            //     ),
                                                            //   ),
                                                            // ),
                                                          )),
                                                          DataColumn(
                                                              label: SizedBox(
                                                            height: 56.px,
                                                            width: 120.px,
                                                            child: Padding(
                                                              padding: EdgeInsets.only(
                                                                  left: 16.px, top: 8.px, right: 8.px, bottom: 8.px),
                                                              child: getHeaderText('Bank Name'),
                                                            ),
                                                            // child: getHeaderText(
                                                            //     'Bank Name'),
                                                          )),
                                                          DataColumn(
                                                              label: SizedBox(
                                                            width: 60.px,
                                                            height: 56.px,
                                                            // child: Text("Grade",
                                                            //   style: GoogleFonts.lato(
                                                            //     textStyle: const TextStyle(
                                                            //       fontSize: 15,
                                                            //       fontWeight: AppSize.fw600,
                                                            //       letterSpacing: -0.4,
                                                            //       color: Color(0XFF2D2D2D),
                                                            //     ),
                                                            //   ),
                                                            // ),
                                                            child: Padding(
                                                              padding: EdgeInsets.only(
                                                                  left: 16.px, top: 8.px, bottom: 8.px, right: 8.px),
                                                              child: getHeaderText('Grade'),
                                                            ),
                                                          )),
                                                          DataColumn(
                                                              label: SizedBox(
                                                            width: 220.px,
                                                            height: 56.px,
                                                            child: Padding(
                                                              padding: EdgeInsets.only(
                                                                  left: 16.px, top: 8.px, bottom: 8.px, right: 8.px),
                                                              child: getHeaderText('Address'),
                                                            ),
                                                          )),
                                                          DataColumn(
                                                              label: SizedBox(
                                                            width: 136.px,
                                                            height: 56.px,
                                                            child: Padding(
                                                              padding: EdgeInsets.only(
                                                                  left: 16.px, top: 8.px, bottom: 8.px, right: 8.px),
                                                              child: getHeaderText('Machine\nStatus'),
                                                            ),
                                                          )),

                                                          /** Future Use **/
                                                          DataColumn(
                                                              label: SizedBox(
                                                                  width: 80.px,
                                                                  height: 56.px,
                                                                  child: Padding(
                                                                    padding: EdgeInsets.only(
                                                                        left: 16.px,
                                                                        top: 8.px,
                                                                        bottom: 8.px,
                                                                        right: 8.px),
                                                                    child: getHeaderText('Open\nTickets'),
                                                                  ))),
                                                          DataColumn(
                                                              label: SizedBox(
                                                                  width: 124.px,
                                                                  height: 56.px,
                                                                  child: Padding(
                                                                    padding: EdgeInsets.only(
                                                                        left: 16.px,
                                                                        top: 8.px,
                                                                        bottom: 8.px,
                                                                        right: 8.px),
                                                                    child: getHeaderText('Error\nCategory'),
                                                                  ))),
                                                          DataColumn(
                                                              label: SizedBox(
                                                                  width: 100.px,
                                                                  height: 56.px,
                                                                  child: Padding(
                                                                    padding: EdgeInsets.only(
                                                                        left: 16.px,
                                                                        top: 8.px,
                                                                        bottom: 8.px,
                                                                        right: 8.px),
                                                                    child: getHeaderText('Ownership'),
                                                                  ))),
                                                          DataColumn(
                                                              label: SizedBox(
                                                                  width: 70.px,
                                                                  height: 56.px,
                                                                  child: Padding(
                                                                    padding: EdgeInsets.only(
                                                                        left: 16.px,
                                                                        top: 8.px,
                                                                        bottom: 8.px,
                                                                        right: 8.px),
                                                                    child: getHeaderText('Ticket\nAging'),
                                                                  ))),
                                                          /** Future Use **/
                                                          DataColumn(
                                                              label: SizedBox(
                                                            child: Padding(
                                                              padding: EdgeInsets.only(
                                                                  left: 16.px, top: 8.px, bottom: 8.px, right: 8.px),
                                                              child: getHeaderText('Transaction\nTrend'),
                                                            ),
                                                          )),
                                                          DataColumn(
                                                              label: SizedBox(
                                                                  child: Padding(
                                                            padding: EdgeInsets.only(
                                                                left: 16.px, top: 8.px, bottom: 8.px, right: 8.px),
                                                            child: getHeaderText('Uptime\nTrend'),
                                                          ))),
                                                          DataColumn(
                                                              label: SizedBox(
                                                            child: Padding(
                                                              padding: EdgeInsets.only(
                                                                  left: 16.px, top: 8.px, bottom: 8.px, right: 8.px),
                                                              child: getHeaderText('MTD Txn.\nPerformance'),
                                                            ),
                                                          )),
                                                          DataColumn(
                                                              label: SizedBox(
                                                                  child: Padding(
                                                            padding: EdgeInsets.only(
                                                                left: 16.px, top: 8.px, bottom: 8.px, right: 8.px),
                                                            child: getHeaderText('MTD\nUptime'),
                                                          ))),
                                                          DataColumn(
                                                              label: SizedBox(
                                                                  child: Padding(
                                                            padding: EdgeInsets.only(
                                                                left: 16.px, top: 8.px, bottom: 8.px, right: 8.px),
                                                            child: getHeaderText('Name of\nChannel Executive'),
                                                          ))),
                                                          DataColumn(
                                                              label: SizedBox(
                                                                  child: Padding(
                                                            padding: EdgeInsets.only(
                                                                left: 16.px, top: 8.px, bottom: 8.px, right: 8.px),
                                                            child:
                                                                getHeaderText('Name of Secondary\nChannel Executive'),
                                                          ))),
                                                          DataColumn(
                                                              label: SizedBox(
                                                            child: Padding(
                                                              padding: EdgeInsets.only(
                                                                  left: 16.px, top: 8.px, bottom: 8.px, right: 8.px),
                                                              child: getHeaderText('Last Visited\nOn'),
                                                            ),
                                                          )),
                                                          DataColumn(label: getHeaderText('')),
                                                        ],
                                                        rows: [
                                                          DataRow(cells: [
                                                            DataCell(Container(
                                                              width: 130.px,
                                                              height: 70.px,
                                                              child: Padding(
                                                                padding: EdgeInsets.symmetric(
                                                                    vertical: 12.px, horizontal: 8.px),
                                                                child: getSubHeaderText("data.atmId",
                                                                    isOnTapEnabled: false),
                                                              ),
                                                            )),
                                                            DataCell(Container(
                                                              width: 130.px,
                                                              height: 70.px,
                                                              child: Padding(
                                                                padding: EdgeInsets.symmetric(
                                                                    vertical: 12.px, horizontal: 8.px),
                                                                child: getSubHeaderText("data.atmId",
                                                                    isOnTapEnabled: false),
                                                              ),
                                                            )),
                                                            DataCell(Container(
                                                              width: 130.px,
                                                              height: 70.px,
                                                              child: Padding(
                                                                padding: EdgeInsets.symmetric(
                                                                    vertical: 12.px, horizontal: 8.px),
                                                                child: getSubHeaderText("data.atmId",
                                                                    isOnTapEnabled: false),
                                                              ),
                                                            )),
                                                            DataCell(Container(
                                                              width: 130.px,
                                                              height: 70.px,
                                                              child: Padding(
                                                                padding: EdgeInsets.symmetric(
                                                                    vertical: 12.px, horizontal: 8.px),
                                                                child: getSubHeaderText("data.atmId",
                                                                    isOnTapEnabled: false),
                                                              ),
                                                            )),
                                                            DataCell(Container(
                                                              width: 130.px,
                                                              height: 70.px,
                                                              child: Padding(
                                                                padding: EdgeInsets.symmetric(
                                                                    vertical: 12.px, horizontal: 8.px),
                                                                child: getSubHeaderText("data.atmId",
                                                                    isOnTapEnabled: false),
                                                              ),
                                                            )),
                                                            DataCell(Container(
                                                              width: 130.px,
                                                              height: 70.px,
                                                              child: Padding(
                                                                padding: EdgeInsets.symmetric(
                                                                    vertical: 12.px, horizontal: 8.px),
                                                                child: getSubHeaderText("data.atmId",
                                                                    isOnTapEnabled: false),
                                                              ),
                                                            )),
                                                            DataCell(Container(
                                                              width: 130.px,
                                                              height: 70.px,
                                                              child: Padding(
                                                                padding: EdgeInsets.symmetric(
                                                                    vertical: 12.px, horizontal: 8.px),
                                                                child: getSubHeaderText("data.atmId",
                                                                    isOnTapEnabled: false),
                                                              ),
                                                            )),
                                                            DataCell(Container(
                                                              width: 130.px,
                                                              height: 70.px,
                                                              child: Padding(
                                                                padding: EdgeInsets.symmetric(
                                                                    vertical: 12.px, horizontal: 8.px),
                                                                child: getSubHeaderText("data.atmId",
                                                                    isOnTapEnabled: false),
                                                              ),
                                                            )),
                                                            DataCell(Container(
                                                              width: 130.px,
                                                              height: 70.px,
                                                              child: Padding(
                                                                padding: EdgeInsets.symmetric(
                                                                    vertical: 12.px, horizontal: 8.px),
                                                                child: getSubHeaderText("data.atmId",
                                                                    isOnTapEnabled: false),
                                                              ),
                                                            )),
                                                            DataCell(Container(
                                                              width: 130.px,
                                                              height: 70.px,
                                                              child: Padding(
                                                                padding: EdgeInsets.symmetric(
                                                                    vertical: 12.px, horizontal: 8.px),
                                                                child: getSubHeaderText("data.atmId",
                                                                    isOnTapEnabled: false),
                                                              ),
                                                            )),
                                                            DataCell(Container(
                                                              width: 130.px,
                                                              height: 70.px,
                                                              child: Padding(
                                                                padding: EdgeInsets.symmetric(
                                                                    vertical: 12.px, horizontal: 8.px),
                                                                child: getSubHeaderText("data.atmId",
                                                                    isOnTapEnabled: false),
                                                              ),
                                                            )),
                                                            DataCell(Container(
                                                              width: 130.px,
                                                              height: 70.px,
                                                              child: Padding(
                                                                padding: EdgeInsets.symmetric(
                                                                    vertical: 12.px, horizontal: 8.px),
                                                                child: getSubHeaderText("data.atmId",
                                                                    isOnTapEnabled: false),
                                                              ),
                                                            )),
                                                            DataCell(Container(
                                                              width: 130.px,
                                                              height: 70.px,
                                                              child: Padding(
                                                                padding: EdgeInsets.symmetric(
                                                                    vertical: 12.px, horizontal: 8.px),
                                                                child: getSubHeaderText("data.atmId",
                                                                    isOnTapEnabled: false),
                                                              ),
                                                            )),
                                                            DataCell(Container(
                                                              width: 130.px,
                                                              height: 70.px,
                                                              child: Padding(
                                                                padding: EdgeInsets.symmetric(
                                                                    vertical: 12.px, horizontal: 8.px),
                                                                child: getSubHeaderText("data.atmId",
                                                                    isOnTapEnabled: false),
                                                              ),
                                                            )),
                                                            DataCell(Container(
                                                              width: 130.px,
                                                              height: 70.px,
                                                              child: Padding(
                                                                padding: EdgeInsets.symmetric(
                                                                    vertical: 12.px, horizontal: 8.px),
                                                                child: getSubHeaderText("data.atmId",
                                                                    isOnTapEnabled: false),
                                                              ),
                                                            )),
                                                            DataCell(Container(
                                                              width: 130.px,
                                                              height: 70.px,
                                                              child: Padding(
                                                                padding: EdgeInsets.symmetric(
                                                                    vertical: 12.px, horizontal: 8.px),
                                                                child: getSubHeaderText("data.atmId",
                                                                    isOnTapEnabled: false),
                                                              ),
                                                            )),
                                                            DataCell(SizedBox(
                                                                    height: 70.px,
                                                                    child: IconButton(
                                                                      // icon: Image(
                                                                      //   image: Svg('assets/images/more_red.svg'),
                                                                      // ),
                                                                      icon: SvgPicture.asset(
                                                                          'assets/images/more_red.svg'),
                                                                      onPressed: () {
                                                                        // context.router.push(AtmDetailsRoute(
                                                                        //   atmId: widget.atmId,
                                                                        //   ceName: widget.name,
                                                                        //   lastUpdatedDate:
                                                                        //       DateTimeFormatter().getCurrentDateTime(),
                                                                        //   userId: widget.userId,
                                                                        // ));
                                                                        Navigator.push(
                                                                            context,
                                                                            MaterialPageRoute(
                                                                                builder: (context) =>
                                                                                    AtmDetailsScreen()));
                                                                      },
                                                                    ))

                                                                //

                                                                ),
                                                          ])
                                                        ]),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                              ],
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
          BottomWidget(),
        ],
      ),
    );
  }

  Widget filterSort() {
    return Container(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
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
              SizedBox(
                width: 8.px,
              ),
              Container(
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
                  ])),
              SizedBox(
                width: 8.px,
              ),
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
                  onChanged: (value) {
                    //  filterTickets(value);
                  },
                  decoration: InputDecoration(
                      hintText: "Search by ATM ID, Circle or Area",
                      hintStyle: GoogleFonts.lato(
                        fontSize: 16.px,
                        fontWeight: AppSize.fw600,
                        letterSpacing: -0.4.px,
                        color: AppColor.blackColor,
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
              )
            ],
          ),
          Container(
              width: 203.px,
              height: 37.px,
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Color(0XFFD9D9D9)),

                borderRadius: BorderRadius.circular(8.px), // Rounded corners
              ),
              child: Row(children: [
                SvgPicture.asset(
                  'assets/images/manage_coloumn.svg',
                  height: 16.px,
                  width: 16.px,
                ),
                SizedBox(
                  width: 8.px,
                ),
                Text(
                  "Manage Column",
                  style: GoogleFonts.lato(
                      letterSpacing: -0.4.px, fontSize: 16.px, fontWeight: AppSize.fw600, color: AppColor.blackColor),
                ),
              ])),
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
          letterSpacing: -0.4,
          color: Color(0XFF2D2D2D),
        ),
      ),
    );
  }

  Widget getSubHeaderText(String title, {Color color = AppColor.blackColor, bool isOnTapEnabled = true}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Tooltip(
          message: "Double Tap To Copy",
          textAlign: TextAlign.right,
          preferBelow: false,
          excludeFromSemantics: false,
          verticalOffset: 10,
          child: InkWell(
            onTap: isOnTapEnabled
                ? null
                : () async {
                    final SharedPreferences prefs = await SharedPreferences.getInstance();
                    prefs.setString("atmId", title);
                    // ref.watch(sideBarController).openIndex = 12;
                    //
                    // ref.watch(sideBarController).expOpen = 12;
                    // ref.watch(sideBarController).showMenu = false;
                    // ref.watch(sideBarController).notifyListeners();
                    Navigator.push(context, MaterialPageRoute(builder: (context) => AtmDetailsScreen()));
                  },
            onDoubleTap: () {
              Clipboard.setData(ClipboardData(text: title));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Copied to clipboard')),
              );
            },
            child: Container(
              constraints: BoxConstraints(maxWidth: MediaQuery.of(navState!.context).size.width * 0.3),
              child: Text(
                '$title',
                textAlign: TextAlign.start,
                maxLines: 2,
                style: GoogleFonts.lato(
                  textStyle: TextStyle(
                    fontSize: 15,
                    letterSpacing: -0.4,
                    fontWeight: AppSize.fw400,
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
}
