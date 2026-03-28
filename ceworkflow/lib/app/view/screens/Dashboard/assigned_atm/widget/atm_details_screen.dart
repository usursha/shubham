import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/dialog_utils.dart';
import 'package:ceworkflow/app/utils/res/colors.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/assigned_atm/widget/ticket_history.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/update_ticket_down_call/update_ticket_hpy_matrix_screen.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/update_ticket_down_call/update_ticket_vendor_matrix_screen.dart';
import 'package:ceworkflow/app/view/shared/app_version_widget.dart';
import 'package:ceworkflow/app/view/shared/card_widget.dart';
import 'package:ceworkflow/app/view/shared/custom_outline_button_widget.dart';
import 'package:ceworkflow/app/view/shared/loaders.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/Assigned_Atm_Controllers/assigned_atm_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/update_ticket_down_time_controller.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_indicator/loading_indicator.dart';

import '../../../../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../../../models/telemetry/telemetry_model.dart';

class AtmDetailsScreen extends ConsumerStatefulWidget {
  const AtmDetailsScreen({super.key});

  @override
  _AtmDetailsScreenState createState() => _AtmDetailsScreenState();
}

class _AtmDetailsScreenState extends ConsumerState<AtmDetailsScreen> {
  bool showDetails = true;

  @override
  void initState() {
    //-------- hide keyboard ------------
    SystemChannels.textInput.invokeMethod('TextInput.hide');

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final lpc = ref.watch(languageProvider);
    final dashboardScreenLtResponse = lpc.dashboardScreenLtResponse;
    var updateTicketDownCallResponse =
        ref.read(assignedAtmController).assignedAtmDetailsResponse;
    return ResponsiveSizer(
        context: context,
        builder: (context, orientation, screenType) {
        return Scaffold(
            appBar: AppBar(
              centerTitle: true,
              leading: GestureDetector(
              onTap: ()
              {
                Navigator.pop(context);
              },
              child: SizedBox(
                  height: 24,
                  width: 24,
                  child: Center(
                    child: SvgPicture.asset("assets/images/back_icon.svg",
                      height: 24,
                      width: 24,),
                  )),
            ),
              title: Text(
                '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAtmDetails, 'Atm Details')}',
                  style: TextStyleWrapper.textStyle600(fontSize: 17.sp)
              ),
            ),
            backgroundColor: CeColors.backgroundColor,
            body: ref.watch(assignedAtmController).assignedAtmDetailsResponse != null
                ? Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                          child: Container(
                            color: Color(0XFFF2F2F2),
                            child: Padding(
                              padding: const EdgeInsets.only(left: 17, right: 17),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    height: 10,
                                  ),

                                  (updateTicketDownCallResponse?.isBreakdownCount ?? 0 ) > 0
                                  ? Row(
                                    children: [
                                      Expanded(
                                        child: Container(
                                          decoration: BoxDecoration(
                                              color: Color(0xFFE23A3A),
                                              borderRadius: BorderRadius.all(Radius.circular(8))
                                          ),
                                          padding: EdgeInsets.symmetric(vertical: 10,horizontal: 10),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(

                                                children: [
                                                  SvgPicture.asset("assets/images/close_round_icon.svg"),
                                                  SizedBox(width: 8,),
                                                  Text(
                                                    "Down",
                                                    style: TextStyleWrapper.textStyle600(color: Colors.white,fontSize: 16.sp),
                                                  ),
                                                  SizedBox(width: 8,),
                                                ],
                                              ),
                                              Text(
                                                "${updateTicketDownCallResponse?.machineMaxDowntime ?? ''}",
                                                style: TextStyleWrapper.textStyle600(color: Colors.white,fontSize: 16.sp),
                                              )
                                            ],
                                          ),
                                        ),
                                      ),

                                      SizedBox(width: 10,),

                                      Expanded(
                                        child: Container(
                                          decoration: BoxDecoration(
                                              color: updateTicketDownCallResponse?.mtdUptime >= 95 ? Color(0xFF23A36D) : updateTicketDownCallResponse?.mtdUptime < 95 && updateTicketDownCallResponse?.mtdUptime >= 92 ? Color(0xFFFF7A00) : Color(0xFFE23A3A),
                                              borderRadius: BorderRadius.all(Radius.circular(8))
                                          ),
                                          padding: EdgeInsets.symmetric(vertical: 10,horizontal: 10),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                children: [
                                                  SvgPicture.asset("assets/images/fire_icon.svg"),
                                                  SizedBox(width: 8,),
                                                  Text(
                                                    "Uptime",
                                                    style: TextStyleWrapper.textStyle600(
                                                        color: Colors.white,
                                                        fontSize: 16.sp),
                                                  ),
                                                  SizedBox(width: 8,),
                                                ],
                                              ),
                                              Text(
                                                "${updateTicketDownCallResponse?.mtdUptime ?? ""}",
                                                style: TextStyleWrapper.textStyle600(
                                                    color: Colors.white,
                                                    fontSize: 16.sp),
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  )
                                  : Row(
                                    children: [
                                      Expanded(
                                        child: GestureDetector(
                                          onTap : () {
                                            ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                                screen: "ATM Details Screen",
                                                action: "Taped on Operational Tab"
                                            ));
                                          },
                                          child: Container(
                                            decoration: BoxDecoration(
                                              color: Color(0xFF23A36D),
                                              borderRadius: BorderRadius.all(Radius.circular(8))
                                            ),
                                            padding: EdgeInsets.symmetric(vertical: 10,horizontal: 10),
                                            child: Row(
                                              children: [
                                                SvgPicture.asset("assets/images/check_round_icon.svg"),
                                                SizedBox(width: 8,),
                                                Text(
                                                    "Operational",
                                                  style: TextStyleWrapper.textStyle600(color: Colors.white,fontSize: 16.sp),
                                                )
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),

                                      SizedBox(width: 10,),

                                      Expanded(
                                        child: GestureDetector(
                                          onTap: (){
                                            ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                                screen: "ATM Details Screen",
                                                action: "Taped on UpTIme Tab"
                                            ));
                                          },
                                          child: Container(
                                            decoration: BoxDecoration(
                                                color: updateTicketDownCallResponse?.mtdUptime >= 95 ? Color(0xFF23A36D) : updateTicketDownCallResponse?.mtdUptime < 95 && updateTicketDownCallResponse?.mtdUptime >= 92 ? Color(0xFFFF7A00) : Color(0xFFE23A3A),
                                                borderRadius: BorderRadius.all(Radius.circular(8))
                                            ),
                                            padding: EdgeInsets.symmetric(vertical: 10,horizontal: 10),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Row(
                                                  children: [
                                                    SvgPicture.asset("assets/images/fire_icon.svg"),
                                                    SizedBox(width: 8,),
                                                    Text(
                                                      "Uptime",
                                                      style: TextStyleWrapper.textStyle600(
                                                          color: Colors.white,
                                                          fontSize: 16.sp),
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(width: 8,),
                                                Text(
                                                  "${updateTicketDownCallResponse?.mtdUptime ?? ""}",
                                                  style: TextStyleWrapper.textStyle600(
                                                      color: Colors.white,
                                                      fontSize: 16.sp),
                                                )
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),

                                  SizedBox(
                                    height: 10,
                                  ),

                                  CardWidget(
                                    child: Container(
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.all(
                                            Radius.circular(15),
                                          ),
                                          color: Colors.white),
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                            left: 20, right: 20, top: 20),
                                        child: Column(
                                          children: [
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              children: [
                                                getTitle(
                                                  '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAtmDetails, 'Atm Details')}',
                                                ),
                                                SizedBox(
                                                  height: 7,
                                                ),
                                                getSubtitleRow(
                                                    key:'${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAtmId, 'ID')}:',
                                                    value: '${updateTicketDownCallResponse!.atmId}',
                                                  copy: true
                                                ),
                                                SizedBox(
                                                  height: 7,
                                                ),
                                                getSubtitleRow(
                                                    key: '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAddress, 'Address')}:',
                                                    value: '${updateTicketDownCallResponse.address}'),
                                                SizedBox(
                                                  height: 7,
                                                ),
                                                getSubtitleRow(
                                                    key: '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardMtdUptime, 'MTD Uptime')}:',
                                                    value: '${updateTicketDownCallResponse.mtdUptime}%'),
                                                SizedBox(
                                                  height: 7,
                                                ),
                                                getSubtitleRow(
                                                    key: '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardTicketNumber, 'Ticket No')}:',
                                                    value: '${updateTicketDownCallResponse.ticketHistories?.length != 0 ? updateTicketDownCallResponse.ticketHistories?.first.ticketNumber ?? "" : ""}',copy: true),
                                                SizedBox(
                                                  height: 7,
                                                ),
                                                getSubtitleRow(
                                                    key: '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardLastVisited, 'Last Visited')}:',
                                                    value: '${updateTicketDownCallResponse.ticketHistories?.length != 0 ? updateTicketDownCallResponse.ticketHistories!.first.calldate ?? "" : ""}  '),
                                                SizedBox(
                                                  height: 15,
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  // CardWidget(
                                  //   child: Padding(
                                  //     padding: const EdgeInsets.only(left: 4, bottom: 4),
                                  //     child: Row(
                                  //       crossAxisAlignment: CrossAxisAlignment.center,
                                  //       mainAxisAlignment: MainAxisAlignment.center,
                                  //       children: [
                                  //         SvgPicture.asset(
                                  //           'assets/images/login/support_user.svg',
                                  //         ),
                                  //         SizedBox(
                                  //           width: 10,
                                  //         ),
                                  //         Expanded(
                                  //           child: Padding(
                                  //             padding: const EdgeInsets.all(8.0),
                                  //             child: Column(
                                  //               crossAxisAlignment: CrossAxisAlignment.start,
                                  //               mainAxisAlignment: MainAxisAlignment.start,
                                  //               children: [
                                  //                 Text(
                                  //                     '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardNeedHelp, 'Need help?')}',
                                  //                     style: TextStyleWrapper.textStyle600(fontSize: 17.sp)
                                  //                 ),
                                  //                 Text(
                                  //                     '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardStartConversationWithOutAgent, 'Start conversation with our agent')}.',
                                  //                     style: TextStyleWrapper.textStyle400(fontSize: 17.sp,color: CeColors.titleColor)
                                  //                 ),
                                  //                 SizedBox(
                                  //                   height: 7,
                                  //                 ),
                                  //                 Row(
                                  //                   children: [
                                  //
                                  //                     Flexible(
                                  //                       child: CustomOutlineButtonWidget(
                                  //                         text: '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardHpyMatrix, 'HPY Matrix')}',
                                  //                         onClick: () async {
                                  //                           DialogUtils.showLoader(NavigationService.navigatorKey.currentState!.context);
                                  //                           int? temp = await ref.read(updateTicketDownTimeController).getUTHpyMatrix(updateTicketDownCallResponse!.atmId!);
                                  //                           Navigator.of(NavigationService.navigatorKey.currentState!.context).pop();
                                  //                           if (temp == 1) {
                                  //                             Navigator.of(context).push(
                                  //                                 MaterialPageRoute(
                                  //                                     builder:
                                  //                                         (context) =>
                                  //                                     const UpdateTicketHypMatrixScreen()));
                                  //                           } else {
                                  //                             ScaffoldMessenger.of(context).showSnackBar(
                                  //                               SnackBar(
                                  //                                 backgroundColor: Colors.red,
                                  //                                 content: Text('Something went wrong ,Try again !!!!'),
                                  //                               ),
                                  //                             );
                                  //                           }
                                  //                         },
                                  //                         height: 32,
                                  //                       ),
                                  //                     ),
                                  //                     SizedBox(
                                  //                       width: 7,
                                  //                     ),
                                  //                     Flexible(
                                  //                       child: CustomOutlineButtonWidget(
                                  //                         text: '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardVendorMatrix, 'Vendor Matrix')}',
                                  //                         onClick: () async {
                                  //                           DialogUtils.showLoader(NavigationService.navigatorKey.currentState!.context);
                                  //                           int? temp = await ref.read(updateTicketDownTimeController).getUTVendorMatrix('',
                                  //                               updateTicketDownCallResponse?.atmId ?? '');
                                  //                           Navigator.of(NavigationService.navigatorKey.currentState!.context).pop();
                                  //                           if (temp == 1) {
                                  //                             Navigator.of(context).push(
                                  //                                 MaterialPageRoute(
                                  //                                     builder:
                                  //                                         (context) =>
                                  //                                     const UpdateTicketVendorMatrixScreen()));
                                  //                           } else {
                                  //                             ScaffoldMessenger.of(context).showSnackBar(
                                  //                               SnackBar(
                                  //                                 backgroundColor: Colors.red,
                                  //                                 content: Text('Something went wrong ,Try again !!!!'),
                                  //                               ),
                                  //                             );
                                  //                           }
                                  //                         },
                                  //                         height: 32,
                                  //                       ),
                                  //                     ),
                                  //
                                  //                   ],
                                  //                 ),
                                  //               ],
                                  //             ),
                                  //           ),
                                  //         )
                                  //       ],
                                  //     ),
                                  //   ),
                                  // ),
                                  //
                                  // SizedBox(height: 10,),

                                  TicketHistoryScreen(ticketHistory: updateTicketDownCallResponse.ticketHistories!),

                                  SizedBox(
                                    height: 30,
                                  )

                                  //bottom padding
                                ],
                              ),
                            ),
                          ),
                        ),
                    ),
                  ],
                )
                : Center(
                    child: SmallCircularLoader()));
      }
    );
  }

  Widget getTitle(String title) {
    return Text(
      title,
        style: TextStyleWrapper.textStyle600(color: CeColors.blackColor,fontSize: 17.sp)
    );
  }

  Widget getSubtitleRow({required String key,required String value, bool copy = false}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Expanded(
          flex: 1,
          child: Text(
              key,
              style: TextStyleWrapper.textStyle400(color: CeColors.titleColor,fontSize: 16.sp)
          ),
        ),
        Expanded(
          flex: 2,
          child: GestureDetector(
            onLongPress: () async
            {
              if(copy)
              {
                await Clipboard.setData(ClipboardData(text: value));
              }
            },
            child: Text(
                value,
                maxLines: 10,
                style: TextStyleWrapper.textStyle500(color: CeColors.valueColor,fontSize: 16.sp)
            ),
          ),
        ),
      ],
    );
  }
}

class PaginatedDataTableWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return PaginatedDataTable(
      rowsPerPage: 5,
      horizontalMargin: 10,
      columnSpacing: 30,
      showEmptyRows: true,
      showCheckboxColumn: true,
      headingRowColor:
          MaterialStateProperty.resolveWith<Color>((Set<MaterialState> states) {
        return Color(0XFFFFEBEE); // Setting row color to red
      }),

      // arrowHeadColor: Colors.blue,
      columns: [
        DataColumn(label: getRow('Category')),
        DataColumn(label: getRow('Last Month')),
        DataColumn(label: getRow('Current Month')),
      ],
      source: _DataSource(),
    );
  }

  Widget getRow(String name) {
    return Text(
      name,
      style: GoogleFonts.lato(
        textStyle: const TextStyle(
          fontSize: 13,
          fontWeight: AppSize.fw600,
          color: AppColor.blackColor,
        ),
      ),
    );
  }
}

class _DataSource extends DataTableSource {
  final List<Map<String, dynamic>> _data = [
    {'name': 'Uptime', 'age': '90%', 'role': '85%'},
    {'name': 'Transaction\nCategory', 'age': 'DIP', 'role': 'DIP'},
    {'name': 'Count of FLM', 'age': '14', 'role': '5'},
    {'name': 'Eve', 'age': 40, 'role': 'Director'},
    {'name': 'Charlie', 'age': 28, 'role': 'Engineer'},
    {'name': 'Diana', 'age': 33, 'role': 'Analyst'},
    {'name': 'Frank', 'age': 45, 'role': 'Consultant'},
    {'name': 'Grace', 'age': 31, 'role': 'Architect'},
  ];

  @override
  DataRow getRow(int index) {
    final Map<String, dynamic> row = _data[index];
    return DataRow.byIndex(
      index: index,
      cells: [
        DataCell(Text(row['name'].toString(),
            style: TextStyle(
                color: Color(0XFF737373),
                fontSize: 15,
                fontWeight: AppSize.fw400))),
        DataCell(
            Text(row['age'].toString(), style: TextStyle(color: Colors.red))),
        DataCell(Text(row['role'].toString(),
            style: TextStyle(
                color: Color(0XFF737373),
                fontSize: 15,
                fontWeight: AppSize.fw400))),
      ],
    );
  }

  @override
  int get rowCount => _data.length;

  @override
  bool get isRowCountApproximate => false;

  @override
  int get selectedRowCount => 0;
}
