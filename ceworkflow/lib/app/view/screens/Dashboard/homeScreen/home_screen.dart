import 'dart:async';

import 'package:ceworkflow/Controllers/telemetry/telemetry_controller.dart';
import 'package:ceworkflow/app/data/local/shared_preference.dart';
import 'package:ceworkflow/app/models/telemetry/telemetry_model.dart';
import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/dialog_utils.dart';
import 'package:ceworkflow/app/utils/environment.dart';
import 'package:ceworkflow/app/utils/res/colors.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/utils/utils.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/current_uptime_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/machines_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/task_summary_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/transaction_target_mtd_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/uptimte_target_mtd_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/custome_tabs/target_mtd_assigned_atm_screen.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/profile/widget/notification.dart';
import 'package:ceworkflow/app/view/screens/SplashScreen/app_no_internet.dart';
import 'package:ceworkflow/app/view/screens/SplashScreen/no_internet_widget.dart';
import 'package:ceworkflow/app/view/shared/app_version_widget.dart';
import 'package:ceworkflow/app/view/shared/loaders.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/Profile_Controllers/profile_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/home_screen_controller.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:ceworkflow/packages/login_toolkit/controllers/init_controller.dart';
import 'package:ceworkflow/packages/sampati/controller/targeted_mtd_card_controller.dart';
import 'package:ceworkflow/packages/sampati/controller/token_sampati_controller.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/user_preferences/user_preferences.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_indicator/loading_indicator.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  String name = '';
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      String? name = await SharedPrefUtils.getString('username');
      if (FlavorConfig.isProduction()) {
        await ref
            .watch(homeScreenController)
            .fetchLoginProdData(name ?? '', ref);
      } else {
        await TokenSampatiController().fetchLoginData(name ?? '');
      }

      await ref.watch(homeScreenController).getHomeScreen(ref);
      //await ref.watch(homeScreenController).getAllMachines(ref, name ?? "");
      ref.watch(homeScreenController).startWIPWorkModeApiCalls(ref: ref);
      // await ref.watch(homeScreenController).getCurrentLocation();
      // ref.watch(homeScreenController).getTravelStatus(ref);
      debugPrint("sampatti name${name}");
      ref
          .read(targetedMtdCardSampatiController)
          .getSampatiDashboard(name ?? ''); // kundan.kumar

      // ref
      //     .read(targetedMtdCardSampatiController)
      //     .getSampatiDashboard(name ?? ''); // kundan.kumar

      await ref.read(initController).checkInternet();
      ref.watch(homeScreenController).startApiCalls(ref);
    });
    getName();
  }

  getName() async {
    name = await SharedPrefUtils.getString('firstName') ?? '';
    isLoading = false;

    setState(() {});
  }

  @override
  void dispose() {
    // _timer?.cancel();
    // cancelTimer();
    container.read(homeScreenController).stopTimer();
    super.dispose();
  }

  cancelTimer() {
    if (context.mounted) {
      ref.read(homeScreenController).stopTimer();
    }
  }

  RefreshController _refreshController =
      RefreshController(initialRefresh: false);

  void _onRefresh() async {
    await ref.watch(homeScreenController).getHomeScreen(ref);
    _refreshController.refreshCompleted();
  }

  @override
  Widget build(BuildContext context) {
    final dashboardScreenLtResponse =
        ref.watch(languageProvider).dashboardScreenLtResponse;
    bool isNetworkAvailable = ref.read(initController).isNetworkAvailable;
    return Scaffold(
      backgroundColor: CeColors.backgroundColor,
      body: !isNetworkAvailable
          ? NoInternetWidget(
          ref: ref,
          onRefresh: () async {
              await ref.read(initController).checkInternet();
              setState(() {});
            })
          : SingleChildScrollView(
              child: SafeArea(
                  child: Column(
                children: [
                  ref.watch(homeScreenController).isRefreshPage
                      ? LinearProgressIndicator(
                          color: CeColors.redColor,
                          minHeight: 3,
                        )
                      : SizedBox(),
                  SizedBox(
                    height: 7,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Wrap(
                                    children: [
                                      Text('Hi, ',
                                          style: TextStyleWrapper.textStyle400(
                                              fontSize: 18.sp,
                                              color: CeColors.grayColor)),
                                      Text(name.toTitleCase(),
                                          style: TextStyleWrapper.textStyle400(
                                              fontSize: 18.sp,
                                              color: CeColors.color2D2D2D)),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            ref.watch(homeScreenController).isTravelAPILoaded
                                ? InkWell(
                                  onTap:() {
                                    ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                        screen: "HomeScreen",
                                        action: "Taped on travel status loader"
                                    ));
                                  },
                                  child: Container(
                                      width: 100,
                                      height: 60,
                                      child: Center(child: SmallCircularLoader())),
                                )
                                : InkWell(
                                  onTap: (){
                                    ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                        screen: "HomeScreen",
                                        action: "Taped on travel status"
                                    ));
                                  },
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(
                                          10.0), // Uniform radius
                                      color: ref
                                                  .watch(homeScreenController)
                                                  .travelStatusResponse !=
                                              null
                                          ? Color(int.parse(
                                              "${ref.watch(homeScreenController).travelStatusResponse!.colorCodeHex ?? ''}"))
                                          : Colors.transparent,
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        Text(
                                            '${ref.watch(homeScreenController).travelStatusResponse != null ? ref.watch(homeScreenController).travelStatusResponse!.message : ''}',
                                            style: TextStyleWrapper.textStyle400(
                                                fontSize: 14.sp,
                                                color: ref.watch(homeScreenController).travelStatusResponse != null
                                                    ? Color(int.parse("${ref.watch(homeScreenController).travelStatusResponse!.textColourHex ?? ''}"))
                                                    : AppColor.whiteColor)),

                                        // ref.watch(homeScreenController).travelStatusResponse == null || ref.watch(homeScreenController).travelStatusResponse!.ticketNumber == null || ref.watch(homeScreenController).travelStatusResponse!.ticketNumber!.isEmpty ? SizedBox() :
                                        // Text('${ref.watch(homeScreenController).travelStatusResponse != null ? ref.watch(homeScreenController).travelStatusResponse!.ticketNumber : ''}',
                                        //             style: TextStyleWrapper.textStyle400(fontSize: 14.sp, color: ref.watch(homeScreenController).travelStatusResponse != null
                                        //                     ? Color(int.parse("${ref.watch(homeScreenController).travelStatusResponse!.textColourHex ?? ''}"))
                                        //                     : AppColor.whiteColor)),
                                        //
                                        // ref.watch(homeScreenController).travelStatusResponse == null || ref.watch(homeScreenController).travelStatusResponse!.atmId == null || ref.watch(homeScreenController).travelStatusResponse!.atmId!.isEmpty ? SizedBox() :
                                        // Text(
                                        //   '${ref.watch(homeScreenController).travelStatusResponse != null ? ref.watch(homeScreenController).travelStatusResponse!.atmId : ''}',
                                        //   style: TextStyleWrapper.textStyle400(fontSize: 14.sp, color: ref.watch(homeScreenController).travelStatusResponse != null
                                        //                         ? Color(int.parse("${ref.watch(homeScreenController).travelStatusResponse!.textColourHex ?? ''}"))
                                        //                         : AppColor.whiteColor)),
                                      ],
                                    ),
                                  ),
                                ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8),
                              child: SvgPicture.asset(
                                  "assets/images/vertical_divider.svg"),
                            ),
                            InkWell(
                                onTap: () async {
                                  ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                    screen: "HomeScreen",
                                    action: "Notification button clicked"
                                  ));
                                  DialogUtils.showLoader(NavigationService
                                      .navigatorKey.currentState!.context);

                                  await ref
                                      .read(profileController)
                                      .getManualTickets();

                                  Navigator.of(NavigationService
                                          .navigatorKey.currentState!.context)
                                      .pop();

                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => NotificationScreen(
                                        showBack: true,
                                      ),
                                    ),
                                  );
                                },
                                child: SvgPicture.asset(
                                  'assets/images/bell_icon.svg',
                                ))
                          ],
                        ),
                        SizedBox(
                          height: 15,
                        ),
                        Column(
                          children: [
                            Row(
                              children: [
                                CurrentUpTimeWidget(),
                                SizedBox(width: 16),
                                MachinesWidget()
                              ],
                            ),
                            SizedBox(
                              height: 16,
                            ),
                            Column(
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardTargetMtd, 'Target (MTD)')}    '
                                          .toUpperCase(),
                                      style: TextStyleWrapper.textStyle600(
                                          color: CeColors.grayColor,
                                          fontSize: 15.sp),
                                    ),
                                    Text(
                                      'Last Txn Updated:  ${ref.watch(targetedMtdCardSampatiController).lastUpdatedBankDate}',
                                      style: TextStyleWrapper.textStyle600(
                                          color: CeColors.grayColor,
                                          fontSize: 15.sp),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 5,
                                ),

                                Container(
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(10),
                                      ),
                                      border: Border.all(
                                          color: CeColors.borderColor),
                                      color: CeColors.redColor),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: (ref
                                                        .watch(
                                                            targetedMtdCardSampatiController)
                                                        .dashboardSampatiResponse !=
                                                    null &&
                                                ref
                                                        .watch(
                                                            targetedMtdCardSampatiController)
                                                        .dashboardSampatiResponse!
                                                        .data !=
                                                    null)
                                            ? Row(
                                                children: [
                                                  Expanded(
                                                    child: Container(
                                                      decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius.only(
                                                                  topLeft: Radius
                                                                      .circular(
                                                                          8),
                                                                  bottomLeft: Radius
                                                                      .circular(
                                                                          8)),
                                                          color: Colors.white),
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .all(8.0),
                                                        child: Column(
                                                          children: [
                                                            Row(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Flexible(
                                                                  child:
                                                                      UptimeTargetMtdWidget(),
                                                                  flex: 1,
                                                                ),
                                                                Flexible(
                                                                  child:
                                                                      TransactionTargetMtdWidget(),
                                                                  flex: 1,
                                                                ),
                                                              ],
                                                            ),
                                                            Divider(),
                                                            Row(
                                                              children: [
                                                                Expanded(
                                                                  child: Row(
                                                                    children: [
                                                                      SvgPicture.asset((ref.watch(targetedMtdCardSampatiController).dashboardSampatiResponse?.data?.trend?.uptimeTrend?.toInt() ?? 0) >=
                                                                              0
                                                                          ? "assets/images/trend_up.svg"
                                                                          : "assets/images/trend_down.svg"),
                                                                      SizedBox(
                                                                        width:
                                                                            3,
                                                                      ),
                                                                      Text(
                                                                          '${ref.watch(targetedMtdCardSampatiController).dashboardSampatiResponse?.data?.trend?.uptimeTrend?.toInt() ?? '0'}%',
                                                                          style: TextStyleWrapper.textStyle600(
                                                                              color: (ref.watch(targetedMtdCardSampatiController).dashboardSampatiResponse?.data?.trend?.uptimeTrend?.toInt() ?? 0) >= 0 ? Color(0XFF38B695) : Color(0XFFFF0026),
                                                                              fontSize: 15.sp)),
                                                                      SizedBox(
                                                                        width:
                                                                            5,
                                                                      ),
                                                                      Expanded(
                                                                        child: Text(
                                                                            '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardFromLastMonth, 'from last month')}',
                                                                            style:
                                                                                TextStyleWrapper.textStyle400(color: CeColors.grayColor, fontSize: 14.sp)),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                                Expanded(
                                                                  child: Row(
                                                                    children: [
                                                                      SvgPicture.asset((ref.watch(targetedMtdCardSampatiController).dashboardSampatiResponse?.data?.trend?.transactionTrend?.toInt() ?? 0) >=
                                                                              0
                                                                          ? "assets/images/trend_up.svg"
                                                                          : "assets/images/trend_down.svg"),
                                                                      SizedBox(
                                                                        width:
                                                                            5,
                                                                      ),
                                                                      Text(
                                                                          '${ref.watch(targetedMtdCardSampatiController).dashboardSampatiResponse?.data?.trend?.transactionTrend?.toInt() ?? "0"}%',
                                                                          style: TextStyleWrapper.textStyle600(
                                                                              color: (ref.watch(targetedMtdCardSampatiController).dashboardSampatiResponse?.data?.trend?.transactionTrend?.toInt() ?? 0) >= 0 ? Color(0XFF38B695) : Color(0XFFFF0026),
                                                                              fontSize: 15.sp)),
                                                                      SizedBox(
                                                                        width:
                                                                            5,
                                                                      ),
                                                                      Expanded(
                                                                        child: Text(
                                                                            '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardFromLastMonth, 'from last month')}',
                                                                            style:
                                                                                TextStyleWrapper.textStyle400(color: CeColors.grayColor, fontSize: 14.sp)),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              )
                                            : Container(
                                                height: 12.h,
                                                color: Colors.white,
                                                child: Center(
                                                  child: SmallCircularLoader(),
                                                )),
                                      ),
                                      GestureDetector(
                                        onTap: (ref
                                                        .watch(
                                                            targetedMtdCardSampatiController)
                                                        .dashboardSampatiResponse !=
                                                    null &&
                                                ref
                                                        .watch(
                                                            targetedMtdCardSampatiController)
                                                        .dashboardSampatiResponse
                                                        ?.data !=
                                                    null)
                                            ? () async {
                                          ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                              screen: "HomeScreen",
                                              action: "Sampatti card right arrow button clicked"
                                          ));
                                                DialogUtils.showLoader(
                                                    NavigationService
                                                        .navigatorKey
                                                        .currentState!
                                                        .context);

                                                await ref
                                                    .read(
                                                        targetedMtdCardSampatiController)
                                                    .getTargetMtdAssignedAtmFilter(
                                                        ref: ref);

                                                Navigator.of(NavigationService
                                                        .navigatorKey
                                                        .currentState!
                                                        .context)
                                                    .pop();

                                                Navigator.push(
                                                  NavigationService.navigatorKey
                                                      .currentState!.context,
                                                  MaterialPageRoute(
                                                      builder: (context) =>
                                                          TargetMtdAssignedAtmScreen(
                                                            tabIndex: 0,
                                                          )),
                                                );
                                              }
                                            : null,
                                        child: Container(
                                          width: 5.w,
                                          height: 10.h,
                                          decoration: BoxDecoration(
                                              borderRadius: BorderRadius.only(
                                                bottomRight:
                                                    Radius.circular(10),
                                                topRight: Radius.circular(10),
                                              ),
                                              color: CeColors.redColor),
                                          child: SvgPicture.asset(
                                              "assets/images/caret_right.svg"),
                                        ),
                                      )
                                    ],
                                  ),
                                )
                              ],
                            ),
                            SizedBox(
                              height: 16,
                            ),
                            Row(
                              children: [
                                Text(
                                  '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardTaskSummary, 'Task Summary')}'
                                      .toUpperCase(),
                                  style: TextStyleWrapper.textStyle600(
                                      color: CeColors.grayColor,
                                      fontSize: 15.sp),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 5,
                            ),
                            TaskSummeryWidget(
                                downTicketResponse:
                                    ref.watch(homeScreenController).downTicket,
                                timeoutResponse: ref
                                    .watch(homeScreenController)
                                    .timeoutTicket,
                                updatedResponse: ref
                                    .watch(homeScreenController)
                                    .updatedTicket),
                            SizedBox(
                              height: 20,
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              )
                  // : Container(
                  // child: Center(
                  //     child: SizedBox(
                  //       width: 50,
                  //       height: 50,
                  //       child: LoadingIndicator(
                  //         indicatorType: Indicator.ballGridPulse,
                  //         colors: const [Colors.red],
                  //         strokeWidth: 2,
                  //         backgroundColor: Colors.transparent,
                  //       ),
                  //     ))),
                  ),
            ),
    );
  }

  String greetings() {
    final hour = TimeOfDay.now().hour;

    if (hour < 12) {
      return 'Morning';
    } else if (hour < 17) {
      return 'Afternoon';
    } else if (hour < 20) {
      return 'Evening';
    } else {
      return 'Evening';
    }
  }

  String getDashLang(dashboardScreenLtResponse, dyStr, stStr) {
    return "${dashboardScreenLtResponse != null ? dyStr ?? stStr : stStr}";
  }

  String formatDate(String dateString) {
    if (dateString.isNotEmpty) {
      DateTime dateTime = DateTime.parse(dateString);
      DateFormat formatter = DateFormat('dd/MM/yyyy');
      return formatter.format(dateTime);
    }

    return "";
  }

  String formatDate1(String dateString) {
    if (dateString.isNotEmpty) {
      DateTime dateTime = DateTime.parse(dateString);
      DateFormat formatter = DateFormat('MMM dd,yyyy');
      return formatter.format(dateTime);
    }

    return "";
  }
}
