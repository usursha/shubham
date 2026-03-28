import 'package:auto_route/auto_route.dart';
import 'package:ops360/app/core/boot_up/injection_container.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';

class AuthGuard extends AutoRouteGuard {
  final bool forProtectedRoute;

  AuthGuard({this.forProtectedRoute = true});

  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    print("navigation hashcode ${loginBloc.hashCode}");
    final isLoggedIn = loginBloc.state.isLoggedIn;

  

    print("from navigation $isLoggedIn");
    if (forProtectedRoute) {
      if (isLoggedIn) {
        resolver.next(); // Allow access
      } else {
        resolver.redirectUntil(
            LoginRoute(onLoginSuccessRoute: resolver.route.toPageRouteInfo()));
      }
    }
    // Handle login route (require unauthenticated state)
    else {
      if (!isLoggedIn) {
        resolver.next(); // Allow access to login
      } else {
        resolver.redirectUntil(HomeRoute(), replace: true);
      }
    }
  }
}
