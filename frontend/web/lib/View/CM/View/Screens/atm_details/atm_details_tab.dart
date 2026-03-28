import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:ops360/Data/Remote/Network/retrofit/api_calls.dart';
import 'package:ops360/Utils/Constants/colors.dart';
import 'package:ops360/View/CM/View/Screens/atm_details/site_details_screen/site_details_screen.dart';
import 'package:ops360/View/CM/riverpod_controllers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AtMDetailsTab extends ConsumerStatefulWidget {
  const AtMDetailsTab({super.key});

  @override
  ConsumerState<AtMDetailsTab> createState() => _AtMDetailsTabState();
}

class _AtMDetailsTabState extends ConsumerState<AtMDetailsTab>
    with TickerProviderStateMixin {
  bool showProgress = true;
  late TabController tabController;
  var tabsNameList = [
    'Site Details',

    /*'Customer Details',
    'Project Details',
    'Machine Details',
    'Asset Details',
    'Configuration Details',
    'Connection & Network Details',
    'Sourcing Details',*/
  ];

  final List<Widget> tabList = [
    const SiteDetailsScreen(),
    /*const SiteDetailsScreen(),
    const SiteDetailsScreen(),
    const SiteDetailsScreen(),
    const SiteDetailsScreen(),
    const SiteDetailsScreen(),
    const SiteDetailsScreen(),
    const SiteDetailsScreen(),*/
  ];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    tabController = TabController(
      initialIndex: 0,
      length: tabsNameList.length,
      vsync: this,
    );

    siteDetailsApiCall();
  }

  siteDetailsApiCall() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    /* setState(() {*/
    String atmId = prefs.getString("atmId") ?? "";
    final siteData = await CEsATMSiteDetails.apiCall(atmId: atmId ?? "");

    if (siteData == null) {
      Fluttertoast.showToast(msg: 'Something went wrong');
      return;
    }
    //late String title; siteDetailsData = jsonDecode(siteData);
    //print("sNumber${siteDetailsData['serialNo']}");
    ref.watch(ceAtmDetailsSiteVisitController).dashboardCMSynopsisDetails =
        siteData;
    ref.watch(ceAtmDetailsSiteVisitController).notifyListeners();

    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        showProgress = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 400,
      child: Card(
        color: Colors.white,
        elevation: 8,
        shadowColor: Colors.grey[400]!,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6),
        ),
        child: Column(
          children: [
            DefaultTabController(
              length: tabsNameList.length,
              child: TabBar(
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                labelColor: AppColor.redColor,
                //unselectedLabelStyle:TextStyle(color: Colors.black),
                automaticIndicatorColorAdjustment: true,
                //labelStyle: TextStyle(color: Colors.black),
                //enableFeedback: true,
                //isScrollable: true,

                controller: tabController,
                indicatorColor: Colors.red, // Customize underline color
                tabs: tabsNameList
                    .map(
                      (String tab) => Tab(
                        text: tab,
                      ),
                    )
                    .toList(),
              ),
            ),
            Expanded(
              child: TabBarView(
                controller: tabController,
                children: tabList,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
