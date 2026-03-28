import 'dart:ui';

import 'package:ceworkflow/app/models/dashboard_models/home_screen_response_model.dart';
import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/custome_tab.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/custome_tabs/cash_indent_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/custome_tabs/down_call_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/custome_tabs/site_visit_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/custome_tabs/timeout_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/custome_tabs/updated_widget.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/home_screen_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../../../models/telemetry/telemetry_model.dart';

class TaskSummeryWidget extends ConsumerStatefulWidget {
  List<DownCallListElement>? downTicketResponse;
  List<DownCallListElement>? timeoutResponse;
  List<DownCallListElement>? updatedResponse;

  TaskSummeryWidget(
      {super.key,
      this.downTicketResponse,
      this.timeoutResponse,
      this.updatedResponse});

  @override
  ConsumerState<TaskSummeryWidget> createState() => _TaskSummeryWidgetState();
}

class _TaskSummeryWidgetState extends ConsumerState<TaskSummeryWidget> {
  @override
  void initState() {
    super.initState();
    // WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
    //   ref.read(homeScreenController).controllerTabView = 0;
    //   ref.read(homeScreenController).notifyListeners();
    // });
  }

  @override
  void dispose() {
    super.dispose();
  }

  List<Widget> getTab = [
    DownCallWidget(),
    // SiteVisitWidget(),
    TimeoutWidget(),
    UpdatedWidget(),
    // CashIndentWidget(),
  ];

  @override
  Widget build(BuildContext context) {
    final dashboardScreenLtResponse = ref.watch(languageProvider).dashboardScreenLtResponse;

    return IgnorePointer(
      ignoring: ref.watch(homeScreenController).isRefreshPage,
      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.all(
              Radius.circular(10),
            ),
            border: Border.all(color: CeColors.borderColor),
            color: CeColors.cardColor
        ),
        child: ImageFiltered(
          imageFilter: ImageFilter.blur(sigmaX: ref.watch(homeScreenController).isRefreshPage ? 0.5 : -1.0, sigmaY: ref.watch(homeScreenController).isRefreshPage ? 0.5 : -1.0),
          child: Column(
            children: [
              SizedBox(height: 8,),
              SizedBox(
                height: 30,
                child: TabBar(
                    isScrollable: true,
                    tabAlignment: TabAlignment.start,
                    indicatorColor: Color(0XFFB1000E),
                    labelColor: Color(0XFFB1000E),
                    unselectedLabelColor: Color(0XFF4D4D4D),
                    controller: TabController(
                      length: 3,
                      vsync: Scaffold.of(context),
                      initialIndex: ref.watch(homeScreenController).controllerTabHome,
                    ),
                    onTap: (value) {

                      debugPrint("item clicked ${value}");
                      ref.read(telemetryServiceController).collectEvent(CollectEvents(
                          screen: "HomeScreen",
                          action: ref.watch(telemetryServiceController).tabClicked(value: value)
                      ));
                      ref.watch(homeScreenController).controllerTabHome = value;
                      ref.watch(homeScreenController).notifyListeners();
                      setState(() {});
                    },
                    padding: EdgeInsets.zero,
                    indicatorSize: TabBarIndicatorSize.label,
                    indicatorWeight: 0.1,
                    indicatorPadding: EdgeInsets.zero,
                    tabs: [
                      CustomeTab(
                        tabName: '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardDownCall, 'Down Call')}',
                        tabCount: '${ref.watch(homeScreenController).downTicket != null ? ref.watch(homeScreenController).downTicket!.length : 0}',
                      ),
                      // CustomeTab(
                      //   tabName:
                      //       '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardSiteVisit, 'Site Visit')}',
                      //   tabCount:
                      //       '${ref.watch(homeScreenController).siteVisit != null ? ref.watch(homeScreenController).siteVisit!.length : 0}',
                      // ),
                      CustomeTab(
                        tabName:
                            '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardTimeOut, 'Time Out')}',
                        tabCount:
                            '${ref.watch(homeScreenController).timeoutTicket != null ? ref.watch(homeScreenController).timeoutTicket!.length : 0}',
                      ),
                      CustomeTab(
                        tabName:
                            '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardUpdate, 'Updated')}',
                        tabCount:
                            '${ref.watch(homeScreenController).updatedTicket != null ? ref.watch(homeScreenController).updatedTicket!.length : 0}',
                      ),
                      // CustomeTab(
                      //   tabName:
                      //       '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardCashIndentListCashIndent, 'Cash Indent')}',
                      //   tabCount:
                      //       '${ref.watch(homeScreenController).atmCashIndent != null ? ref.watch(homeScreenController).atmCashIndent!.length : 0}',
                      // ),
                    ]),
              ),
              getTab[ref.watch(homeScreenController).controllerTabHome]
            ],
          ),
        ),
      ),
    );
  }

  String getDashLang(dashboardScreenLtResponse, dyStr, stStr) {
    return "${dashboardScreenLtResponse != null ? dyStr ?? stStr : stStr}";
  }
}
