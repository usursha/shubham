import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:ops360/Common_Widgets/bottom.dart';
import 'package:ops360/Utils/sidebar_stack_container/sidebar_stack_container.dart';
import 'package:ops360/View/CM/Controllers/side_bar_controller.dart';
import 'package:ops360/View/CM/View/Screens/CE_Details/ce_details_screen.dart';
import 'package:ops360/View/CM/View/Screens/Home/home.dart';
import 'package:ops360/View/CM/View/Screens/Index_Of_Ce/index_of_temporarily_mapped_ce_screen.dart';
import 'package:ops360/View/CM/View/Screens/Index_Of_Ce/initiate_ce_mapping_screen.dart';
import 'package:ops360/View/CM/View/Screens/Index_Of_Ce/initiate_temporarily_ce_mapping_screen.dart';
import 'package:ops360/View/CM/View/Screens/Tickets/ticket_screen.dart';
import 'package:ops360/app/feature/atm_details/presentation/presentation/atm_details_screen_new.dart';
import 'package:ops360/app/feature/ce_mapping/presentation/pages/ce_mapping_screen.dart';
import 'package:ops360/app/feature/leader_board/presentation/pages/leader_board.dart';
import 'package:ops360/app/feature/my_scorecard/presentation/pages/my_scorecard.dart';
import 'package:ops360/app/feature/team_leaderboard/presentation/pages/team_leaderboard.dart';
import 'package:ops360/app/feature/user_bulk_upload/presentation/pages/bulk_upload.dart';

import '../../Data/Remote/Network/retrofit/api_calls.dart';
import 'View/Screens/atm_details/atm_details_screen.dart';
import 'View/Screens/reports/reports_screen.dart';
import 'View/Screens/view_raised_tickets/view_raised_tickets_screen.dart';
import 'riverpod_controllers.dart';

class CMDashboardScreen extends ConsumerStatefulWidget {
  static const String route = '/cm_dashboard';

  const CMDashboardScreen({super.key});

  @override
  _CMDashboardScreenState createState() => _CMDashboardScreenState();
}

class _CMDashboardScreenState extends ConsumerState<CMDashboardScreen> {
  // Create an instance of DateTimeFormatter

  @override
  void initState() {
    // getDashBoardDetails();
    // getCMSynopsisData();
    print("Init Call");
    super.initState();
  }

  List<Widget> customeWidget = [
    // if (kDebugMode) IndexOfAtmNewScreen() else Home(), //0
    if (kDebugMode) AtmDetailsScreenNew(atmId: "NPB00611", nameOfCE: "vishwanath.waghekar") else Home(), //0
    // if (kDebugMode) TeamLeaderboard() else Home(), //0
    // IndexOfAtmScreen(), //1
    const InitiateCeMappingScreen(), //2
    const InitiateTemporarilyCeMappingScreen(), //3
    const IndexOfTemporarilyMappedCeScreen(), // 4
    const CeMappingScreen(), //5
    TicketScreen(), //6
    const ReportsScreen(), //7
    const BulkUpload(), //8
    const Center(child: Text("Under Development 9")), //9
    const Center(child: Text("Under Development 10")), // 10
    ViewRaisedTicketsScreen(), //11
    const AtmDetailsScreen(), //12
    const SizedBox(), //13
    const SizedBox(), //14
    CeDetailsScreen(), //15
    const LeaderBoard(), //17
    TeamLeaderboard(), //16
    MyScorecard(), //18
    const SizedBox(), //19
    const SizedBox(), //20
    const SizedBox(), //21
    const SizedBox(), //22
    const SizedBox(), //23
    const SizedBox(), //24
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF2F2F2),
      bottomNavigationBar: const BottomWidget(),
      body: SidebarStackContainer(
        child: customeWidget[ref.watch(sideBarController).openIndex],
      ),
    );
  }

  getDashBoardDetails() async {
    //Fetching Dashboard data
    final dashBoardDetails = await GetDashBoardData.apiCall();
    if (dashBoardDetails == null) {
      Fluttertoast.showToast(msg: 'Something went wrong');
      return;
    }
    print("dashBoardDetails $dashBoardDetails");
    ref.read(dashboardDetailsController).DashboardDetails = dashBoardDetails;
    ref.read(dashboardDetailsController).notifyListeners();

    final dashBoardRaisedTicketCount = await CmDashBoardCount.apiCall();
    if (dashBoardRaisedTicketCount == null) {
      Fluttertoast.showToast(msg: 'Something went wrong');
      // log('dashBoardRaisedTicketCount --------------> $dashBoardRaisedTicketCount\n');
      return;
    }

    // log('dashBoardRaisedTicketCount --------------> $dashBoardRaisedTicketCount');
    ref.watch(dashboardRaisedTicketCountController).dashboardRaisedTicketCounts = dashBoardRaisedTicketCount;
    ref.watch(dashboardRaisedTicketCountController).notifyListeners();

    getCMSynopsisData();
  }

  getCMSynopsisData() async {
    final getCmSynopsisDetails = await GetDashBoardData.getCmSynopsisDetailsApiCall();
    if (getCmSynopsisDetails == null) {
      Fluttertoast.showToast(msg: 'Something went wrong');
      return;
    }

    ref.watch(dashboardCMSynController).dashboardCMSynopsisDetails = getCmSynopsisDetails;
    ref.watch(dashboardCMSynController).isLoader = false;
    ref.watch(dashboardCMSynController).notifyListeners();
  }
}
