import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get_it/get_it.dart';
import 'package:monitoring/common_libs.dart';
import 'package:monitoring/features/login/data/model/sign_in_request_model.dart';
import 'package:monitoring/features/login/presentation/bloc/login_bloc.dart';
import 'package:monitoring/features/login/presentation/bloc/login_event.dart';
import 'package:monitoring/features/login/presentation/bloc/login_state.dart';
import 'package:monitoring/features/login/presentation/widgets/title_text.dart';
import 'package:monitoring/utils/app_icons.dart';
import 'package:monitoring/utils/connectivity_manager/connectivity_bloc.dart';
import 'package:monitoring/utils/extensions/input_formatters.dart';
import 'package:monitoring/widgets/small_circular_loaders.dart';

import '../../../../widgets/outlined_password_text_field.dart';
import '../../../../widgets/outlined_text_field.dart';

class Login extends StatelessWidget {
  static const String route = '/login-user';

  Login({super.key});

  final _usernameController = TextEditingController(text: '');
  final _passwordController = TextEditingController(text: '');
  final _tokenController = TextEditingController(text: '');

  @override
  Widget build(BuildContext buildContext) {
    if (kDebugMode) {
      _usernameController.text = "winjit.krushna";
      _passwordController.text = "winjit.krushna";
      _tokenController.text = "123456";
    }
    return AppScaffold(
      child: SingleChildScrollView(
        child: Center(
          child: MultiBlocProvider(
              providers: [
                BlocProvider(
                    create: (context) => LoginBloc(
                          loginUseCase: sl(),
                          logoutUseCase: sl(),
                        )),
                BlocProvider(create: (context) => ConnectivityBloc())
              ],
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 100),
                width: 440,
                padding:
                    const EdgeInsets.symmetric(vertical: 40, horizontal: 40),
                decoration: BoxDecoration(
                  color: Colors.white, // Background color
                  borderRadius:
                      BorderRadius.circular(10), // Radius for rounded corners
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                        height: 75,
                        width: 190,
                        child: Image.asset('assets/logo/logo_login.png')),
                    const Gap(5),
                    Text(
                      "Monitoring",
                      style: $styles.text.bodyBold,
                    ),
                    const Gap(24),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: TitleText(
                              title: 'Go ahead and sign in',
                              subtitle:
                                  'Please provide the following information to access your\nprofile.'),
                        )
                      ],
                    ),
                    const Gap(24),
                    _buildLoginContent(buildContext)
                  ],
                ),
              )),
        ),
      ),
    );
  }

  Widget _buildLoginContent(BuildContext buildContext) {
    return BlocConsumer<LoginBloc, LoginState>(
      listener: (context, state) {
        if (state.status.isSuccess) {
          const snackBar = SnackBar(
            content: Text('Login successful!!'),
          );
          ScaffoldMessenger.of(buildContext).showSnackBar(snackBar);

          context.go(ScreenPaths.home);
        }
      },
      builder: (context, state) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            onKeyboardEnter(
              context: context,
              widget: OutlinedTextField(
                label: 'Username',
                hint: 'Enter User Name',
                textInputFormatterList: [NoLeadingSpaceFormatter()],
                controller: _usernameController,
                prefixIcon: const Icon(
                  Icons.account_circle_outlined,
                  color: Color(0xff737373),
                  size: 21,
                ),
              ),
            ),
            const Gap(16),
            onKeyboardEnter(
              context: context,
              widget: OutlinedPasswordTextField(
                label: 'Password',
                hint: 'Enter password here',
                textInputFormatterList: [
                  NoLeadingSpaceFormatter(),
                ],
                controller: _passwordController,
                prefixIcon: Icon(
                  Icons.key,
                  color: const Color(0xff737373).withOpacity(0.3),
                  size: 21,
                ),
              ),
            ),
            const Gap(16),
            onKeyboardEnter(
              context: context,
              widget: OutlinedPasswordTextField(
                label: 'Token',
                hint: 'Enter authentication token',
                controller: _tokenController,
              ),
            ),
            const Gap(16),
            if (state.status.isError)
              AppBtn.from(
                enableOpacity: false,
                onPressed: null,
                iconAlignment: IconAlignment.start,
                icon: const Icon(
                  Icons.error,
                  color: CustomColors.hitachiRed,
                ),
                textStyle: $styles.text.bodySmall
                    .copyWith(color: CustomColors.hitachiRed),
                // text: "state.message.replaceAll(, ",
                text: state.message.replaceAll("409 CONFLICT \"", ""),
                isSecondary: true,
                textColor: CustomColors.hitachiRed,
                expand: true,
                bgColor: CustomColors.hitachiRed.withValues(alpha: 0.1),
              ),
            const Gap(16),
            state.status.isLoading
                ? const Center(child: SmallCircularLoader())
                : AppBtn.from(
                    onPressed: () async {
                      onSignInClick(context: context);
                    },
                    text: "Sign In",
                    expand: true,
                  ),
          ],
        );
      },
    );
  }

  showAlertDialog(BuildContext context,
      {String message = "Please login with valid credentials"}) {
    // set up the button
    Widget okButton = TextButton(
      child: const Text("OK"),
      onPressed: () {
        _usernameController.text = "";
        _passwordController.text = "";
        _tokenController.text = "";
      },
    );

    // set up the AlertDialog
    AlertDialog alert = AlertDialog(
      elevation: 10,
      title: dummyText(),
      //Text("Invalid credentials"),
      content: Text(message),
      actions: [
        okButton,
      ],
    );

    // show the dialog
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }

  Widget dummyText() {
    return const Text(
      'Invalid credentials',
      style: TextStyle(
          fontSize: 24.0, fontWeight: FontWeight.bold, color: Colors.red),
    );
    //);
  }

  onSignInClick({required BuildContext context}) async {
    // if(!(html.window.navigator.onLine!)){
    //   Fluttertoast.showToast(msg: 'Please check internet connection');
    //   return;
    // }
    if (!isValid()) {
      return;
    }

    context.read<LoginBloc>().add(LoginClickEvent(
        signInRequestModel: SignInRequestModel(
            username: _usernameController.text.trim(),
            password: _passwordController.text.trim(),
            token: _tokenController.text)));
  }

  onKeyboardEnter({required Widget widget, required BuildContext context}) {
    return RawKeyboardListener(
      focusNode: FocusNode(onKey: (node, event) {
        if (event.isKeyPressed(LogicalKeyboardKey.enter)) {
          return KeyEventResult
              .handled; // prevent passing the event into the TextField
        }
        return KeyEventResult.ignored; // pass the event to the TextField
      }),
      onKey: (event) {
        if (event.isKeyPressed(LogicalKeyboardKey.enter)) {
          // Do something
          print("Enter press");
          onSignInClick(context: context);
        }
      },
      child: widget,
    );
  }

  bool isValid() {
    if (_usernameController.text.isEmpty) {
      Fluttertoast.showToast(msg: 'Please provide user name');
      return false;
    } else if (_passwordController.text.isEmpty) {
      Fluttertoast.showToast(msg: 'Enter password');
      return false;
    } else if (_usernameController.text.contains(' ') ||
        _passwordController.text.contains(' ')) {
      Fluttertoast.showToast(msg: 'Space not allowed in username/password');
      return false;
    } else if (_tokenController.text.length != 6) {
      Fluttertoast.showToast(msg: 'Please provide valid token');
      return false;
    }
    return true;
  }
}
