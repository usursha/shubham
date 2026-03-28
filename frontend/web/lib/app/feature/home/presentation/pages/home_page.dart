import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/enums/message_type_enum.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/feature/scaffold_wrapper/web_scaffold_wrapper.dart';
import 'package:flutter_framework/app/feature/show_dialog_wrapper/dialog_wrapper.dart';
import 'package:flutter_framework/app/feature/sidebar_wrapper/sidebar2_wrapper.dart';
import 'package:flutter_framework/app/feature/sidebar_wrapper/sidebar_wrapper.dart';
import 'package:ops360/Common_Widgets/bottom.dart';
import 'package:ops360/app/core/boot_up/injection_container.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';
import 'package:ops360/app/core/routing/route_names.dart';
import 'package:ops360/app/feature/login/presentation/bloc/login_bloc.dart';
import 'package:ops360/app/feature/login/presentation/bloc/login_event.dart';
import 'package:ops360/app/feature/login/presentation/bloc/login_state.dart';
import 'package:ops360/generated/assets.dart';

@RoutePage()
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final selectedTab = ValueNotifier('');

  // final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  final _innerRouterKey = GlobalKey<AutoRouterState>();

  @override
  void didChangeDependencies() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      selectedTab.value = _innerRouterKey.currentState?.controller?.topRoute?.path ?? '';

      context.watchRouter;

      final currentPath = _innerRouterKey.currentState?.controller?.topRoute?.path;

      // 2. Safely synchronize the router's state with your ValueNotifier
      //    *after* the build is complete.
      if (currentPath != null && selectedTab.value != currentPath) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          selectedTab.value = currentPath;
        });
      }
    });

    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    print("build called");
    return BlocProvider(
      create: (context) => loginBloc,
      child: BlocListener<LoginBloc, LoginState>(
        bloc: loginBloc,
        listener: (context, state) {
          print("Logout ${state.logOutStatus}");
          if (state.logOutStatus.isSuccess) {
            print("Logged out called ${state.isLoggedIn}");
            // SessionStorageService.clearAuthToken();
            final router = _innerRouterKey.currentState?.controller;
            router?.replaceAll([LoginRoute()]);
            // context.router.popUntilRouteWithName(RouteNames.login);
            // serviceLocator<AppRouter>().replaceAll([LoginRoute()]);
          }
        },
        child: WebScaffoldWrapper(
          // key: scaffoldKey,
          backgroundColor: ColorWrapper.layerLevel0,
          bottomNavigation: const BottomWidget(),
          drawer: ValueListenableBuilder(
              valueListenable: selectedTab,
              builder: (_, selectedTabValue, child) {
                print("selectedTab value = $selectedTabValue");
                return Sidebar2Wrapper(
                    // selectedTab: _innerRouterKey.currentState!.controller!.currentPath,
                    selectedTab: selectedTabValue,
                    // selectedTab: selectedTab.value,
                    onClick: (value, selected) {
                      print("Selected Page from sidebar - $value - $selected");
                      if (value.isEmpty || selected == null || selectedTabValue == value) {
                        return;
                      }

                      selectedTab.value = value;
                      if (value == RouteNames.reportShell) {
                        selectedTab.value = RouteNames.downTicketsActionableReport;
                      }
                      final router = _innerRouterKey.currentState?.controller;
                      if (value == "logout") {
                        print("Logout Click Event");
                        // SessionStorageService.clearAuthToken();
                        // router?.replaceAll([LoginRoute()]);
                        DialogWrapper.display(
                          context: context,
                          messageType: MessageType.question,
                          title: 'Log out of your account?',
                          submitButtonText: 'Yes',
                          subTitle: 'You’ll be signed out of the portal and need to log in again to continue.',
                          onSubmitClick: () {
                            loginBloc.add(LogoutClickEvent());
                          },
                          onCancelClick: () {},
                        );
                        return;
                      }
                      print("selectedTab.value = ${selectedTab.value}");

                      router?.navigate(selected.route);
                    },
                    notificationData: SidebarModel(
                      title: 'Notifications',
                      flag: 'notifications',
                      icon: 'assets/images/bell.svg',
                      selectedIcon: 'assets/images/bell_filled.svg',
                      route: const NotificationRoute(),
                    ),
                    profileData: SidebarModel(
                        title: 'Profile',
                        flag: 'profile',
                        icon: 'assets/images/profile_image.jpeg',
                        profileTitle: "Some title",
                        profileSubTitle: "Some sub title",
                        route: const ProfileRoute(),
                        children: [
                          SidebarModel(
                            flag: 'change-password',
                            route: const ChangePasswordRoute(),
                            title: 'Change Password',
                            icon: "",
                          ),
                          SidebarModel(
                            flag: 'language',
                            route: const LanguageRoute(),
                            title: 'Change Language',
                            icon: "",
                          ),
                          SidebarModel(
                            flag: 'help-faq',
                            route: const HelpFAQRoute(),
                            title: 'Help & FAQ',
                            icon: "",
                          ),
                          SidebarModel(
                            flag: 'privacy',
                            route: const PrivacyRoute(),
                            title: 'Privacy / T&C',
                            icon: "",
                          ),
                        ]),
                    logoutData: SidebarModel(
                      title: 'Logout',
                      flag: 'logout',
                      icon: 'assets/images/logout.jpeg',
                      route: null,
                    ),
                    children: [
                      SidebarModel(
                          title: "Dashboard",
                          flag: RouteNames.dashboardHome,
                          icon: Assets.dashboardOutline,
                          selectedIcon: Assets.dashboardFilled,
                          route: const DashboardRoute()),
                      SidebarModel(
                          title: "Index of CE’s",
                          flag: RouteNames.indexOfCEIndex,
                          route: const IndexOfCERoute(),
                          icon: Assets.users,
                          selectedIcon: Assets.usersFilled,
                          children: [
                            SidebarModel(
                              title: "Initiate a CE mapping",
                              flag: RouteNames.permanentCeMapping,
                              route: const CePermanentMappingPageRoute(),
                            ),
                            SidebarModel(
                              title: "Initiate a temporary CE mapping",
                              flag: RouteNames.initiateTemporaryCeMapping,
                              route: const TempMappingRoute(),
                            ),
                            SidebarModel(
                              title: "Index of temporary mapped CEs",
                              flag: RouteNames.indexOfTemporaryMappedCEs,
                              route: const ExpiringTempMappingRoute(),
                            ),
                          ]),
                      SidebarModel(
                          title: "Index of ATM",
                          flag: RouteNames.indexOfAtmHome,
                          icon: Assets.atmOutline,
                          selectedIcon: Assets.atmFilled,
                          route: const IndexOfAtmNewRoute()),
                      SidebarModel(
                          title: "Index of Tickets",
                          flag: RouteNames.indexOfTicketsHome,
                          route: const IndexOfTicketsRoute(),
                          icon: Assets.ticketOutline,
                          selectedIcon: Assets.ticketFilled,
                          children: [
                            SidebarModel(
                              title: "Ticket History",
                              flag: RouteNames.ticketHistory,
                              route: const TicketHistoryPageRoute(),
                            ),
                            SidebarModel(
                              title: "Ticket Archive",
                              flag: RouteNames.ticketArchive,
                              route: const TicketArchiveRoute(),
                            ),
                          ]),
                      SidebarModel(
                          title: "Leaderboard",
                          flag: RouteNames.leaderboard,
                          route: const LeaderBoardRoute(),
                          icon: Assets.trophyOutline,
                          selectedIcon: Assets.trophyFilled,
                          children: [
                            SidebarModel(title: "Team Leaderboard", flag: RouteNames.teamLeaderboard, route: const TeamLeaderBoardRoute()),
                            SidebarModel(
                              title: "My Scoreboard",
                              flag: RouteNames.myScoreboard,
                              route: const MyScoreboardRoute(),
                            ),
                          ]),
                      SidebarModel(
                          title: "Reports",
                          flag: RouteNames.reportShell,
                          route: const DownTicketsActionableReportRoute(),
                          icon: Assets.reportsOutlineIcon,
                          selectedIcon: Assets.reportsIcon,
                          children: [
                            SidebarModel(
                              title: "Down Tickets Actionable Report",
                              flag: RouteNames.downTicketsActionableReport,
                              route: const DownTicketsActionableReportRoute(),
                            ),
                            SidebarModel(
                              title: "Uptime and Transaction Progress (Channel Executive)",
                              flag: RouteNames.uptimeTransactionReportCeWise,
                              route: const CeWiseReportRoute(),
                            ),
                            SidebarModel(
                              title: "Uptime and Transaction Progress (ATM)",
                              flag: RouteNames.uptimeTransactionReportAtmWise,
                              route: const AtmWiseReportRoute(),
                            ),
                          ]),
                    ]);
              }),
          body: AutoRouter(
            key: _innerRouterKey,
          ),
        ),
      ),
    );
  }
}
