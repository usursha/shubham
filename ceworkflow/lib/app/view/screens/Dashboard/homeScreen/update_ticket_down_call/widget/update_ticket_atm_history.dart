import 'package:ceworkflow/app/models/dashboard_models/atm_history_response.dart';
import 'package:ceworkflow/app/models/language_model/dashboard_screen_translation_model.dart';
import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/dialog_utils.dart';
import 'package:ceworkflow/app/utils/res/colors.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/update_ticket_down_call/widget/ticket_details_history.dart';
import 'package:ceworkflow/app/view/shared/card_widget.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/update_ticket_down_time_controller.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../../../../models/telemetry/telemetry_model.dart';

class UpdateTicketAtmHistory extends ConsumerStatefulWidget {
  String? atmId;

  UpdateTicketAtmHistory({super.key, this.atmId});

  @override
  _UpdateTicketAtmHistoryState createState() => _UpdateTicketAtmHistoryState();
}

class _UpdateTicketAtmHistoryState
    extends ConsumerState<UpdateTicketAtmHistory> {
  @override
  void initState() {
    SystemChannels.textInput.invokeMethod('TextInput.hide');

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      ref
          .watch(updateTicketDownTimeController)
          .getUpdateTicketAtmHistory(widget.atmId!);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final lpc = ref.watch(languageProvider);
    final dashboardScreenLtResponse = lpc.dashboardScreenLtResponse;
    return CardWidget(
        child: Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.all(
                Radius.circular(15),
              ),
              color: Colors.white),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAtmHistory, 'ATM History')}',
                        style: TextStyleWrapper.textStyle600(fontSize: 17)
                      ),
                    ),
                    // InkWell(
                    //   onTap: () {
                    //     // Navigator.push(
                    //     //   NavigationService.navigatorKey.currentState!.context,
                    //     //   MaterialPageRoute(
                    //     //       builder: (context) => AssignedAtmFilterScreen()),
                    //     // );
                    //   },
                    //   child: Container(
                    //     // color: Colors.blue,
                    //     child: Padding(
                    //       padding: const EdgeInsets.only(
                    //           left: 8.0, top: 5, bottom: 5),
                    //       child: Text(
                    //         'View All',
                    //         style: GoogleFonts.lato(
                    //           textStyle: const TextStyle(
                    //             fontSize: 15,
                    //             fontWeight: FontWeight.w400,
                    //             color: Color(0XFFFF0026),
                    //           ),
                    //         ),
                    //       ),
                    //     ),
                    //   ),
                    // ),
                  ],
                ),

                Divider(color: CeColors.borderColor,),

                ref.watch(updateTicketDownTimeController).ticketHistory!.isEmpty ?
                SizedBox(
                  height: 10.h,
                  child: Center(
                    child: Text(
                      "No Data Found...",
                      style: TextStyleWrapper.textStyle400(color: CeColors.grayColor,fontSize: 15.sp),
                    ),
                  ),
                ) :
                ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: ref.watch(updateTicketDownTimeController).ticketHistory!.length ?? 0,
                  itemBuilder: (BuildContext context, int index) {
                    return Padding(

                      padding: const EdgeInsets.only(bottom: 5),
                      child: GestureDetector(
                        onTap: () async {
                          ref.read(telemetryServiceController).collectEvent(CollectEvents(
                              screen: "Update Ticket Down call Screen",
                              action: "Tapped on Item Under Atm History where atmId is ${ref.read(updateTicketDownTimeController).ticketHistory![index].atmId!} and ticket Number is ${ref.read(updateTicketDownTimeController).ticketHistory![index].ticketNumber!}"
                          ));
                          DialogUtils.showLoader(NavigationService.navigatorKey.currentState!.context);

                          int? tempDT = await ref.read(updateTicketDownTimeController).getUpdateTicketDownTimeHistory(
                                  ref.read(updateTicketDownTimeController).ticketHistory![index].atmId!,
                                  ref.read(updateTicketDownTimeController).ticketHistory![index].ticketNumber!);

                          if (tempDT == 1) {
                            Navigator.of(NavigationService.navigatorKey.currentState!.context).pop();
                            Navigator.push(NavigationService.navigatorKey.currentState!.context,
                              MaterialPageRoute(builder: (context) => TicketDetailsHistoryScreen(ref.read(updateTicketDownTimeController).ticketHistory![index].atmId!,
                                  ref.read(updateTicketDownTimeController).ticketHistory![index].ticketNumber!)),
                            );
                          } else {
                            Navigator.of(NavigationService.navigatorKey.currentState!.context).pop();
                          }
                        },
                        child: getCustomCard(ref.watch(updateTicketDownTimeController).ticketHistory![index], lpc, dashboardScreenLtResponse),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ));
  }

  Widget getCustomCard(TicketHistoryResponse tc, lpc, DashboardScreenLtResponse? dashboardScreenLtResponse) {
    return Container(
      child: Column(
        children: [
          Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardTicketNumber, 'Ticket No')} :',
                    style: TextStyleWrapper.textStyle400(fontSize: 13,color: CeColors.titleColor)
                  ),
                  SizedBox(width: 5,),
                  Flexible(
                    child: GestureDetector(
                      onLongPress: () async
                      {
                        ref.read(telemetryServiceController).collectEvent(CollectEvents(
                            screen: "Update Ticket Down call Screen",
                            action: "OnLongPress Copied ticket Number in Atm History where ticket number is ${tc.ticketNumber!}"
                        ));

                        await Clipboard.setData(ClipboardData(text: tc.ticketNumber!));
                      },
                      child: Text(
                        '${tc.ticketNumber}',
                          maxLines: 5,
                          style: TextStyleWrapper.textStyle600(fontSize: 16,color: CeColors.valueColor)
                      ),
                    ),
                  ),

                  SizedBox(width: 10,),

                  Text(
                      '${tc.calldate}',
                      style: TextStyleWrapper.textStyle400(fontSize: 16.sp,color: CeColors.titleColor)
                  ),
                ],
              ),
            ],
          ),
          SizedBox(
            height: 10,
          ),
          Container(
              decoration: BoxDecoration(
                  border: Border.all(
                    color: CeColors.borderColor,
                  ),
                  borderRadius: BorderRadius.all(Radius.circular(10)
                  )
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    decoration: BoxDecoration(
                        color: Color(0xFFFCFCFD),
                      borderRadius: BorderRadius.only(topLeft: Radius.circular(10),topRight: Radius.circular(10))
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                    child: Row(
                      children: [
                        Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                border: Border(
                                  right: BorderSide(color: CeColors.borderColor)
                                )
                              ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              getSubtitleColumn("${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardOwner, 'Owner')}", '${tc.owner}'),

                              getSubtitleColumn("${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardSubCallType, 'Sub Call Type')}", '${tc.subcall}'),
                            ],
                          ),
                        )),

                        Expanded(
                            child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: getSubtitleRow("${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardTime, 'Time')}", '${tc.downTime}'),
                        )),
                      ],
                    ),
                  ),
                  Divider(color: CeColors.borderColor,height: 1,),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                    child: getSubtitleRow('${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardTimeOut, 'Time Out')}', '${tc.issue}'),
                  ),
                ],
              )),

          SizedBox(height: 20,),
        ],
      ),
    );
  }

  Widget getSubtitleRow(String key, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
            key,
            maxLines: 2,
            style: TextStyleWrapper.textStyle400(fontSize: 13,color: CeColors.titleColor)
        ),
        SizedBox(
          width: 10,
        ),
        Flexible(
          child: Text(
              value,
              maxLines: 10,
              style: TextStyleWrapper.textStyle600(fontSize: 15,color: CeColors.valueColor)
          ),
        ),
      ],
    );
  }

  Widget getSubtitleColumn(String key, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          key,
            maxLines: 5,
            style: TextStyleWrapper.textStyle400(fontSize: 13,color: CeColors.titleColor)
        ),
        Text(
          value,
            maxLines: 10,
            style: TextStyleWrapper.textStyle600(fontSize: 15,color: CeColors.valueColor)
        ),
      ],
    );
  }
}
