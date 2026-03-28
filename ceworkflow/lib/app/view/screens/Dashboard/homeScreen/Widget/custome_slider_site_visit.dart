import 'package:ceworkflow/app/models/dashboard_models/home_screen_response_model.dart';
import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/utils/utils.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/start_travel/start_travel_screen.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/update_ticket_site_visit/update_ticket_site_visit_screen.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class CustomeSliderSiteVisitWidget extends ConsumerWidget {
  SiteVisitList? downCallListElement;
  CustomeSliderSiteVisitWidget({super.key, this.downCallListElement});

  @override
  Widget build(BuildContext context, ref) {
    final dashboardScreenLtResponse =
        ref.watch(languageProvider).dashboardScreenLtResponse;
    return Slidable(
        useTextDirection: false,
        endActionPane: ActionPane(
          motion: ScrollMotion(),
          extentRatio: 0.60,
          children: [
            SlidableAction(
              onPressed: (context) => {
                Navigator.push(
                  NavigationService.navigatorKey.currentState!.context,
                  MaterialPageRoute(
                      builder: (context) => UpdateTicketSiteVisitScreen()),
                )
              },
              backgroundColor: Color(0xFFCEEDF7),
              foregroundColor: Color(0XFF00A7DB),
              icon: Icons.update,
              label:
                  '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardUpdateTicket?.replaceAll(' ', '\n'), 'Update\nTicket')}',
            ),
            SlidableAction(
              onPressed: (context) => {
                Navigator.push(
                  NavigationService.navigatorKey.currentState!.context,
                  MaterialPageRoute(builder: (context) => StartTravelScreen()),
                )
              },
              backgroundColor: Color(0XFFCFEFE6),
              foregroundColor: Color(0XFF38B695),
              icon: FontAwesomeIcons.dharmachakra,
              label:
                  '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardStartTravel?.replaceAll(' ', '\n'), 'Start\nTravel')}',
            ),
          ],
        ),
        child: Container(
          child: ListTile(
            contentPadding: EdgeInsets.zero,
            title: Padding(
              padding: const EdgeInsets.only(left: 21),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardTicketNumber, 'Ticket no')}. : ',
                        style: TextStyleWrapper.textStyle400(color: CeColors.titleColor,fontSize: 15.sp),
                      ),
                      GestureDetector(
                        onLongPress: () async
                        {
                          await Clipboard.setData(ClipboardData(text: downCallListElement!.ticketNumber!));
                        },
                        child: Text(
                          '${downCallListElement!.ticketNumber}',
                          style: TextStyleWrapper.textStyle600(color: CeColors.highLightTextColor,fontSize: 15.sp),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 4,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Expanded(
                          child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardSiteVisitListSiteCode, 'Site Code')}',
                            style: TextStyleWrapper.textStyle400(color: CeColors.titleColor,fontSize: 15.sp),
                          ),
                          Text(
                            '${downCallListElement?.siteCode}',
                            style: TextStyleWrapper.textStyle600(color: CeColors.valueColor,fontSize: 15.sp),
                          ),
                          SizedBox(
                            height: 6,
                          ),
                          Text(
                            '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardSiteVisitListStartDate, 'Start Date')}',
                            style: TextStyleWrapper.textStyle400(color: CeColors.titleColor,fontSize: 15.sp),
                          ),
                          Text(
                            '${downCallListElement?.startDate.toString()}',
                            // '${formatDate(downCallListElement?.startDate.toString() ?? DateTime.now().toString())}',
                            style: TextStyleWrapper.textStyle600(color: CeColors.valueColor,fontSize: 15.sp),
                          ),
                        ],
                      )),
                      Expanded(
                          child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardSiteVisitListSiteDesc, 'Site Desc')}',
                            style: TextStyleWrapper.textStyle400(color: CeColors.titleColor,fontSize: 15.sp),
                          ),
                          Text(
                            '${downCallListElement?.siteDesc}',
                            style: TextStyleWrapper.textStyle600(color: CeColors.valueColor,fontSize: 15.sp),
                          ),
                          SizedBox(
                            height: 6,
                          ),
                          Text(
                            '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardSiteVisitListEndDate, 'End Date')}',
                            style: TextStyleWrapper.textStyle400(color: CeColors.titleColor,fontSize: 15.sp),
                          ),
                          Text(
                            '${downCallListElement?.endDate.toString()}',
                            // '${formatDate(downCallListElement?.endDate.toString() ?? DateTime.now().toString())}',
                            style: TextStyleWrapper.textStyle600(color: CeColors.valueColor,fontSize: 15.sp),
                          ),
                        ],
                      )),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardSiteVisitListVisitType, 'Visit Type')} :',
                        style: TextStyleWrapper.textStyle400(color: CeColors.titleColor,fontSize: 15.sp),
                      ),
                      Expanded(
                        child: Text(
                          '${downCallListElement?.visitType}',
                          style: TextStyleWrapper.textStyle600(color: CeColors.valueColor,fontSize: 15.sp),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // trailing: Column(
            //   crossAxisAlignment: CrossAxisAlignment.end,
            //   mainAxisAlignment: MainAxisAlignment.start,
            //   children: [
            //     Padding(
            //       padding: const EdgeInsets.only(right: 15),
            //       child: Container(
            //         decoration: BoxDecoration(
            //             borderRadius: BorderRadius.all(Radius.circular(5)),
            //             color: Color(0XFFFF0026).withOpacity(0.2)),
            //         child: Padding(
            //           padding: const EdgeInsets.all(5),
            //           child: Column(
            //             children: [
            //               Image(
            //                 width: 24,
            //                 height: 24,
            //                 image: Svg('assets/images/login/uptime.svg'),
            //               ),
            //               Text(
            //                 '${downCallListElement!.downTime ?? "2"}',
            //                 style: GoogleFonts.lato(
            //                   textStyle: const TextStyle(
            //                     fontSize: 12,
            //                     fontWeight: AppSize.fw500,
            //                     color: Color(0XFFB1000E),
            //                   ),
            //                 ),
            //               ),
            //             ],
            //           ),
            //         ),
            //       ),
            //     ),
            //   ],
            // ),
          ),
        ));
  }

  String getDashLang(dashboardScreenLtResponse, dyStr, stStr) {
    return "${dashboardScreenLtResponse != null ? dyStr ?? stStr : stStr}";
  }

  String formatDate(String dateStr) {
    if (dateStr.isNotEmpty) {
      DateTime dateTime = DateTime.parse(dateStr);
      DateFormat formatter = DateFormat('dd/MM/yyyy');
      return formatter.format(dateTime);
    }

    return "";
  }
}
