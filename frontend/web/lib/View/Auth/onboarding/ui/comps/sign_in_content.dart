import 'dart:convert';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:ops360/Common_Widgets/error_text_bar.dart';
import 'package:ops360/Common_Widgets/flat_filled_button.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/Common_Widgets/outlined_password_text_field.dart';
import 'package:ops360/Common_Widgets/outlined_text_field.dart';
import 'package:ops360/Data/Remote/Network/retrofit/api_calls.dart';
import 'package:ops360/Utils/Constants/colors.dart';
import 'package:ops360/Utils/dialog_utils.dart';
import 'package:ops360/Utils/navigation_service.dart';
import 'package:ops360/View/Auth/commons/title_text.dart';
import 'package:ops360/View/Auth/constants/constants.dart';
import 'package:ops360/View/Auth/onboarding/controllers/auth_controller.dart';
import 'package:ops360/View/Auth/onboarding/controllers/auth_states.dart';
import 'package:ops360/View/Auth/onboarding/models/args/user_verification_args.dart';
import 'package:ops360/View/Auth/password_update/reset_password_page.dart';
import 'package:ops360/View/CM/cm_dashboard_screen.dart';
import 'package:ops360/app/core/boot_up/injection_container.dart';
import 'package:ops360/app/core/routing/auto_route.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';
import 'package:ops360/app/feature/login/presentation/bloc/login_bloc.dart';
import 'package:ops360/app/feature/login/presentation/bloc/login_event.dart';
import 'package:ops360/commons/extensions/string_extensions.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../Utils/Constants/constants.dart';
import '../pages/sign_in_page.dart';

class SignInContent extends ConsumerStatefulWidget {
  // final _captchaController = TextEditingController(text: '');
  @override
  _SignContentState createState() => _SignContentState();
  SignInContent({super.key});
}

class _SignContentState extends ConsumerState<SignInContent> {
  // State variables go here
  final _usernameController = TextEditingController(text: '');
  final _passwordController = TextEditingController(text: '');
  final _tokenController = TextEditingController(text: '');
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    ref.listen(authProvider, (previous, next) async {
      if (next is AuthSuccessState) {
        var response = next.result;
        int? verificationResult = await DialogUtils.showUserVerificationSheet(context,
            UserVerificationArgs(userId: response.user.id, username: next.username, accessToken: response.accessToken));

        if (verificationResult == 1) {
          ref.read(postVerificationProvider.notifier).state = true;
        }
      } else if (next is AuthProcessFinalizationSuccessState) {
        serviceLocator<AppRouter>().pushAndPopUntil(
          HomeRoute(),
          predicate: (route) => false,
        );

        // navState!.pushNamedAndRemoveUntil(CMDashboardScreen.route, (route) => false);
      }
    });

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: Center(
        child: SingleChildScrollView(
          physics: null,
          child: Container(
            constraints: const BoxConstraints(minWidth: 560, maxWidth: 560),
            child: Card(
              color: Colors.white,
              surfaceTintColor: Colors.white,
              elevation: 0.0,
              shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(16))),
              margin: const EdgeInsets.fromLTRB(16, 24, 16, 24),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 32, 24, 32),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Size size(1280, 720),
                    // Svg("path"),
                    //
                    // Svg(
                    //   'assets/images/Logo.svg',
                    //
                    //   // width: 150,
                    //   // height: 48,
                    //
                    //   // errorBuilder: (context, error, stackTrace) {
                    //   //   return Container(
                    //   //     color: Colors.grey[200], // Use Colors.grey[200] instead of AppColor.greyExtraLightColor
                    //   //     width: 150,
                    //   //     height: 48,
                    //   //   );
                    //   // },
                    // ),

                    const SizedBox(height: 32),

                    const Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: TitleText(
                              title: 'Go Ahead and Sign in',
                              subtitle: 'Please provide the information to access your profile'),
                        )
                      ],
                    ),

                    const SizedBox(height: 21),

                    _buildLoginContent()
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLoginContent() {
    return Consumer(
      builder: (context, ref, child) {
        var state = ref.watch(authProvider);

        bool enabled = state is! AuthInProgressState;

        String? error;
        List<int> errorFields = [];

        if (state is BaseAuthErrorState) {
          error = state.error.toString();

          if (state is ValidationErrorState) {
            errorFields = state.affectedFields;
          }
        }

        return Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // OutlinedTextField(
            //   label: 'Username',
            //   hint: 'Enter your username',
            //   error:
            //       errorFields.contains(Comps.signInUsernameField) ? '' : null,
            //   enabled: enabled,
            //   controller: _usernameController,
            //   prefixIcon: const Icon(
            //     Icons.account_circle_outlined,
            //     color: Color(0xff737373),
            //     size: 21,
            //   ),
            // ),

            onKeyboardEnter(
              context: context,
              widget: OutlinedTextField(
                label: 'Username',
                hint: 'Enter your username',
                error: errorFields.contains(Comps.signInUsernameField) ? '' : null,
                enabled: enabled,
                controller: _usernameController,
                prefixIcon: const Icon(
                  Icons.account_circle_outlined,
                  color: Color(0xff737373),
                  size: 21,
                ),
              ),
            ),
            const SizedBox(height: 21),

            onKeyboardEnter(
              context: context,
              widget: OutlinedPasswordTextField(
                label: 'Password',
                hint: 'Enter your password',
                error: errorFields.contains(Comps.signInPasswordField) ? '' : null,
                enabled: enabled,
                controller: _passwordController,
                prefixIcon: Icon(
                  Icons.key,
                  color: enabled ? const Color(0xff737373) : const Color(0xff737373).withOpacity(0.3),
                  size: 21,
                ),
              ),
            ),
            // OutlinedPasswordTextField(
            //   label: 'Password',
            //   hint: 'Enter your password',
            //   error:
            //       errorFields.contains(Comps.signInPasswordField) ? '' : null,
            //   enabled: enabled,
            //   controller: _passwordController,
            //   prefixIcon: Icon(
            //     Icons.key,
            //     color: enabled
            //         ? const Color(0xff737373)
            //         : const Color(0xff737373).withOpacity(0.3),
            //     size: 21,
            //   ),
            // ),

            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                InkWell(
                  splashColor: Colors.transparent,
                  onTap: () {
                    context.router.push(const ResetPasswordRoute());
                    // Navigator.push(
                    //   context,
                    //   MaterialPageRoute(
                    //       builder: (context) => const ResetPasswordPage()),
                    // );
                  },
                  child: const Text(
                    "Forgot Password ?",
                    style: TextStyle(color: Color(0xFFFF0026), fontSize: 15, fontWeight: FontWeight.w500),
                  ),
                ),
                // LabelButton(
                //   onPressed: enabled ? () {
                //     navState!.pushNamed(ResetPasswordPage.route);
                //   } : null,
                //   text: 'Forgot Password ?'
                // ),
              ],
            ),
            const SizedBox(height: 21),

            onKeyboardEnter(
              context: context,
              widget: OutlinedPasswordTextField(
                label: 'Token',
                hint: 'Enter authentication token',
                error: errorFields.contains(Comps.signInCaptchaField) ? '' : null,
                // enabled: enabled,
                controller: _tokenController,
              ),
            ),

            // OutlinedPasswordTextField(
            //   label: 'Token',
            //   hint: 'Enter authentication token',
            //   error: errorFields.contains(Comps.signInCaptchaField) ? '' : null,
            //   // enabled: enabled,
            //   controller: _tokenController,
            // ),

            // const SizedBox(height: 21),
            // OutlinedCaptchaTextField(
            //   label: 'Enter Captcha',
            //   hint: 'Enter the characters shown above',
            //   error: errorFields.contains(Comps.signInCaptchaField) ? '' : null,
            //   controller: _captchaController,
            //   enabled: enabled,
            // ),

            const SizedBox(height: 21),
            if (error.isNotNullAndWithChars)
              Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 21.0),
                      child: ErrorTextBar(error: error!, icon: Icons.warning_rounded),
                    ),
                  ),
                ],
              ),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                isLoading
                    ? const SmallCircularLoader()
                    : Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 32.0),
                          child: FlatFilledButton(
                              onPressed: () async {
                                onSignInClick(context: context);
                                // ref.read(authProvider.notifier).authByPassword(
                                //     _usernameController.text,
                                //     _passwordController.text,
                                //     // captcha: _captchaController.text
                                // );

                                // if (!isValid()) return;
                                //
                                // //
                                // final loginData = await LoginCall.apiCall(
                                //   userName: _usernameController.text,
                                //   password: _passwordController.text,
                                //   token: _tokenController.text,
                                // );
                                //
                                // if (loginData == null) {
                                //   Fluttertoast.showToast(
                                //       msg: 'Invalid credentials');
                                //   _usernameController.text = "";
                                //   _passwordController.text = "";
                                //   _tokenController.text = "";
                                //   return;
                                // }
                                // final loginDataTemp = jsonDecode(loginData);
                                // String accessToken =
                                //     loginDataTemp['accessToken'].toString();
                                // String userId = loginDataTemp['representation']
                                //         ['userDetails']['id']
                                //     .toString();
                                // String userName =
                                //     loginDataTemp['representation']
                                //             ['userDetails']['username']
                                //         .toString();
                                // String userFirstName =
                                //     loginDataTemp['representation']
                                //             ['userDetails']['firstName']
                                //         .toString();
                                // String userLastName =
                                //     loginDataTemp['representation']
                                //             ['userDetails']['lastName']
                                //         .toString();
                                // String userEmail =
                                //     loginDataTemp['representation']
                                //             ['userDetails']['email']
                                //         .toString();
                                // print('accessToken $accessToken');
                                // final SharedPreferences prefs =
                                //     await SharedPreferences.getInstance();
                                // prefs.setString(
                                //     UserDetails.accessToken, accessToken);
                                // prefs.setString(UserDetails.userId, userId);
                                // prefs.setString(UserDetails.userName, userName);
                                // prefs.setString(
                                //     UserDetails.userFirstName, userFirstName);
                                // prefs.setString(
                                //     UserDetails.userLastName, userLastName);
                                // prefs.setString(
                                //     UserDetails.userEmail, userEmail);
                                // prefs.setString(UserDetails.userLoginTime,
                                //     DateTime.now().toString());
                                //
                                // final snackBar = const SnackBar(
                                //   content: const Text('Login successful!!'),
                                // );
                                // ScaffoldMessenger.of(context)
                                //     .showSnackBar(snackBar);
                                // navState!.pushNamedAndRemoveUntil(
                                //     CMDashboardScreen.route, (route) => false);
                                // // Navigator.push(
                                // //   context,
                                // //   MaterialPageRoute(
                                // //       builder: (context) => CeDetailsScreen(
                                // //           name: "nilesh.lad")),
                                // // );
                              },
                              text: 'Sign In'),
                        ),
                      ),
              ],
            )
          ],
        );
      },
    );
  }

  showAlertDialog(BuildContext context, {String message = "Please login with valid credentials"}) {
    // set up the button
    Widget okButton = TextButton(
      child: Text("OK"),
      onPressed: () {
        _usernameController.text = "";
        _passwordController.text = "";
        _tokenController.text = "";
        serviceLocator<LoginBloc>().add(LogoutClickEvent());
        serviceLocator<AppRouter>().replaceAll([LoginRoute()]);

        // navState!.pushNamedAndRemoveUntil(SignInPage.route, (route) => false);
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
    return
        // ShaderMask(
        //   blendMode: BlendMode.srcATop,
        //   shaderCallback: (Rect bounds) {
        //     return const LinearGradient(
        //       colors: <Color>[
        //         Colors.red,
        //         Colors.orange,
        //         Colors.yellow,
        //         Colors.green,
        //         Colors.blue,
        //         Colors.indigo,
        //         Colors.purple,
        //       ],
        //       stops: [
        //         0.0,
        //         0.1,
        //         0.2,
        //         0.4,
        //         0.6,
        //         0.8,
        //         1.0,
        //       ],
        //     ).createShader(bounds);
        //   },
        //   child:
        const Text(
      'Invalid credentials',
      style: TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold, color: AppColor.redDarkColor),
    );
    //);
  }

  onSignInClick({required BuildContext context}) async {
    if (!isValid()) return;

    //
    setState(() {
      isLoading = true;
    });
    final loginData = await LoginCall.apiCall(
      userName: _usernameController.text,
      password: _passwordController.text,
      token: _tokenController.text,
    );
    setState(() {
      isLoading = false;
    });

    if (loginData == null) {
      // Fluttertoast.showToast(
      //     msg: 'Invalid credentials');
      // _usernameController.text = "";
      // _passwordController.text = "";
      // _tokenController.text = "";
      // return;
      showAlertDialog(context);
      return;
    }
    final loginDataTemp = jsonDecode(loginData);
    if (loginDataTemp['responseCode'] == 401) {
      showAlertDialog(context, message: loginDataTemp['message']);
      return;
    }
    String accessToken = loginDataTemp['accessToken'].toString();
    String userId = loginDataTemp['representation']['userDetails']['id'].toString();
    String userName = loginDataTemp['representation']['userDetails']['username'].toString();
    String userFirstName = loginDataTemp['representation']['userDetails']['firstName'].toString();
    String userLastName = loginDataTemp['representation']['userDetails']['lastName'].toString();
    String userEmail = loginDataTemp['representation']['userDetails']['email'].toString();
    print('accessToken $accessToken');
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString(UserDetails.accessToken, accessToken);
    prefs.setString(UserDetails.userId, userId);
    prefs.setString(UserDetails.userName, userName);
    prefs.setString(UserDetails.userFirstName, userFirstName);
    prefs.setString(UserDetails.userLastName, userLastName);
    prefs.setString(UserDetails.userEmail, userEmail);
    prefs.setString(UserDetails.userLoginTime, DateTime.now().toString());

    final snackBar = const SnackBar(
      content: const Text('Login successful!!'),
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
    serviceLocator<AppRouter>().pushAndPopUntil(
      HomeRoute(),
      predicate: (route) => false,
    );

    // navState!.pushNamedAndRemoveUntil(CMDashboardScreen.route, (route) => false);
    // Navigator.push(
    //   context,
    //   MaterialPageRoute(
    //       builder: (context) => CeDetailsScreen(
    //           name: "nilesh.lad")),
    // );
  }

  onKeyboardEnter({required Widget widget, required BuildContext context}) {
    return RawKeyboardListener(
      focusNode: FocusNode(onKey: (node, event) {
        if (event.isKeyPressed(LogicalKeyboardKey.enter)) {
          return KeyEventResult.handled; // prevent passing the event into the TextField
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
    } else if (_tokenController.text.isEmpty) {
      Fluttertoast.showToast(msg: 'Please provide token');
      return false;
    }
    return true;
  }
}
