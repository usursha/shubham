import 'package:auto_route/auto_route.dart';
import 'package:ops360/app/core/routing/auth_guard.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';
import 'package:ops360/app/core/routing/route_names.dart';

@AutoRouterConfig(replaceInRouteName: 'Screen|Page,Route')
class AppRouter extends RootStackRouter {
  @override
  RouteType get defaultRouteType => const RouteType.material(); //.cupertino, .adaptive ..etc

  @override
  List<AutoRoute> get routes => [
        /// routes go here
        AutoRoute(path: RouteNames.login, page: LoginRoute.page, initial: true, guards: [AuthGuard(forProtectedRoute: false)]),
        AutoRoute(path: RouteNames.resetPassword, page: ResetPasswordRoute.page, guards: [AuthGuard(forProtectedRoute: false)]),

        AutoRoute(
          path: RouteNames.home,
          page: HomeRoute.page,
          guards: [AuthGuard()],
          children: [
            RedirectRoute(
              path: '',
              redirectTo: RouteNames.dashboardShell,
            ),

            /// Dashboard
            AutoRoute(path: RouteNames.dashboardShell, page: const EmptyShellRoute(RouteNames.dashboardShell), guards: [
              AuthGuard()
            ], children: [
              // dashboard sub routes
              RedirectRoute(path: '', redirectTo: RouteNames.dashboardHome),
              AutoRoute(
                path: RouteNames.dashboardHome,
                page: DashboardRoute.page,
                guards: [AuthGuard()],
              ),
              AutoRoute(
                path: RouteNames.ticketCMApproval,
                page: TicketForCmApprovalRoute.page,
                guards: [AuthGuard()],
              ),
              AutoRoute(
                path: RouteNames.flaggedTicketHistory,
                page: AllFlaggedTicketRoute.page,
                guards: [AuthGuard()],
              ),

              // CE Details
              AutoRoute(path: RouteNames.ceDetailsShell, page: const EmptyShellRoute(RouteNames.ceDetailsShell), guards: [
                AuthGuard()
              ], children: [
                // ce-details sub routes
                RedirectRoute(path: '', redirectTo: RouteNames.ceDetailsHome),
                AutoRoute(
                  path: RouteNames.ceDetailsHome,
                  page: CeDetailsRoute.page,
                  guards: [AuthGuard()],
                ),
                AutoRoute(path: RouteNames.atmDetailsShell, page: const EmptyShellRoute(RouteNames.atmDetailsShell), guards: [
                  AuthGuard()
                ], children: [
                  // atm details sub routes
                  RedirectRoute(path: '', redirectTo: RouteNames.atmDetailsHome),
                  AutoRoute(
                    path: RouteNames.atmDetailsHome,
                    page: AtmDetailsRoute.page,
                    guards: [AuthGuard()],
                  ),
                  AutoRoute(
                      path: RouteNames.ticketsDetailsBreakdownShell,
                      page: const EmptyShellRoute(RouteNames.ticketsDetailsBreakdownShell),
                      guards: [
                        AuthGuard()
                      ],
                      children: [
                        RedirectRoute(path: '', redirectTo: RouteNames.ticketsDetailsBreakdownHome),
                        AutoRoute(
                          path: RouteNames.ticketsDetailsBreakdownHome,
                          page: TicketDetailsBreakdownRoute.page,
                          guards: [AuthGuard()],
                        ),
                        AutoRoute(
                          path: RouteNames.ticketsHistory,
                          page: TicketHistoryRoute.page,
                          guards: [AuthGuard()],
                        ),
                        AutoRoute(
                          path: RouteNames.remarksHistory,
                          page: RemarkHistoryRoute.page,
                          guards: [AuthGuard()],
                        ),
                      ]),
                ]),
              ])
            ]),

            /// index of ATM
            AutoRoute(path: RouteNames.indexOfAtmShell, page: const EmptyShellRoute(RouteNames.indexOfAtmShell), guards: [
              AuthGuard()
            ], children: [
              RedirectRoute(path: '', redirectTo: RouteNames.indexOfAtmHome),
              AutoRoute(
                path: RouteNames.indexOfAtmHome,
                page: IndexOfAtmNewRoute.page,
                guards: [AuthGuard()],
              ),
              AutoRoute(path: RouteNames.atmDetailsShell, page: const EmptyShellRoute(RouteNames.atmDetailsShell), guards: [
                AuthGuard()
              ], children: [
                // atm details sub routes
                RedirectRoute(path: '', redirectTo: RouteNames.atmDetailsHome),
                AutoRoute(
                  path: RouteNames.atmDetailsHome,
                  page: AtmDetailsRouteNew.page,
                  guards: [AuthGuard()],
                ),
                AutoRoute(
                    path: RouteNames.ticketsDetailsBreakdownShell,
                    page: const EmptyShellRoute(RouteNames.ticketsDetailsBreakdownShell),
                    guards: [
                      AuthGuard()
                    ],
                    children: [
                      RedirectRoute(path: '', redirectTo: RouteNames.ticketsDetailsBreakdownHome),
                      AutoRoute(
                        path: RouteNames.ticketsDetailsBreakdownHome,
                        page: TicketDetailsBreakdownRoute.page,
                        guards: [AuthGuard()],
                      ),
                      AutoRoute(
                        path: RouteNames.ticketsHistory,
                        page: TicketHistoryRoute.page,
                        guards: [AuthGuard()],
                      ),
                      AutoRoute(
                        path: RouteNames.remarksHistory,
                        page: RemarkHistoryRoute.page,
                        guards: [AuthGuard()],
                      ),
                    ]),
              ]),
            ]),

            /// Permanent Ce Mapping
            AutoRoute(path: RouteNames.permanentCeMappingShell, page: const EmptyShellRoute(RouteNames.permanentCeMappingShell), guards: [
              AuthGuard(),
            ], children: [
              AutoRoute(
                page: IndexOfCERoute.page,
                path: RouteNames.indexOfCe,
                guards: [AuthGuard()],
              ),
              AutoRoute(
                path: RouteNames.permanentCeMapping,
                page: CePermanentMappingPageRoute.page,
                guards: [AuthGuard()],
              ),
              AutoRoute(
                path: "${RouteNames.permanentCeMappingDetails}/:userid",
                page: CePermanentMappingDetailsRoute.page,
                guards: [AuthGuard()],
              ),
            ]),

            /// Tickets
            AutoRoute(path: RouteNames.allTicketsShell, page: const EmptyShellRoute(RouteNames.allTicketsShell), guards: [
              AuthGuard()
            ], children: [
              RedirectRoute(path: '', redirectTo: RouteNames.allTicketsHome),
              AutoRoute(
                path: RouteNames.allTicketsHome,
                page: AllTicketsRoute.page,
                guards: [AuthGuard()],
              ),
              AutoRoute(path: RouteNames.ticketsDetailsBreakdownShell, page: const EmptyShellRoute(RouteNames.ticketsDetailsBreakdownShell), guards: [
                AuthGuard()
              ], children: [
                RedirectRoute(path: '', redirectTo: RouteNames.ticketsDetailsBreakdownHome),
                AutoRoute(
                  path: RouteNames.ticketsDetailsBreakdownHome,
                  page: TicketDetailsBreakdownRoute.page,
                  guards: [AuthGuard()],
                ),
                AutoRoute(
                  path: RouteNames.ticketsHistory,
                  page: TicketHistoryRoute.page,
                  guards: [AuthGuard()],
                ),
                AutoRoute(
                  path: RouteNames.remarksHistory,
                  page: RemarkHistoryRoute.page,
                  guards: [AuthGuard()],
                ),
              ]),
            ]),

            /// Index of Tickets
            AutoRoute(path: RouteNames.indexOfTicketsShell, page: const EmptyShellRoute(RouteNames.indexOfTicketsShell), guards: [
              AuthGuard()
            ], children: [
              RedirectRoute(path: '', redirectTo: RouteNames.indexOfTicketsHome),
              AutoRoute(
                path: RouteNames.indexOfTicketsHome,
                page: IndexOfTicketsRoute.page,
                guards: [AuthGuard()],
              ),
              AutoRoute(
                path: RouteNames.ticketHistory,
                page: TicketHistoryPageRoute.page,
                guards: [AuthGuard()],
              ),
              AutoRoute(
                path: RouteNames.ticketDetails,
                page: TicketDetailsPageRoute.page,
                guards: [AuthGuard()],
              ),
              AutoRoute(
                path: RouteNames.ticketArchive,
                page: TicketArchiveRoute.page,
                guards: [AuthGuard()],
              ),
              AutoRoute(
                path: RouteNames.ticketRemarkHistory,
                page: TicketRemarkHistoryRoute.page,
                guards: [AuthGuard()],
              ),
            ]),

            /// Leaderboard
            AutoRoute(
              path: RouteNames.leaderboard,
              page: LeaderBoardRoute.page,
              guards: [AuthGuard()],
            ),
            AutoRoute(
              path: RouteNames.teamLeaderboard,
              page: TeamLeaderBoardRoute.page,
              guards: [AuthGuard()],
            ),
            AutoRoute(
              path: RouteNames.myScoreboard,
              page: MyScoreboardRoute.page,
              guards: [AuthGuard()],
            ),

            /// Reports
            AutoRoute(
              path: RouteNames.reportShell,
              page: const EmptyShellRoute(RouteNames.reportShell),
              guards: [AuthGuard()],
              children: [
                RedirectRoute(path: '', redirectTo: RouteNames.downTicketsActionableReport),
                AutoRoute(
                  path: RouteNames.downTicketsActionableReport,
                  page: DownTicketsActionableReportRoute.page,
                  guards: [AuthGuard()],
                ),
                AutoRoute(
                  path: RouteNames.uptimeTransactionReportCeWise,
                  page: CeWiseReportRoute.page,
                  guards: [AuthGuard()],
                ),
                AutoRoute(
                  path: RouteNames.uptimeTransactionReportAtmWise,
                  page: AtmWiseReportRoute.page,
                  guards: [AuthGuard()],
                ),
              ],
            ),

            /// Temporary CE mapping
            AutoRoute(path: RouteNames.initiateTemporaryCeMapping, page: const EmptyShellRoute(RouteNames.initiateTemporaryCeMapping), guards: [
              AuthGuard()
            ], children: [
              RedirectRoute(path: '', redirectTo: RouteNames.initiateCEMappingHome),
              AutoRoute(
                path: RouteNames.initiateCEMappingHome,
                page: TempMappingRoute.page,
                guards: [AuthGuard()],
              ),
              AutoRoute(
                path: RouteNames.temporaryAutoCEMapping,
                page: TemporaryCEAutoMappingRoute.page,
                guards: [AuthGuard()],
              ),
              AutoRoute(
                path: RouteNames.manualAssignCeMapping,
                page: ManualAssignedCeRoute.page,
                guards: [AuthGuard()],
              ),
              AutoRoute(
                path: RouteNames.bulkMapping,
                page: BulkMappingRoute.page,
                guards: [AuthGuard()],
              )
            ]),

            AutoRoute(
              page: LanguageRoute.page,
              path: RouteNames.language,
              guards: [AuthGuard()],
            ),
            AutoRoute(
              page: ChangePasswordRoute.page,
              path: RouteNames.changePassword,
              guards: [AuthGuard()],
            ),
            AutoRoute(
              page: ProfileRoute.page,
              path: RouteNames.profile,
              guards: [AuthGuard()],
            ),
            AutoRoute(
              page: PrivacyRoute.page,
              path: RouteNames.privacyPolicy,
              guards: [AuthGuard()],
            ),
            AutoRoute(
              page: HelpFAQRoute.page,
              path: RouteNames.helpFAQ,
              guards: [AuthGuard()],
            ),

            AutoRoute(
              page: QuickFAQRoute.page,
              path: RouteNames.quickFAQ,
              guards: [AuthGuard()],
            ),

            AutoRoute(
              page: ArticlesRoute.page,
              path: RouteNames.articles,
              guards: [AuthGuard()],
            ),

            AutoRoute(
              page: VideoGuidelineRoute.page,
              path: RouteNames.videoGuidelines,
              guards: [AuthGuard()],
            ),
            AutoRoute(
              page: DocumentationRoute.page,
              path: RouteNames.documentations,
              guards: [AuthGuard()],
            ),

            AutoRoute(
              page: CeWiseReportRoute.page,
              path: RouteNames.uptimeTransactionReportCeWise,
              guards: [AuthGuard()],
            ),
            AutoRoute(
              page: DownTicketsActionableReportRoute.page,
              path: RouteNames.downTicketsActionableReport,
              guards: [AuthGuard()],
            ),

            // AutoRoute(
            //   page: DocumentationRoute.page,
            //   path: RouteNames.uptimeTransactionReportCeWise,
            //   guards: [AuthGuard()],
            // ),
            // AutoRoute(
            //   page: DocumentationRoute.page,
            //   path: RouteNames.uptimeTransactionReportAtmWise,
            //   guards: [AuthGuard()],
            // ),
            AutoRoute(path: RouteNames.indexOfTemporaryMappedCEShell, page: const EmptyShellRoute(RouteNames.indexOfTemporaryMappedCEShell), guards: [
              AuthGuard()
            ], children: [
              RedirectRoute(path: '', redirectTo: RouteNames.indexOfTemporaryMappedCEs),
              AutoRoute(
                path: RouteNames.indexOfTemporaryMappedCEs,
                page: ExpiringTempMappingRoute.page,
                guards: [AuthGuard()],
              ),
              AutoRoute(
                path: RouteNames.extendTempMappingCEs,
                page: ExtendTempMappingRoute.page,
                guards: [AuthGuard()],
              ),
              AutoRoute(
                path: RouteNames.modifyTemporaryCeMapping,
                page: ModifyCeMappingRoute.page,
                guards: [AuthGuard()],
              ),
            ]),
            AutoRoute(
              page: IndexOfCeCeDetailsRoute.page,
              path: RouteNames.ceDetails,
              guards: [AuthGuard()],
            ),
            AutoRoute(
              page: NotificationRoute.page,
              path: RouteNames.notifications,
              guards: [AuthGuard()],
            ),
          ],
        ),

        // AutoRoute(path: RouteNames.atmDetails, page: AtmDetailsRoute.page),
      ];

  @override
  List<AutoRouteGuard> get guards => [
        // AutoRouteGuard.simple(
        //   (resolver, router) {
        //     final context = router.navigatorKey.currentContext!;
        //     final loginState = context.read<LoginBloc>().state;
        //
        //     if (loginState.isAuthenticated ) {
        //       // we continue navigation
        //       resolver.next();
        //     } else {
        //       // else we navigate to the Login page so we get authenticated
        //
        //       // tip: use resolver.redirectUntil to have the redirected route
        //       // automatically removed from the stack when the resolver is completed
        //       resolver.redirectUntil(LoginRoute(onLoginSuccessRoute: resolver.route.toPageRouteInfo()));
        //     }
        //   },
        // )
      ];
}
