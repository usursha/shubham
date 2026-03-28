import 'package:another_flushbar/flushbar_helper.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:monitoring/common_libs.dart';
import 'package:monitoring/features/home/presentation/manager/controller_list/controller_list_bloc.dart';
import 'package:monitoring/features/home/presentation/manager/db_sync/db_sync_bloc.dart';
import 'package:monitoring/features/home/presentation/manager/login_details/login_details_cubit.dart';
import 'package:monitoring/features/home/presentation/manager/login_history/login_history_cubit.dart';
import 'package:monitoring/features/home/presentation/widgets/CELoginHistoryChart.dart';
import 'package:monitoring/features/home/presentation/widgets/api_monitoring_chart.dart';
import 'package:monitoring/features/home/presentation/widgets/date_range_picker_widget.dart';
import 'package:monitoring/features/home/presentation/widgets/last_updated_widget.dart';
import 'package:monitoring/features/home/presentation/widgets/synergy_sync_details.dart';
import 'package:monitoring/features/home/presentation/widgets/total_ce_login_chart.dart';
import 'package:monitoring/features/home/presentation/widgets/api_list_table.dart';
import 'package:monitoring/features/login/presentation/bloc/login_bloc.dart';
import 'package:monitoring/features/login/presentation/bloc/login_event.dart';
import 'package:monitoring/features/login/presentation/bloc/login_state.dart';
import 'package:monitoring/utils/constants/constants.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var loginBloc = LoginBloc(logoutUseCase: sl(), loginUseCase: sl());
  var dbSyncBloc = DbSyncBloc(dbSyncUseCase: sl());
  var controllerBloc = ControllerListBloc(
    controllerListUseCase: sl(),
    allApiListUseCase: sl(),
  );
  var loginDetailsCubit = LoginDetailsCubit(loginDetailsUseCase: sl());
  var loginHistoryCubit = LoginHistoryCubit(loginHistoryUseCase: sl());

  @override
  void initState() {
    print("get all api event");
    controllerBloc.add(const GetAllApiEvent());
    print("get open ticket event");
    dbSyncBloc.add(const GetOpenTicketProcessEvent());
    loginHistoryCubit.get7daysLoginHistory();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => dbSyncBloc,
        ),
        BlocProvider(
          create: (context) => controllerBloc,
        ),
        BlocProvider(
          create: (context) => loginDetailsCubit..getLoginDetails(),
        ),
        BlocProvider(
          create: (context) => loginBloc,
        ),
        BlocProvider(
          create: (context) => loginHistoryCubit,
        ),
      ],
      child: AppScaffold(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(18.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(vertical: $styles.insets.sm),
                  child: Row(
                    children: [
                      const Expanded(child: LastUpdatedWidget()),
                      BlocConsumer<LoginBloc, LoginState>(
                        listener: (context, state) {
                          if (state.status == BlocStatus.success) {
                            context.go(ScreenPaths.login);

                            FlushbarHelper.createSuccess(
                              message: state.message,
                            ).show(context);
                          }

                          if (state.status case BlocStatus.error) {
                            FlushbarHelper.createError(
                              message: state.message,
                            ).show(context);
                          }
                        },
                        builder: (context, state) {
                          return IconButton.outlined(
                              style: IconButton.styleFrom(
                                backgroundColor: CustomColors.hitachiRed,
                              ),
                              onPressed: () {
                                loginBloc.add(LogoutClickEvent());
                              },
                              icon: const Icon(Icons.logout));
                        },
                      )
                    ],
                  ),
                ),
                context.isLandscape
                    ? ConstrainedBox(
                        constraints: const BoxConstraints(maxHeight: 250),
                        child: Row(
                          spacing: 20,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            const Expanded(
                                child: TotalCELoginChart(
                                    loggedInUsers: 20, loggedOutUsers: 30)),
                            if (kDebugMode)
                              Expanded(
                                  child: CELoginHistoryChart(
                                cubit: loginHistoryCubit,
                              )),
                            const Expanded(child: SynergySyncDetails()),
                            if (!kDebugMode) const Spacer()
                          ],
                        ),
                      )
                    : ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 400),
                        child: Column(
                          spacing: 20,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const TotalCELoginChart(
                                loggedInUsers: 20, loggedOutUsers: 30),
                            if (kDebugMode)
                              CELoginHistoryChart(
                                cubit: loginHistoryCubit,
                              ),
                            const SynergySyncDetails(),
                          ],
                        ),
                      ),
                const Gap(20),
                ApiMonitoringChart(
                  bitcoinPriceHistory: [
                    (
                      DateTime.now().add(Duration(minutes: 10)),
                      39078.47891755909
                    ),
                    (
                      DateTime.now().add(Duration(minutes: 20)),
                      47890.47891755909
                    ),
                    (
                      DateTime.now().add(Duration(minutes: 30)),
                      39099.47891755909
                    ),
                    (
                      DateTime.now().add(Duration(minutes: 40)),
                      39777.47891755909
                    ),
                    (
                      DateTime.now().add(Duration(minutes: 50)),
                      39000.47891755909
                    ),
                    (
                      DateTime.now().add(Duration(minutes: 60)),
                      3908.47891755909
                    ),
                    (
                      DateTime.now().add(Duration(minutes: 70)),
                      390.47891755909
                    ),
                    (
                      DateTime.now().add(Duration(minutes: 80)),
                      390780.47891755909
                    ),
                    (
                      DateTime.now().add(Duration(minutes: 90)),
                      39076.47891755909
                    ),
                    (
                      DateTime.now().add(Duration(minutes: 100)),
                      390378.47891755909
                    ),
                  ],
                ),
                const Gap(20),
                AppDateRangePickerWidget(
                  fromDate: TableFilter.fromDate,
                  toDate: TableFilter.toDate,
                  onPressed: () {
                    controllerBloc.add(const GetAllApiEvent());
                  },
                ),
                const Gap(10),
                SizedBox(
                  height: context.heightPx * 0.8,
                  child: const ApiListTable(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
