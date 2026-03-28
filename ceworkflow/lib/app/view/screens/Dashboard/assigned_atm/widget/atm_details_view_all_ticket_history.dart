import 'package:ceworkflow/app/models/dashboard_models/ticket_history_response_model.dart';
import 'package:ceworkflow/app/models/language_model/dashboard_screen_translation_model.dart';
import 'package:ceworkflow/app/models/tab_model.dart';
import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/dialog_utils.dart';
import 'package:ceworkflow/app/utils/res/colors.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/assigned_atm/widget/ticket_history.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/assigned_atm/widget/ticket_history_list_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/task_summary_tabs_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/update_ticket_down_call/widget/ticket_details_history.dart';
import 'package:ceworkflow/app/view/shared/app_version_widget.dart';
import 'package:ceworkflow/app/view/shared/card_widget.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/Assigned_Atm_Controllers/assigned_atm_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/home_screen_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/update_ticket_down_time_controller.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../../../models/telemetry/telemetry_model.dart';

class AtmDetailsViewAllTicketHistory extends ConsumerStatefulWidget {
  bool showFilter;
  AtmDetailsViewAllTicketHistory({super.key, required this.showFilter});

  @override
  ConsumerState<AtmDetailsViewAllTicketHistory> createState() => _AtmDetailsViewAllTicketHistoryState();
}

class _AtmDetailsViewAllTicketHistoryState extends ConsumerState<AtmDetailsViewAllTicketHistory> {

  @override
  Widget build(BuildContext context) {
    final lpc = ref.watch(languageProvider);
    final dashboardScreenLtResponse = lpc.dashboardScreenLtResponse;

    return PopScope(
      onPopInvoked: (value) {

        // ref.watch(homeScreenController).searchByDowncall("");
        // ref.watch(homeScreenController).searchBySiteVisit("");
        // ref.watch(homeScreenController).searchBytimeoutTicket("");
        // ref.watch(homeScreenController).searchByupdatedTicket("");
        // ref.watch(homeScreenController).searchByAtmCashIndent("");
        // if (ref.watch(homeScreenController).apiCallStart != true) {
        //   ref.watch(homeScreenController).startApiCalls(ref);
        // }
        // ref.watch(homeScreenController).notifyListeners();
      },
      child: Scaffold(
          appBar: AppBar(
            centerTitle: true,
            leading: GestureDetector(
              onTap: ()
              {
                ref.read(telemetryServiceController).collectEvent(CollectEvents(
                    screen: "ATM History Screen",
                    action: "Taped on Screen Back Button"
                ));
                Navigator.pop(context);
              },
              child: SizedBox(
                  height: 24,
                  width: 24,
                  child: Center(
                    child: SvgPicture.asset("assets/images/back_icon.svg",
                      height: 24,
                      width: 24,),
                  )),
            ),
            title: Text(
              '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAtmHistory, 'ATM Ticket History')}',
                style: TextStyleWrapper.textStyle600(fontSize: 17.sp)
            ),
            bottom: PreferredSize(
                preferredSize: Size.fromHeight(70),
                child: Container(
                  height: 50,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: CeColors.borderColor)),
                  margin: EdgeInsets.symmetric(horizontal: 15,vertical: 10),
                  child: TextFormField(
                    controller: ref.watch(assignedAtmController).searchController,
                    onTap: (){
                      ref.read(telemetryServiceController).collectEvent(CollectEvents(
                          screen: "ATM History Screen",
                          action: "Taped on Search bar"
                      ));
                    },
                    onChanged: (value) {
                      ref.read(telemetryServiceController).collectEvent(CollectEvents(
                          screen: "ATM History Screen",
                          action: "Taped on Search bar with input value $value"
                      ));
                      ref.read(assignedAtmController).searchTicket(value: value);
                     // ref.read(assignedAtmController).notifyListeners();
                      setState(() {});
                    },
                    decoration: InputDecoration(
                      hintText: 'Search by Ticket Number ',
                      border: InputBorder.none,
                      prefixIcon: Icon(
                        Icons.search,
                        size: 20.sp,
                      ),
                      hintStyle: TextStyleWrapper.textStyle400(color: CeColors.grayColor,fontSize: 15.sp)
                    ),
                    // validator: _validateInput,
                  ),
                )
            ),
          ),
          backgroundColor: CeColors.backgroundColor,
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 15),
              child: CardWidget(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Column(
                    children: [
                      SizedBox(height: 10,),

                      TicketHistoryListWidget(
                        showFilter: true,
                        ref: ref,ticketTypeEnum: TicketTypeEnum.allTickets,),

                      SizedBox(height: 10,),
                    ],
                  ),
                ),
              ),
            ),
          )),
    );
  }

}
