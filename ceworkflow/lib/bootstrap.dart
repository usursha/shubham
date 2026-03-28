import 'dart:async';
import 'dart:developer';

import 'package:ceworkflow/app/core/boot_up/injection_container.dart';
import 'package:ceworkflow/app/data/exception_handler.dart';
import 'package:ceworkflow/app/feature/absent_request/presentation/bloc/absent_request_bloc.dart';
import 'package:ceworkflow/app/feature/auth_screen/presentation/bloc/auth_screen_bloc.dart';
import 'package:ceworkflow/app/feature/auth_screen/presentation/pages/auth_screen.dart';
import 'package:ceworkflow/app/feature/guidelines/presentation/bloc/guidelines_bloc.dart';
import 'package:ceworkflow/app/feature/language_screen/presentation/bloc/language_bloc.dart';
import 'package:ceworkflow/app/feature/leaderboard/presentation/bloc/leaderboard_bloc.dart';
import 'package:ceworkflow/app/feature/login/presentation/bloc/login_bloc.dart';
import 'package:ceworkflow/app/feature/login/presentation/bloc/login_event.dart';
import 'package:ceworkflow/app/feature/scorecard/presentation/bloc/scorecard_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';

final container = ProviderContainer();

Future<void> bootstrap() async {
  FlutterError.onError = (details) {
    log(details.exceptionAsString(), stackTrace: details.stack);
  };

  // Add cross-flavor configuration here

  // final currentEnv = await Environment.current();

  ExceptionHandler().exceptionLog(msg: "App Version: ${await getVersion()}");

  runApp(UncontrolledProviderScope(
    container: container,
    child: EasyLocalization(
        path: 'assets/translations',
        supportedLocales: const [
          Locale('en'),
          Locale('hi'),
          Locale('mr'),
        ],
        fallbackLocale: Locale('en'),
        child: Bootstrap()),
  ));
}

Future<String> getVersion() async {
  final finalPackageInfo = await PackageInfo.fromPlatform();
  return finalPackageInfo.version;
}

class Bootstrap extends StatelessWidget {
  Bootstrap({super.key});

  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
              create: (BuildContext context) => LeaderBoardBloc(
                  monthYearUseCase: serviceLocator(), loadFilterDataUseCase: serviceLocator(), applyFilterDataUseCase: serviceLocator())),
          BlocProvider(
              create: (BuildContext context) => GuidelinesBloc(
                    guidelinesUseCase: serviceLocator(),
                  )),
          BlocProvider(
              create: (BuildContext context) => ScoreCardBloc(
                    scoreCardUseCase: serviceLocator(),
                  )),
          BlocProvider(
              create: (BuildContext context) => AbsentRequestBloc(
                    absentRequestReasonUseCase: serviceLocator(),
                    absentRequestSubmitLeaveUseCase: serviceLocator(),
                    absentRequestAbsentSlotUseCase: serviceLocator(),
                    absentRequestLeaveTypeUseCase: serviceLocator(),
                  )),
          BlocProvider(
              create: (BuildContext context) =>
                  LoginBloc(loginUseCase: serviceLocator(), userDetailsUseCase: serviceLocator())..add(RememberMeCheckEvent())),
          BlocProvider(
              create: (BuildContext context) => AuthScreenBloc(
                    appConfigUseCase: serviceLocator(),
                  )),
          BlocProvider(
              create: (BuildContext context) => LanguageBloc(
                    languageUseCase: serviceLocator(),
                  )),
        ],
        child: MaterialApp(
          supportedLocales: context.supportedLocales,
          localizationsDelegates: context.localizationDelegates,
          locale: context.locale,
          theme: ThemeData(
            appBarTheme: AppBarTheme(scrolledUnderElevation: 0.0, backgroundColor: Colors.white),
            colorScheme: const ColorScheme(
              surface: ColorWrapper.whiteColor,
              onSurface: ColorWrapper.controlTextColor,
              brightness: Brightness.light,
              primary: ColorWrapper.primaryColor,
              onPrimary: ColorWrapper.whiteColor,
              secondary: ColorWrapper.onLayerSecondary,
              onSecondary: ColorWrapper.whiteColor,
              error: ColorWrapper.controlErrorColor,
              onError: ColorWrapper.controlErrorColor,
            ),
          ),
          debugShowCheckedModeBanner: false,
          home: AuthScreen(),
          navigatorKey: NavigationService.navigatorKey, // set property
        ),
      ),
    );
  }
}

class NavigationService {
  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
}
