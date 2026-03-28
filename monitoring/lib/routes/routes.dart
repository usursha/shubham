import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:monitoring/common_libs.dart';
import 'package:monitoring/features/home/presentation/pages/api_details_screen.dart';
import 'package:monitoring/features/home/presentation/pages/home_screen.dart';
import 'package:monitoring/features/home/presentation/pages/user_api_list_screen.dart';
import 'package:monitoring/features/login/presentation/pages/login.dart';
import 'package:monitoring/features/page_not_found/page_not_found.dart';
import 'package:monitoring/utils/constants/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:web/web.dart';

/// Shared paths / urls used across the app
class ScreenPaths {
  static String splash = '/';
  static String home = '/home';
  static String login = '/login';
  static String userApiListRoute = '$home/user-api-list';
  static String apiDetailsRoute = '$userApiListRoute/api-details';

  static String userApiList({required String controllerName}) =>
      _appendToCurrentPath(
          '/user-api-list?${QueryKeys.controllerName}=$controllerName');

  static String apiDetails(
          {required String controllerName, required String userName}) =>
      _appendToCurrentPath(
          '/api-details?${QueryKeys.controllerName}=$controllerName&${QueryKeys.userName}=$userName');

  static String _appendToCurrentPath(String newPath) {
    final newPathUri = Uri.parse(newPath);
    final currentUri = appRouter.routeInformationProvider.value.uri;
    Map<String, dynamic> params = Map.of(currentUri.queryParameters);
    params.addAll(newPathUri.queryParameters);
    Uri? loc = Uri(
        path: '${currentUri.path}/${newPathUri.path}'.replaceAll('//', '/'),
        queryParameters: params);
    return loc.toString();
  }

  static List<String> isProtected = [
    home,
    userApiListRoute,
    apiDetailsRoute,
  ];

  static List<String> isUnProtected = [splash, login];
}

class QueryKeys {
  static String controllerName = 'controllerName';
  static String userName = 'userName';
}

/// Routes that are used multiple times
AppRoute get _userApiList {
  return AppRoute(
      'user-api-list',
      (e) => UserApiListScreen(
            controllerName:
                e.uri.queryParameters[QueryKeys.controllerName] ?? '',
          ),
      routes: [_apiDetails]);
}

AppRoute get _apiDetails {
  return AppRoute(
    'api-details',
    // (s) => UserApiListScreen(
    (s) => ApiDetailsScreen(
      userName: s.uri.queryParameters[QueryKeys.userName] ?? '',
      controllerName: s.uri.queryParameters[QueryKeys.controllerName] ?? '',
    ),
  );
}

/// Routing table, matches string paths to UI Screens, optionally parses params from the paths
final appRouter = GoRouter(
  redirect: _handleRedirect,
  errorPageBuilder: (context, state) =>
      MaterialPage(child: PageNotFound(state.uri.toString())),
  routes: [
    ShellRoute(
        builder: (context, router, navigator) {
          return AppScaffold(child: navigator);
        },
        routes: [
          AppRoute(
              ScreenPaths.splash,
              (_) => Container(
                  color: $styles.colors.greyStrong)), // This will be hidden
          AppRoute(
            ScreenPaths.home,
            (_) => const HomeScreen(),
            routes: [
              _userApiList,
            ],
          ),
          AppRoute(ScreenPaths.login, (_) => Login()),
        ]),
  ],
);

/// Custom GoRoute sub-class to make the router declaration easier to read
class AppRoute extends GoRoute {
  AppRoute(String path, Widget Function(GoRouterState s) builder,
      {List<GoRoute> routes = const [], this.useFade = false})
      : super(
          path: path,
          routes: routes,
          pageBuilder: (context, state) {
            final pageContent = Scaffold(
              body: builder(state),
              resizeToAvoidBottomInset: false,
            );
            if (useFade) {
              return CustomTransitionPage(
                key: state.pageKey,
                child: pageContent,
                transitionsBuilder:
                    (context, animation, secondaryAnimation, child) {
                  return FadeTransition(opacity: animation, child: child);
                },
              );
            }
            return CupertinoPage(child: pageContent);
          },
        );
  final bool useFade;
}

String? get initialDeeplink => _initialDeeplink;
String? _initialDeeplink;

Future<String?> _handleRedirect(
    BuildContext context, GoRouterState state) async {
  // Prevent anyone from navigating away from `/` if app is starting up.
  print("bootstrap ${appLogic.isBootstrapComplete} ");
  print("path ${state.uri.path} ");
  String url = window.location.pathname;
  print("window path: $url");
  // if (url != ScreenPaths.splash && url != ScreenPaths.login) {
  // if (url != ScreenPaths.splash && url != ScreenPaths.login) {
  if (!appLogic.isBootstrapComplete && state.uri.path != ScreenPaths.splash) {
    debugPrint('Redirecting from $url');
    _initialDeeplink = url;
    return ScreenPaths.splash;
  }

  var prefs = await SharedPreferences.getInstance();
  bool isLoggedIn = prefs.getBool(User.isLoggedIn) ?? false;

  // print("ScreenPaths = ${ScreenPaths.isProtected}");
  // print("uri path = ${state.uri.path}");

  if (!isLoggedIn && ScreenPaths.isProtected.contains(state.uri.path)) {
    return ScreenPaths.login;
  }

  if (isLoggedIn && state.uri.path == ScreenPaths.login) {
    return ScreenPaths.home;
  }

  if (appLogic.isBootstrapComplete && state.uri.path == ScreenPaths.splash) {
    debugPrint('Redirecting from ${state.uri.path} to ${ScreenPaths.home}');
    return ScreenPaths.home;
  }
  if (!kIsWeb) debugPrint('Navigate to: ${state.uri}');
  return null; // do nothing
}
