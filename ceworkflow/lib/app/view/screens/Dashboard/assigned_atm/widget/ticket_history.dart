import 'package:ceworkflow/app/models/dashboard_models/assigned_atm_details_model.dart';
import 'package:ceworkflow/app/models/dashboard_models/ticket_history_response_model.dart';
import 'package:ceworkflow/app/models/language_model/dashboard_screen_translation_model.dart';
import 'package:ceworkflow/app/models/tab_model.dart';
import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/dialog_utils.dart';
import 'package:ceworkflow/app/utils/res/colors.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/assigned_atm/widget/atm_details_view_all_ticket_history.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/assigned_atm/widget/ticket_history_list_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/update_ticket_down_call/widget/ticket_details_history.dart';
import 'package:ceworkflow/app/view/shared/card_widget.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/Assigned_Atm_Controllers/assigned_atm_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/update_ticket_down_time_controller.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../../../models/telemetry/telemetry_model.dart';

class TicketHistoryScreen extends ConsumerStatefulWidget {
  List<TicketHistory>? ticketHistory;
  TicketHistoryScreen({super.key, this.ticketHistory,});

  @override
  ConsumerState<TicketHistoryScreen> createState() => _TicketHistoryState();
}


class _TicketHistoryState extends ConsumerState<TicketHistoryScreen> {

  @override
  Widget build(BuildContext context) {
    final lpc = ref.watch(languageProvider);
    final dashboardScreenLtResponse = lpc.dashboardScreenLtResponse;
    return  CardWidget(
        child: Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.all(
                Radius.circular(15),
              ),
              color: Colors.white),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              children: [
                SizedBox(height: 10,),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'ATM Ticket History',
                        style: TextStyleWrapper.textStyle600(fontSize: 17.sp)
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        ref.read(telemetryServiceController).collectEvent(CollectEvents(
                            screen: "ATM Details Screen",
                            action: "Taped on View All Under Atm Ticket History."
                        ));
                        ref.read(assignedAtmController).searchController.text = "";
                        ref.read(assignedAtmController).notifyListeners();
                        Navigator.push(
                          NavigationService.navigatorKey.currentState!.context,
                          MaterialPageRoute(
                              builder: (context) => AtmDetailsViewAllTicketHistory(showFilter: true,)),
                        ).then((value){
                          ref.read(assignedAtmController).filterTabList = ref.read(assignedAtmController).selectedTabList;
                          ref.read(assignedAtmController).notifyListeners();
                        });
                      },
                      child: Container(
                        // color: Colors.blue,
                        child: Padding(
                          padding: const EdgeInsets.only(
                              left: 8.0, top: 5, bottom: 5),
                          child: Text(
                            'View All',
                            style: TextStyle(
                              fontSize: 15.sp,
                              decoration: TextDecoration.underline,
                              decorationColor: Color(0XFFFF0026),
                              height: 2,
                              fontWeight: FontWeight.w600,
                              color: CeColors.redColor,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                TicketHistoryListWidget(
                  showFilter: false,
                  ref: ref,
                  ticketTypeEnum: TicketTypeEnum.atmDetails,
                ),
              ],
            ),
          ),
        ));
  }


}
