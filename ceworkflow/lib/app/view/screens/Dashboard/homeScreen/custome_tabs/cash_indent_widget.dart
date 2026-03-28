import 'package:ceworkflow/app/models/dashboard_models/home_screen_response_model.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/custome_slider_cash_indent.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/custome_slider_site_visit.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/view_more_task_summary.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/home_screen_controller.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:google_fonts/google_fonts.dart';

class CashIndentWidget extends ConsumerStatefulWidget {
  const CashIndentWidget({super.key});

  @override
  _CashIndentWidgetState createState() => _CashIndentWidgetState();
}

class _CashIndentWidgetState extends ConsumerState<CashIndentWidget> {
  @override
  Widget build(BuildContext context) {
    final dashboardScreenLtResponse =
        ref.watch(languageProvider).dashboardScreenLtResponse;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 20),
          child: Text(
            '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardNoteSwipeTheTicketToPerformAnAction, 'Note: Swipe Left the ticket to perform an action')}',
            style: GoogleFonts.lato(
              textStyle: const TextStyle(
                fontSize: 13,
                fontWeight: AppSize.fw400,
                color: Color(0XFF737373),
              ),
            ),
          ),
        ),
        SizedBox(
          height: 5,
        ),
        ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: ref.watch(homeScreenController).atmCashIndent != null
                ? ref.watch(homeScreenController).atmCashIndent!.length > 5
                    ? 5
                    : ref.watch(homeScreenController).atmCashIndent!.length
                : 0,
            itemBuilder: (context, index) {
              return Container(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    CustomeSliderCashIndentWidget(
                        downCallListElement: ref
                            .watch(homeScreenController)
                            .atmCashIndent![index]),
                    Divider()
                  ],
                ),
              );
            }),
        ref.watch(homeScreenController).siteVisit == null ? Center(child: const Text("No Data Found")) :
        ref.watch(homeScreenController).atmCashIndent!.length > 5 ?
          Center(
            child: TextButton(
              onPressed: () {
                ref.read(homeScreenController).controllerTabView = 4;
                ref.read(homeScreenController).notifyListeners();

                Navigator.push(
                  NavigationService.navigatorKey.currentState!.context,
                  MaterialPageRoute(
                      builder: (context) => ViewMoreTaskSummaryScreen()),
                );
              },
              child: Text(
                "${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardViewMore, 'View more')}",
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
          ) : const SizedBox()
      ],
    );
  }

  String getDashLang(dashboardScreenLtResponse, dyStr, stStr) {
    return "${dashboardScreenLtResponse != null ? dyStr ?? stStr : stStr}";
  }
}
