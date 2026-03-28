import 'package:ceworkflow/app/models/dashboard_models/manual_tickets_response_model.dart';
import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/shared/no_data_found_widget.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/Profile_Controllers/profile_controller.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../../../models/telemetry/telemetry_model.dart';

class TicketTab extends ConsumerWidget {
  const TicketTab({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final lpc = ref.watch(languageProvider);
    final dashboardScreenLtResponse = lpc.dashboardScreenLtResponse;
    final ticketScreenLtResponse = lpc.ticketScreenLtResponse;
    return ref.read(profileController).manualTicketResponseModel == null ?
            NoDataFoundWidget() :
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: ref.read(profileController).manualTicketResponseModel!.data.ticketData.map((element)
                {
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        SizedBox(height: 10,),

                        Text(
                          element.date,
                          style: TextStyleWrapper.textStyle600(
                              fontSize: 17.sp,
                              color: ColorWrapper.blackColor
                          ),
                        ),

                        SizedBox(height: 10,),

                        ListView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: element.data.length,
                            itemBuilder: (BuildContext context, int index) {

                              TicketData ticketData = element.data[index];
                              Color color = Colors.grey;
                              int statusInt = 0;
                              if(ticketData.status == "OPEN") {
                                color = Colors.amber;
                                statusInt = 1;
                              }else if(ticketData.status == "approved"){
                                color = Colors.green;
                                statusInt = 2;
                              }else if(ticketData.status == "rejected"){
                                color = Colors.red;
                                statusInt = 3;
                              }


                              return GestureDetector(
                                onTap: (){
                                  ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                      screen: "Notification Screen",
                                      action: "Listview card clicked"
                                  ));
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(vertical: 5,horizontal: 10),
                                  decoration: BoxDecoration(
                                      border: Border(
                                          bottom: BorderSide(
                                              color: CeColors.borderColor
                                          )
                                      )
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [

                                      SvgPicture.asset("assets/images/ticket_icon.svg"),

                                      SizedBox(width: 10,),

                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          children: [

                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Column(
                                                  mainAxisSize: MainAxisSize.max,
                                                  mainAxisAlignment: MainAxisAlignment.start,
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      statusInt == 2 ? "Ref No :" : '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardTicketNumber, 'Ticket Number')}: ',
                                                      style: TextStyleWrapper.textStyle400(
                                                        fontSize: 16.sp,
                                                        color: CeColors.titleColor
                                                      )
                                                    ),

                                                    GestureDetector(
                                                      onLongPress: () async
                                                      {
                                                        ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                                            screen: "Notification Screen",
                                                            action: "On long press ticket number copied"
                                                        ));
                                                        await Clipboard.setData(ClipboardData(text: ticketData.ticketNumber));
                                                      },
                                                      child: Text(
                                                        ticketData.ticketNumber,
                                                          style: TextStyleWrapper.textStyle400(
                                                              fontSize: 16.sp,
                                                            color: CeColors.valueColor
                                                          )
                                                      ),
                                                    ),
                                                  ],
                                                ),

                                                Container(
                                                  decoration: BoxDecoration(
                                                      color: color,
                                                      borderRadius: BorderRadius.all(Radius.circular(5))
                                                  ),
                                                  child: Text(
                                                    ticketData.status.toUpperCase(),
                                                      style: TextStyleWrapper.textStyle400(
                                                          fontSize: 14.sp
                                                      )
                                                  ),
                                                  padding: EdgeInsets.all(5),
                                                  alignment: Alignment.center,
                                                ),
                                              ],
                                            ),

                                            SizedBox(
                                              height: 5,
                                            ),

                                            Column(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAtmId, 'ATM Id')}: ',
                                                    style: TextStyleWrapper.textStyle400(
                                                        fontSize: 16.sp,
                                                      color: CeColors.titleColor
                                                    )
                                                ),

                                                GestureDetector(
                                                  onLongPress: () async
                                                  {
                                                    ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                                        screen: "Notification Screen",
                                                        action: "On LongPress atmId Copied"
                                                    ));
                                                    await Clipboard.setData(ClipboardData(text: ticketData.atmId));
                                                  },
                                                  child: Text(
                                                      ticketData.atmId,
                                                      style: TextStyleWrapper.textStyle400(
                                                          fontSize: 16.sp,
                                                        color: CeColors.valueColor
                                                      )
                                                  ),
                                                ),
                                              ],
                                            ),

                                            statusInt != 3 ? const SizedBox() :
                                            Column(
                                              children: [
                                                SizedBox(
                                                  height: 5,
                                                ),

                                                Container(
                                                  padding: EdgeInsets.all(3),
                                                  decoration: BoxDecoration(
                                                    color: CeColors.backgroundColor
                                                  ),
                                                  child: Text(
                                                     //ticketData.reason,
                                                    ticketData.checkerComment ?? "",
                                                       style: TextStyleWrapper.textStyle600(
                                                           fontSize: 14.sp
                                                       )
                                                   ),
                                                ),
                                              ],
                                            ),

                                            SizedBox(
                                              height: 5,
                                            ),
                                            Text(
                                              "${ticketData.createdDate} | ${ticketData.username}",
                                                style: TextStyleWrapper.textStyle400(
                                                    fontSize: 14.sp,
                                                  color: CeColors.titleColor
                                                )
                                            ),
                                            SizedBox(
                                              height: 10,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }),
                      ],
                    ),
                  );
                }).toList(),
                  ),
            ],
          );
  }
}
