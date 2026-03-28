// ignore: unused_import
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/assigned_atm_all_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/custome_tab.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/custome_tab_assigned_atm.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/custome_tabs/all_cash_indent_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/custome_tabs/all_down_call_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/custome_tabs/all_site_visit_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/custome_tabs/all_time_out_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/custome_tabs/all_updated_widget.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/home_screen_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../../../models/telemetry/telemetry_model.dart';

class TaskSummaryTabWidget extends ConsumerStatefulWidget {
  TaskSummaryTabWidget({super.key});

  @override
  ConsumerState<TaskSummaryTabWidget> createState() =>
      _TaskSummaryTabWidgetState();
}

class _TaskSummaryTabWidgetState extends ConsumerState<TaskSummaryTabWidget> {
  @override
  void initState() {
    SystemChannels.textInput.invokeMethod('TextInput.hide');

    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  List<Widget> getTab = [
    AllDownCallWidget(),
    // AllSiteVisitWidget(),
    AllTimeOutWidget(),
    AllUpdateWidget(),
    // AllCashIndentWidget()
  ];

  @override
  Widget build(BuildContext context) {
    final lpc = ref.watch(languageProvider);
    final dashboardScreenLtResponse = lpc.dashboardScreenLtResponse;
    return Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.all(
            Radius.circular(15),
          ),
          color: Colors.white),
      child: Column(
        children: [
          // SizedBox(
          //   height: 10,
          // ),
          TabBar(
              indicatorColor: ColorWrapper.redColorDark,
              labelColor: ColorWrapper.redColorDark,
              unselectedLabelColor: ColorWrapper.greyColorLight,
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              controller: TabController(
                length: 3,
                vsync: Scaffold.of(context),
                initialIndex: ref.watch(homeScreenController).controllerTabView,
              ),
              onTap: (value) {
                debugPrint("item index ${value}");
                ref.read(telemetryServiceController).collectEvent(CollectEvents(
                    screen: "HomeScreen",
                    action: "${ref.read(telemetryServiceController).tabClicked(value: value)}"
                ));
                ref.watch(homeScreenController).textEditingController.text = '';
                ref.watch(homeScreenController).controllerTabView = value;

                if (ref.watch(homeScreenController).apiCallStart != true) {
                  ref.watch(homeScreenController).startApiCalls(ref);
                }
                ref.watch(homeScreenController).notifyListeners();

                setState(() {});
              },
              tabs: [
                CustomeTab(
                  tabName:
                      '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardDownCall, 'Down Call')}',
                  tabCount:
                      '${ref.watch(homeScreenController).downTicket != null ? ref.watch(homeScreenController).downTicket!.length : 0}',
                ),
                // CustomeTab(
                //   tabName:
                //       '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardSiteVisit, 'Site Visit')}',
                //   tabCount:
                //       '${ref.watch(homeScreenController).siteVisit != null ? ref.watch(homeScreenController).siteVisit!.length : 0}',
                // ),
                CustomeTab(
                  tabName:
                      '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardTimeOut, 'Time Out')}',
                  tabCount:
                      '${ref.watch(homeScreenController).timeoutTicket != null ? ref.watch(homeScreenController).timeoutTicket!.length : 0}',
                ),
                CustomeTab(
                  tabName:
                      '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardUpdate, 'Updated')}',
                  tabCount:
                      '${ref.watch(homeScreenController).updatedTicket != null ? ref.watch(homeScreenController).updatedTicket!.length : 0}',
                ),
                // CustomeTab(
                //   tabName:
                //       '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardCashIndentListCashIndent, 'Cash Indent')}',
                //   tabCount:
                //       '${ref.watch(homeScreenController).atmCashIndent != null ? ref.watch(homeScreenController).atmCashIndent!.length : 0}',
                // ),
              ]),

          SizedBox(
            height: 15,
          ),

          Expanded(
            child: Container(
                child:
                    getTab[ref.watch(homeScreenController).controllerTabView]),
          )

          // getTab[_controller.index]
        ],
      ),
    );
  }
}
