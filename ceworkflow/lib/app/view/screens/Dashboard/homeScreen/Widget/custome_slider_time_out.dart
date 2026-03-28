import 'package:ceworkflow/app/models/dashboard_models/home_screen_response_model.dart';
import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/dialog_utils.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/update_ticket_down_time_controller.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomeSliderTimeOutWidget extends ConsumerWidget {
  DownCallListElement? downCallListElement;
  CustomeSliderTimeOutWidget({super.key, this.downCallListElement});

  @override
  Widget build(BuildContext context, ref) {
    final dashboardScreenLtResponse =
        ref!.watch(languageProvider).dashboardScreenLtResponse;
    return GestureDetector(
      onTap: () {
        DialogUtils.showCustomDialogTimeOutError(
            context, ref, downCallListElement);
      },
      child: Container(
        decoration: BoxDecoration(
          color: Color(0xFFFF0026),
          shape: BoxShape.rectangle,
          borderRadius: BorderRadius.all(Radius.circular(3)),
        ),
        child: Padding(
          padding: const EdgeInsets.only(left: 5),
          child: Container(
            color: Colors.white,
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
                              '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAssignedAtmBank, 'Bank')}',
                              style: TextStyleWrapper.textStyle400(color: CeColors.titleColor,fontSize: 15.sp),
                            ),
                            Text(
                              '${downCallListElement!.bank}',
                              style: TextStyleWrapper.textStyle600(color: CeColors.valueColor,fontSize: 15.sp),
                            ),
                            SizedBox(
                              height: 6,
                            ),
                            Text(
                              '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardOwner, 'Owner')}',
                              style: TextStyleWrapper.textStyle400(color: CeColors.titleColor,fontSize: 15.sp),
                            ),
                            Text(
                              '${downCallListElement!.owner}',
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
                              '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardSiteName, 'Site Name')}',
                              style: TextStyleWrapper.textStyle400(color: CeColors.titleColor,fontSize: 15.sp),
                            ),
                            Text(
                              '${downCallListElement!.siteName}',
                              style: TextStyleWrapper.textStyle600(color: CeColors.valueColor,fontSize: 15.sp),
                            ),
                            SizedBox(
                              height: 6,
                            ),
                            Text(
                              '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardVendor, 'Vendor')}',
                              style: TextStyleWrapper.textStyle400(color: CeColors.titleColor,fontSize: 15.sp),
                            ),
                            Text(
                              '${downCallListElement!.vendor}',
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
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardError, 'Error')} :',
                          style: TextStyleWrapper.textStyle400(color: CeColors.titleColor,fontSize: 15.sp),
                        ),
                        Expanded(
                          child: Text(
                            ' ${downCallListElement!.error}',
                            style: TextStyleWrapper.textStyle600(color: CeColors.valueColor,fontSize: 15.sp),
                          ),
                        ),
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
                          '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardEta, 'Eta')} :',
                          style: TextStyleWrapper.textStyle400(color: CeColors.titleColor,fontSize: 15.sp),
                        ),
                        Expanded(
                          child: Text(
                            " ${downCallListElement?.etaDateTime ?? ""}",
                            style: TextStyleWrapper.textStyle600(color: CeColors.valueColor,fontSize: 15.sp),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              trailing: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 15),
                    child: Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(5)),
                          color: Color(0XFFFF0026).withOpacity(0.2)),
                      child: Padding(
                        padding: const EdgeInsets.all(5),
                        child: Column(
                          children: [
                            SvgPicture.asset('assets/images/time_left.svg'),
                            Text(
                              '${downCallListElement!.downTime!}',
                              style: TextStyleWrapper.textStyle600(color: Color(0XFFB1000E),fontSize: 15.sp),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  String getDashLang(dashboardScreenLtResponse, dyStr, stStr) {
    return "${dashboardScreenLtResponse != null ? dyStr ?? stStr : stStr}";
  }

  String formatDate(String dateStr) {
    if (dateStr.isNotEmpty) {
      DateTime dateTime = DateTime.parse(dateStr);
      DateFormat formatter = DateFormat('dd/MM/yyyy HH:mm');
      return formatter.format(dateTime);
    }

    return "";
  }
}
