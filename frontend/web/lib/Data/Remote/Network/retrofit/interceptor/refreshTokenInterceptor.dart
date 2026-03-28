import 'package:dio/dio.dart';
import 'package:ops360/Utils/navigation_service.dart';
import 'package:ops360/View/Auth/onboarding/ui/pages/sign_in_page.dart';
import 'package:ops360/app/core/boot_up/injection_container.dart';
import 'package:ops360/app/core/routing/auto_route.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';
import 'package:ops360/app/feature/login/presentation/bloc/login_bloc.dart';
import 'package:ops360/app/feature/login/presentation/bloc/login_event.dart';

class RefreshAuthTokenInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) async {
    super.onResponse(response, handler); // Call super method first

    switch (response.statusCode) {
      case 401:
        serviceLocator<LoginBloc>().add(LogoutClickEvent());
        serviceLocator<AppRouter>().replaceAll([LoginRoute()]);

        // navState!.pushNamedAndRemoveUntil(SignInPage.route, (route) => false);
        break;
    }
  }
}
