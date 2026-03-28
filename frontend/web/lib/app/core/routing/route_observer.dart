// import 'package:flutter/material.dart';
//
// import 'package:frm_hitachi/core/utils/user_details_manager.dart';
// import 'package:ops360/app/core/feature_manager/feature_manager.dart';
//
// class GoRouteObserver extends NavigatorObserver {
//   final FeatureManager featureManager = FeatureManager();
//   final UserDetailsManager userDetailsManager = UserDetailsManager();
//
//   @override
//   void didPush(Route route, Route? previousRoute) {
//     super.didPush(route, previousRoute);
//
//     final path = route.settings.name;
//
//     if (path?.contains("/") ?? false) return;
//     if (path?.toLowerCase().contains("/login") ?? false) return;
//
//     final accessibleDestinations = featureManager.getAccessibleDestinationsMap(userDetailsManager.getAccess);
//
//     bool isPathKnown = accessibleDestinations.any((e) => e.id.route == path);
//
//     if (!isPathKnown) {
//       // Restrict navigation to this path if not accessible
//       print("Navigation to this path is restricted: $path");
//       // You can use context to navigate to a restricted access page
//       // For example, navigate to a 'No Access' page:
//       // final context = navigatorKey.currentContext!;
//       // GoRouter.of(context).go(RouteNames.login);
//     } else {
//       print("Navigation allowed to: $path");
//     }
//   }
// }
