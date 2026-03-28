import 'package:ceworkflow/app/utils/res/colors.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/custome_slider_cash_indent.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/custome_slider_site_visit.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/filter_task_summary_screen/task_summary_filter_screen.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/home_screen_controller.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:google_fonts/google_fonts.dart';

class AllCashIndentWidget extends ConsumerStatefulWidget {
  const AllCashIndentWidget({super.key});

  @override
  _AllCashIndentWidgetState createState() => _AllCashIndentWidgetState();
}

class _AllCashIndentWidgetState extends ConsumerState<AllCashIndentWidget> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      ref.watch(homeScreenController).textEditingController.text = "";
      ref.watch(homeScreenController).searchByAtmCashIndent("");
      ref.watch(homeScreenController).notifyListeners();
    });
  }

  @override
  Widget build(BuildContext context) {
    final lpc = ref.watch(languageProvider);
    final dashboardScreenLtResponse = lpc.dashboardScreenLtResponse;
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardTotal, 'Total')}: ${ref.watch(homeScreenController).homeScreenResponse?.atmCashIndentList?.length ?? 0}',
                  style: GoogleFonts.lato(
                    textStyle: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: AppColor.blackColor,
                    ),
                  ),
                ),
              ),
              // InkWell(
              //   onTap: () {
              //     Navigator.push(
              //       NavigationService.navigatorKey.currentState!.context,
              //       MaterialPageRoute(
              //           builder: (context) => TaskSummaryFilterScreen()),
              //     );
              //   },
              //   child: Container(
              //     // color: Colors.blue,
              //     child: Padding(
              //       padding:
              //           const EdgeInsets.only(left: 8.0, top: 5, bottom: 5),
              //       child: Text(
              //         '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAssignedAtmsFilter, 'Filter')}',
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
          SizedBox(
            height: 5,
          ),
          ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount:
                  ref.watch(homeScreenController).atmCashIndent?.length ?? 0,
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
          SizedBox(
            height: 20,
          )
        ],
      ),
    );
  }
}
