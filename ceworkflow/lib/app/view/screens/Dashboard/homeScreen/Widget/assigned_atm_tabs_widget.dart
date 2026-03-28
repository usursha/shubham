import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/assigned_atm_all_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/assigned_atm_transaction_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/assigned_atm_uptime_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/custome_tab_assigned_atm.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../../../models/telemetry/telemetry_model.dart';

class AssignedAtmTabWidget extends ConsumerStatefulWidget {
  int tabIndex = 0;
  AssignedAtmTabWidget({super.key, required this.tabIndex});

  @override
  ConsumerState<AssignedAtmTabWidget> createState() =>
      _AssignedAtmTabWidgetState();
}

class _AssignedAtmTabWidgetState extends ConsumerState<AssignedAtmTabWidget> {
  late TabController _controller;
  List<Widget> getTab = [];
  @override
  void initState() {
    _controller =
        TabController(length: 3, vsync: Scaffold.of(context), initialIndex: widget.tabIndex);
    SystemChannels.textInput.invokeMethod('TextInput.hide');

    getTab = [
      AssignedAtmAllWidget(0),
      AssignedAtmUptimeWidget(1),
      AssignedAtmTransactionWidget(2),
    ];

    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // List<Widget> getTab = [
  //   AssignedAtmAllWidget(),
  //   AssignedAtmAllWidget(),
  //   AssignedAtmAllWidget()
  // ];

  @override
  Widget build(BuildContext context) {
    final lpc = ref.watch(languageProvider);
    final dashboardScreenLtResponse = lpc.dashboardScreenLtResponse;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(
          Radius.circular(15),
        ),
        color: Colors.white,
      ),
      child: Column(
        children: [
          SizedBox(
            height: 10,
          ),
          SizedBox(
            height: 30,
            child: TabBar(
                indicatorPadding: EdgeInsets.zero,
                padding: EdgeInsets.zero,
                labelPadding: EdgeInsets.zero,
                indicatorColor: Color(0XFFB1000E),
                labelColor: Color(0XFFB1000E),
                unselectedLabelColor: Color(0XFF4D4D4D),
                onTap: (value) {
                  ref.read(telemetryServiceController).collectEvent(CollectEvents(
                      screen: "Assigned Atms Sampatti Screen",
                      action: ref.watch(telemetryServiceController).assignedAtmsTransactionTabClicked(value: value)
                  ));
                  setState(() {});
                },
                controller: _controller,
                tabs: [
                  CustomeTabAssignedAtm(
                    tabName:
                        '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAssignedAtmsAll, 'All')}',
                  ),
                  CustomeTabAssignedAtm(
                    tabName:
                        '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAssignedAtmUptimeTrend!.split(' ')[0], 'UpTime')}',
                  ),
                  CustomeTabAssignedAtm(
                    tabName:
                        '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAssignedAtmTransactionTrend!.split(' ')[0], 'Transaction')}',
                  ),
                ]),
          ),
          SizedBox(
            height: 20,
          ),
          Expanded(
            child: Container(child: getTab[_controller.index]),
          )
        ],
      ),
    );
  }
}
