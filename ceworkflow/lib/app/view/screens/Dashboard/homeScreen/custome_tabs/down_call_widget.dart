import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/dialog_utils.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/custome_slider_down_call.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/ticket_details_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/view_more_task_summary.dart';
import 'package:ceworkflow/app/view/shared/loaders.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/home_screen_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/update_ticket_down_time_controller.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:google_fonts/google_fonts.dart';

import '../../../../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../../../models/telemetry/telemetry_model.dart';

class DownCallWidget extends ConsumerStatefulWidget {
  const DownCallWidget({super.key});

  @override
  _DownCallWidgetState createState() => _DownCallWidgetState();
}

class _DownCallWidgetState extends ConsumerState<DownCallWidget> {
  @override
  Widget build(BuildContext context) {
    final lpc = ref.watch(languageProvider);
    final dashboardScreenLtResponse = lpc.dashboardScreenLtResponse;

    return Container(
      child: ref.watch(homeScreenController).isHomeAPILoaded ? SizedBox(height: 20.h,child: Center(child: SmallCircularLoader(),)) :
      ref.watch(homeScreenController).downTicket.length == 0 ?
          SizedBox(
            height: 10.h,
            child: Center(
              child: Text(
                "No Data Found...",
                style: TextStyleWrapper.textStyle400(color: CeColors.grayColor,fontSize: 15),
              ),
            ),
          )
          : Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const SizedBox(height: 8,),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardNoteSwipeTheTicketToPerformAnAction, 'Note: Swipe Left the ticket to perform an action')}',
              style: TextStyleWrapper.textStyle400(color: CeColors.grayColor,fontSize: 15.sp),
            ),
          ),
          Divider(color: CeColors.borderColor,),
          ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: ref.watch(homeScreenController).downTicket != null
                  ? ref.watch(homeScreenController).downTicket!.length > 5
                      ? 5
                      : ref.watch(homeScreenController).downTicket!.length
                  : 0,
              itemBuilder: (context, index) {
                return GestureDetector(
                    onTap: () async {

                      DialogUtils.showLoader(NavigationService
                          .navigatorKey.currentState!.context);
                      int? tempDT = await ref!
                          .read(updateTicketDownTimeController)
                          .getUpdateTicketDownTime(
                          ref
                              .watch(homeScreenController)
                              .downTicket![index]!
                              .atmId!,
                          ref
                              .watch(homeScreenController)
                              .downTicket![index]!
                              .ticketNumber!);


                      if (tempDT == 1) {
                        Navigator.of(NavigationService
                            .navigatorKey.currentState!.context)
                            .pop();
                        Navigator.push(
                          NavigationService
                              .navigatorKey.currentState!.context,
                          MaterialPageRoute(
                              builder: (context) => TicketDetailsWidgetScreen(
                                  ref.watch(homeScreenController)
                                      .downTicket![index]!
                                      .atmId!,
                                  ref
                                      .watch(homeScreenController)
                                      .downTicket![index]!
                                      .ticketNumber!)),
                        );
                      } else {
                        Navigator.of(NavigationService
                            .navigatorKey.currentState!.context)
                            .pop();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            backgroundColor: Colors.red,
                            content:
                            Text('Something went wrong ,Try again !!!!'),
                          ),
                        );
                      }
                    },
                    child: Container(
                      // color: Colors.yellow,
                      child: CustomSliderWidget(
                        downCallListElement: ref
                            .watch(homeScreenController)
                            .downTicket![index],
                        isEnableSlide: index == 0,
                        ref: ref,
                      ),
                    ),
                  );
              }),
          if (ref.watch(homeScreenController).downTicket != null && ref.watch(homeScreenController).downTicket!.length > 5)
            Center(
              child: TextButton(
                onPressed: () async {
                  ref.read(telemetryServiceController).collectEvent(CollectEvents(
                      screen: "Home Screen",
                      action: "Tapped on View more in down call widget"
                  ));
                  DialogUtils.showLoader(NavigationService
                      .navigatorKey.currentState!.context);

                  await ref.read(homeScreenController).getTaskSummeryFilter(ref: ref);
                  ref.read(homeScreenController).controllerTabView = 0;
                  ref.read(homeScreenController).changeBackgroundStatus(value: false);
                  ref.read(homeScreenController).notifyListeners();
                  Navigator.of(NavigationService
                      .navigatorKey.currentState!.context)
                      .pop();
                  Navigator.push(
                    NavigationService.navigatorKey.currentState!.context,
                    MaterialPageRoute(
                        builder: (context) => ViewMoreTaskSummaryScreen()),
                  ).then((val)
                  {
                    ref.read(homeScreenController).changeBackgroundStatus(value: true);
                    ref.read(homeScreenController).notifyListeners();
                  });
                },
                child: Text(
                  "${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardViewMore, 'View more')}",
                  // style: GoogleFonts.lato(
                  //   textStyle: const TextStyle(
                  //     decoration: TextDecoration.underline,
                  //     decorationColor: Colors.red,
                  //     fontSize: 16,
                  //     fontWeight: AppSize.fw400,
                  //     color: Color(0XFFB1000E),
                  //   ),
                  // ),
                  style: TextStyleWrapper.textStyle400(
                    color: ColorWrapper.redColor,
                    fontSize: 16.sp,

                  ),
                ),
              ),
            )
        ],
      ),
    );
  }
}
