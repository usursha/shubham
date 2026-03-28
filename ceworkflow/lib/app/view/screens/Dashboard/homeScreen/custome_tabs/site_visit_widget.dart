import 'package:ceworkflow/app/models/dashboard_models/home_screen_response_model.dart';
import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/custome_slider_site_visit.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/view_more_task_summary.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/home_screen_controller.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:google_fonts/google_fonts.dart';

class SiteVisitWidget extends ConsumerStatefulWidget {
  const SiteVisitWidget({super.key});

  @override
  _SiteVisitWidgetState createState() => _SiteVisitWidgetState();
}

class _SiteVisitWidgetState extends ConsumerState<SiteVisitWidget> {
  @override
  Widget build(BuildContext context) {
    final dashboardScreenLtResponse =
        ref.watch(languageProvider).dashboardScreenLtResponse;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        // Padding(
        //   padding: const EdgeInsets.only(left: 20),
        //   child: Text(
        //     '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardNoteSwipeTheTicketToPerformAnAction, 'Note: Swipe Left the ticket to perform an action')}',
        //     style: GoogleFonts.lato(
        //       textStyle: const TextStyle(
        //         fontSize: 13,
        //         fontWeight: AppSize.fw400,
        //         color: Color(0XFF737373),
        //       ),
        //     ),
        //   ),
        // ),
        SizedBox(
          height: 5,
        ),
        ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: ref.watch(homeScreenController).siteVisit != null
                ? ref.watch(homeScreenController).siteVisit!.length > 5
                    ? 5
                    : ref.watch(homeScreenController).siteVisit!.length
                : 0,
            itemBuilder: (context, index) {
              return Container(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    AbsorbPointer(
                      absorbing: true,
                      child: CustomeSliderSiteVisitWidget(
                          downCallListElement: ref
                              .watch(homeScreenController)
                              .siteVisit![index]),
                    ),
                    Divider()
                  ],
                ),
              );
            }),
        ref.watch(homeScreenController).siteVisit == null ? Center(child: const Text("No Data Found")) :
        ref.watch(homeScreenController).siteVisit!.length > 5 ?
          Center(
            child: TextButton(
              onPressed: () {
                ref.read(homeScreenController).controllerTabView = 1;
                ref.read(homeScreenController).notifyListeners();

                Navigator.push(
                  NavigationService.navigatorKey.currentState!.context,
                  MaterialPageRoute(
                      builder: (context) => ViewMoreTaskSummaryScreen()),
                );
              },
              child: Text(
                "${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardViewMore, 'View more')}",
                style: TextStyleWrapper.textStyle400(color: CeColors.titleColor,fontSize: 15.sp),
              ),
            ),
          ) : const SizedBox()
      ],
    );
  }

  String getDashLang(dashboardScreenLtResponse, dyStr, stStr) {
    return "${dashboardScreenLtResponse != null ? dyStr ?? stStr : stStr}";
  }
}
