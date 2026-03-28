import 'dart:async';
import 'dart:developer';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:ops360/app/core/boot_up/injection_container.dart';
import 'package:ops360/app/core/routing/auto_route.dart';
import 'package:ops360/app/feature/atm_details/presentation/bloc/atm_details/atm_details_bloc.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/presentation/bloc/temp_mapping_bloc/temp_mapping_bloc_bloc.dart';
import 'package:ops360/app/feature/login/presentation/bloc/login_bloc.dart';
import 'package:ops360/app/feature/notification/presentation/bloc/notification/notification_bloc.dart';
import 'package:ops360/app/feature/ticket_archive/presentation/bloc/ticket_archive/ticket_archive_bloc.dart';
import 'package:ops360/app/feature/ticket_details_page/presentation/bloc/ticket_details_page/ticket_details_bloc.dart';
import 'package:ops360/app/feature/ticket_details_tab/presentation/bloc/ticket_details_tab_bloc.dart';
import 'package:ops360/app/feature/user_bulk_upload/presentation/bloc/bulk_upload_bloc.dart';
import 'package:responsive_builder/responsive_builder.dart';

import 'app/core/internet_connection/network_manager.dart';
import 'app/feature/index_of_ce/presentation/bloc/ce_details/ce_details/ce_details_bloc.dart';
import 'app/feature/index_of_ce/presentation/bloc/ce_details/ce_details_chart/ce_details_chart_bloc.dart';

Future<void> bootstrap() async {
  // await internetManager.init();

  FlutterError.onError = (details) {
    log(details.exceptionAsString(), stackTrace: details.stack);
  };

  WidgetsFlutterBinding.ensureInitialized();
  ResponsiveSizingConfig.instance.setCustomBreakpoints(
    ScreenBreakpoints(desktop: 800, tablet: 550, watch: 200),
  );

  usePathUrlStrategy();
  const environment = String.fromEnvironment('FLAVOR', defaultValue: 'development');
  await dotenv.load(fileName: 'assets/env/.env.$environment');

  runApp(Bootstrap());
}

class Bootstrap extends StatelessWidget {
  Bootstrap({super.key});

  // make sure you don't initiate your router
  // inside of the build function.
  final appRouter = serviceLocator<AppRouter>();

  @override
  Widget build(BuildContext context) {
    print("main build called");
    return MultiBlocProvider(
      providers: [
        // Add InternetBloc globally
        BlocProvider(
          create: (context) => TicketArchiveBloc(ticketArchiveUc: serviceLocator(), ticketArchiveDownloadDataUc: serviceLocator()),
        ),
        BlocProvider(create: (context) => InternetBloc()), // Add InternetBloc globally
        BlocProvider(create: (context) => LoginBloc(loginUseCase: serviceLocator())),
        BlocProvider(create: (_) => languageBloc),

        BlocProvider(
            create: (context) => TicketDetailsBloc(
                ticketDetailsUc: serviceLocator(),
                mtdUptimeUc: serviceLocator(),
                galleryUc: serviceLocator(),
                ticketDetailsDownTimeUc: serviceLocator(),
                atmLocationDetailsUc: serviceLocator(),
                broadCategoryUc: serviceLocator(),
                subCallTypeUc: serviceLocator(),
                customerRemarkUc: serviceLocator(),
                commentETAByCmUc: serviceLocator(),
                ticketRemarkHistoryUc: serviceLocator(),
                allocationUc: serviceLocator())),

        BlocProvider(
            create: (context) => AtmDetailsBloc(
                getTicketFiltersUC: serviceLocator(),
                getTicketResponseUC: serviceLocator(),
                getATMTicketsSearchList: serviceLocator(),
                imageVideoUseCaseOld: serviceLocator(),
                getAtmDetailsUC: serviceLocator(),
                getADGalleryFilterDataUC: serviceLocator(),
                getADGalleryImageDetailsRemarksDatesUC: serviceLocator(),
                getADGalleryImageListUC: serviceLocator(),
                getADGalleryImageDetailsUC: serviceLocator())),
        BlocProvider(create: (context) => TicketDetailsTabBloc(ticketDetailsTabUseCase: serviceLocator())),
        BlocProvider(
            create: (context) => BulkUploadBloc(
                changePasswordUseCase: serviceLocator(),
                userListUseCase: serviceLocator(),
                useCreationUseCase: serviceLocator(),
                userStatusChangeUseCase: serviceLocator(),
                updateUserDetailsUseCase: serviceLocator(),
                groupListUseCase: serviceLocator(),
                bulkUploadUseCase: serviceLocator())),
        BlocProvider(
            create: (_) => IndexOfCEDetailsBloc(
                  serviceLocator(),
                  serviceLocator(),
                  serviceLocator(),
                  serviceLocator(),
                )),
        BlocProvider(
            create: (_) => CEDetailsChartBloc(
                  serviceLocator(),
                  serviceLocator(),
                  serviceLocator(),
                )),
        BlocProvider(
            create: (_) => NotificationBloc(
                  getNotificationCountUc: serviceLocator(),
                  getNotificationFiltersUc: serviceLocator(),
                  getNotificationSearchSuggestionsUc: serviceLocator(),
                  getNotificationUC: serviceLocator(),
                )),
      ],
      child: ProviderScope(
        child: ScaffoldMessenger(
          child: BlocListener<InternetBloc, InternetState>(
            listener: (context, state) {
              if (state is InternetUnavailable) {
                // Store last active page before showing "No Internet" screen
                // context.read<InternetBloc>().lastRoute = ModalRoute.of(context)?.settings.name;

                // Navigate to "No Internet" page
                // Navigator.push(
                //   navState!.context,
                //   MaterialPageRoute(builder: (context) => const NoInternetPage()),
                // );
              } else if (state is InternetAvailable) {
                // Restore last visited page when internet is back
                if (context.read<InternetBloc>().lastRoute != null) {
                  // Navigator.pushNamed(navState!.context, context.read<InternetBloc>().lastRoute!);
                } else {
                  // Navigator.pop(navState!.context);
                }
              }
            },
            child: MaterialApp.router(
              debugShowCheckedModeBanner: false,
              scrollBehavior: MyCustomScrollBehavior().copyWith(scrollbars: false),
              routerConfig: appRouter.config(),
              // initialRoute: Login.route,
              // routes: {
              //   TicketApprovalPage.route: (context) => TicketApprovalPage(),
              //   Login.route: (context) => Login(),
              //   TicketScreen.route: (context) => TicketScreen(),
              //   BulkUpload.route: (context) => BulkUpload(),
              //   UpdatePasswordPage.route: (context) => const UpdatePasswordPage(),
              //   ResetPasswordPage.route: (context) => const ResetPasswordPage(),
              //   CMDashboardScreen.route: (context) => const CMDashboardScreen(),
              //   ViewRaisedTicketsScreen.route: (context) => ViewRaisedTicketsScreen(),
              //   TestPage.route: (context) => const TestPage(),
              //   CeDetailsScreen.route: (context) => CeDetailsScreen(),
              //   AtmDetailsScreen.route: (context) => const AtmDetailsScreen(),
              // },
              // navigatorKey: NavigationService.navigatorKey,
            ),
          ),
        ),
      ),
    );
  }
}

class MyCustomScrollBehavior extends MaterialScrollBehavior {
  // Override behavior methods and getters like dragDevices
  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
      };
}
