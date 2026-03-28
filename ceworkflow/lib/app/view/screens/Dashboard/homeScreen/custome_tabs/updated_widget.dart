import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/custome_slider_down_call.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/custome_slider_updated.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/view_more_task_summary.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/home_screen_controller.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:google_fonts/google_fonts.dart';

import '../../../../shared/loaders.dart';

class UpdatedWidget extends ConsumerStatefulWidget {
  const UpdatedWidget({super.key});

  @override
  _UpdatedWidgetState createState() => _UpdatedWidgetState();
}

class _UpdatedWidgetState extends ConsumerState<UpdatedWidget> {
  @override
  Widget build(BuildContext context) {
    final lpc = ref.watch(languageProvider);
    final dashboardScreenLtResponse = lpc.dashboardScreenLtResponse;
    return ref.watch(homeScreenController).isHomeAPILoaded ? SizedBox(height: 20.h,child: Center(child: SmallCircularLoader(),)) : ref.watch(homeScreenController).updatedTicket!.length == 0 ?
    SizedBox(
      height: 10.h,
      child: Center(
        child: Text(
          "No Data Found...",
          style: TextStyleWrapper.textStyle400(color: CeColors.grayColor),
        ),
      ),
    ) :
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        const SizedBox(height: 8,),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardNoteSwipeTheTicketToPerformAnAction, 'Note: Swipe Left the ticket to perform an action')}',
            style: TextStyleWrapper.textStyle400(color: CeColors.grayColor,fontSize: 15.sp),
          ),
        ),
        Divider(color: CeColors.borderColor,),
        ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: ref.watch(homeScreenController).updatedTicket != null ? ref.watch(homeScreenController).updatedTicket!.length > 5
                    ? 5
                    : ref.watch(homeScreenController).updatedTicket!.length
                : 0,
            itemBuilder: (context, index) {
              return Container(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    CustomSliderWidget(
                        downCallListElement: ref
                            .watch(homeScreenController)
                            .updatedTicket![index],
                        isEnableSlide: true,
                        ref: ref),
                  ],
                ),
              );
            }),
        ref.watch(homeScreenController).siteVisit == null ? Center(child: const Text("No Data Found")) :
        ref.watch(homeScreenController).updatedTicket!.length > 5 ?
          Center(
            child: TextButton(
              onPressed: () {
                ref.read(homeScreenController).controllerTabView = 2;
                ref.read(homeScreenController).notifyListeners();
                Navigator.push(
                  NavigationService.navigatorKey.currentState!.context,
                  MaterialPageRoute(
                      builder: (context) => ViewMoreTaskSummaryScreen()),
                );
              },
              child: Text(
                "${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardViewMore, 'View more')}",
                style: GoogleFonts.lato(
                  textStyle: const TextStyle(
                    decoration: TextDecoration.underline,
                    decorationColor: Colors.red,
                    fontSize: 16,
                    fontWeight: AppSize.fw400,
                    color: Color(0XFFB1000E),
                  ),
                ),
              ),
            ),
          ) : const SizedBox(),

        SizedBox(height: 1.h,)
      ],
    );
  }
}
