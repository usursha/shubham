import 'package:ceworkflow/app/models/dashboard_models/home_screen_response_model.dart';
import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/shared/card_widget.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomTileIssueCard extends ConsumerWidget {
  DownCallListElement? downCallListElement;

  CustomTileIssueCard({super.key, this.downCallListElement});

  @override
  Widget build(BuildContext context, ref) {
    final lpc = ref.watch(languageProvider);
    final dashboardScreenLtResponse = lpc.dashboardScreenLtResponse;
    return CardWidget(
      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.all(
              Radius.circular(15),
            ),
            color: Colors.white),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 15),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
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
                                      '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAssignedAtmBank, 'Bank')}',
                                      style: TextStyleWrapper.textStyle400(color: CeColors.titleColor,fontSize: 16.sp)
                                  ),
                                  Text(
                                      '${downCallListElement!.bank}',
                                      style: TextStyleWrapper.textStyle600(color: CeColors.valueColor,fontSize: 16.sp)
                                  ),
                                  SizedBox(height: 10,),
                                  Text(
                                      '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardOwner, 'Owner')}',
                                      style: TextStyleWrapper.textStyle400(color: CeColors.titleColor,fontSize: 16.sp)
                                  ),
                                  Text(
                                      '${downCallListElement!.owner}',
                                      style: TextStyleWrapper.textStyle600(color: CeColors.valueColor,fontSize: 16.sp)
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              width: 6,
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text(
                                      '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardSiteName, 'Site Name')}',
                                      style: TextStyleWrapper.textStyle400(color: CeColors.titleColor,fontSize: 16.sp)
                                  ),
                                  Text(
                                      '${downCallListElement!.siteName}',
                                      style: TextStyleWrapper.textStyle600(color: CeColors.valueColor,fontSize: 16.sp)
                                  ),

                                  SizedBox(height: 10,),

                                  Text(
                                      '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardVendor, 'Vendor')}',
                                      style: TextStyleWrapper.textStyle400(color: CeColors.titleColor,fontSize: 16.sp)
                                  ),
                                  Text(
                                      '${downCallListElement!.vendor}',
                                      style: TextStyleWrapper.textStyle600(color: CeColors.valueColor,fontSize: 16.sp)
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 10,
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Column(
                        children: [

                          Container(
                            width: 100,
                            height: 30,
                            decoration: BoxDecoration(
                                borderRadius:
                                BorderRadius.all(Radius.circular(5)),
                                color: Color(0XFFFFEBEE)),
                            child: Padding(
                              padding: const EdgeInsets.all(5),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  SvgPicture.asset('assets/images/time_left.svg'),
                                  SizedBox(width: 5,),
                                  Text(
                                    '${downCallListElement!.downTime!}',
                                    style: TextStyleWrapper.textStyle600(color: Color(0XFFB1000E),fontSize: 15.sp),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          SizedBox(height: 8,),

                          Container(
                            width: 100,
                            height: 30,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(Radius.circular(5)),
                              color: downCallListElement!.flagStatus == 0 ? Color(0xFFFAFAFA) : Color(0XFFFFEBEE),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(5),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  SvgPicture.asset(downCallListElement!.flagStatus == 0 ? 'assets/images/flag_unselect.svg' : 'assets/images/flag.svg'),

                                  SizedBox(width: 5,),

                                  Text(
                                    'Flagged',
                                    style: TextStyleWrapper.textStyle600(color: downCallListElement!.flagStatus == 0 ? Color(0xFFD9D9D9)  : Color(0XFFB1000E),fontSize: 15.sp),
                                  ),
                                ],
                              ),
                            ),
                          ),



                        ],
                      ),
                    ],
                  ),

                  // Column(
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
                  //                 '${downCallListElement!.downTime!}',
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
                ],
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardError, 'Error')} :',
                        style: TextStyleWrapper.textStyle400(color: CeColors.titleColor,fontSize: 15.sp),
                      ),
                      Text(
                        '${downCallListElement!.bank}'.toUpperCase(),
                        maxLines: 1,
                        style: TextStyleWrapper.textStyle600(color: CeColors.valueColor,fontSize: 15.sp),
                      ),
                    ],
                  ),

                  SizedBox(
                    height: 6,
                  ),
                  Row(
                    children: [
                      Text(
                        '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardError, 'Error')} :',
                        style: TextStyleWrapper.textStyle400(color: CeColors.titleColor,fontSize: 15.sp),
                      ),
                      Text(
                        '${downCallListElement!.error}'.toUpperCase(),
                        maxLines: 1,
                        style: TextStyleWrapper.textStyle600(color: CeColors.valueColor,fontSize: 15.sp),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
