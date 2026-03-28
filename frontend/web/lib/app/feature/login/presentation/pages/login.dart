import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ops360/Common_Widgets/error_text_bar.dart';
import 'package:ops360/Common_Widgets/flat_filled_button.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/Common_Widgets/outlined_password_text_field.dart';
import 'package:ops360/Common_Widgets/outlined_text_field.dart';
import 'package:ops360/Utils/Constants/colors.dart';
import 'package:ops360/Utils/Constants/size.dart';
import 'package:ops360/View/Auth/commons/title_text.dart';
import 'package:ops360/app/core/boot_up/injection_container.dart';
import 'package:ops360/app/core/common/connectivity_manager/connectivity_bloc.dart';
import 'package:ops360/app/core/common/input_formatters.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';
import 'package:ops360/app/feature/login/data/model/sign_in_request_model.dart';
import 'package:ops360/app/feature/login/presentation/bloc/login_bloc.dart';
import 'package:ops360/app/feature/login/presentation/bloc/login_event.dart';
import 'package:ops360/app/feature/login/presentation/bloc/login_state.dart';

import '../../../../config/flavors/flavor.dart';

@RoutePage(name: 'LoginRoute')
class Login extends StatelessWidget {
  static const String route = '/login-user';
  final PageRouteInfo? onLoginSuccessRoute;

  Login({super.key, this.onLoginSuccessRoute});

  final TextEditingController controller = TextEditingController();
  final formKey = GlobalKey<FormState>();

  final _usernameController = TextEditingController(text: '');
  final _passwordController = TextEditingController(text: '');
  final _tokenController = TextEditingController(text: '');

  @override
  Widget build(BuildContext buildContext) {
    if ((Flavor.I.environment == Environment.uat || Flavor.I.environment == Environment.dev) && kDebugMode) {
      _usernameController.text = "nitin.waghmare";
      _passwordController.text = "nitin.waghmare";
    }

    return ResponsiveSizer(
        context: buildContext,
        builder: (context, orientation, screenType) {
          return Scaffold(
            backgroundColor: ColorWrapper.backgroundColor,
            key: GlobalKey<ScaffoldState>(debugLabel: "LoginScaffoldKey"),
            body: Center(
              child: SingleChildScrollView(
                physics: null,
                child: Container(
                  //constraints: const BoxConstraints(minWidth: 440, maxWidth: 440),

                  child: MultiBlocProvider(
                      providers: [
                        BlocProvider(
                            create: (context) => LoginBloc(
                                  loginUseCase: serviceLocator(),
                                )),
                        BlocProvider(create: (context) => ConnectivityBloc())
                      ],
                      child: Container(
                        // margin: EdgeInsets.symmetric(vertical: 100),

                        // height: 620.px,
                        width: 440.px,
                        decoration: BoxDecoration(
                          color: Colors.white, // Background color
                          borderRadius: BorderRadius.circular(10.px), // Radius for rounded corners
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 40),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                  height: 75.px,
                                  width: 190.px,
                                  //margin: EdgeInsets.symmetric(horizontal: 64.px),
                                  //color: Colors.grey,
                                  // child: SvgPicture.asset('assets/logo/logo_login.png'),
                                  child: Image.asset('assets/logo/logo_login.png')),
                              SizedBox(height: 24),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Expanded(
                                    child: TitleText(
                                        title: 'Go ahead and sign in', subtitle: 'Please provide the following information to access your\nprofile.'),
                                  )
                                ],
                              ),
                              SizedBox(height: 24),
                              _buildLoginContent(buildContext, onLoginSuccessRoute)
                            ],
                          ),
                        ),
                      )),
                ),
              ),
            ),
          );
        });
  }

  Widget _buildLoginContent(BuildContext buildContext, PageRouteInfo<Object?>? onLoginSuccessRoute) {
    return BlocConsumer<LoginBloc, LoginState>(
      listener: (context, state) {
        if (state.status.isSuccess) {
          final snackBar = const SnackBar(
            content: const Text('Login successful!!'),
          );
          ScaffoldMessenger.of(buildContext).showSnackBar(snackBar);
          context.router.replaceAll([onLoginSuccessRoute ?? HomeRoute()]);
          // navState!.pushNamedAndRemoveUntil(CMDashboardScreen.route, (route) => false);

          // Navigator.push(
          //   context,
          //   MaterialPageRoute(
          //       builder: (buildContext) => const CMDashboardScreen()),
          // );
        }
      },
      builder: (context, state) {
        //
        // bool enabled = state is! AuthInProgressState;
        // bool showBtn = state is! AuthInProgressState;
        //
        // String? error;
        // List<int> errorFields = [];
        //
        // if (state is BaseAuthErrorState) {
        //   error = state.error.toString();
        //
        //   if (state is ValidationErrorState) {
        //     errorFields = state.affectedFields;
        //   }
        // }

        return Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            onKeyboardEnter(
              context: context,
              widget: OutlinedTextField(
                label: 'Username',
                hint: 'Enter User Name',
                textInputFormatterList: [NoLeadingSpaceFormatter()],
                // error: errorFields.contains(Comps.signInUsernameField) ? '' : null,
                // enabled: enabled,
                controller: _usernameController,
                prefixIcon: const Icon(
                  Icons.account_circle_outlined,
                  color: Color(0xff737373),
                  size: 21,
                ),
              ),
            ),
            const SizedBox(height: 16),

            onKeyboardEnter(
              context: context,
              widget: OutlinedPasswordTextField(
                label: 'Password',
                hint: 'Enter password here',
                textInputFormatterList: [
                  NoLeadingSpaceFormatter(),
                ],
                // error:
                // errorFields.contains(Comps.signInPasswordField) ? '' : null,
                // enabled: enabled,

                controller: _passwordController,
                prefixIcon: Icon(
                  Icons.key,
                  color: const Color(0xff737373).withOpacity(0.3),
                  size: 21,
                ),
              ),
            ),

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
                    //   MaterialPageRoute(builder: (context) => const ResetPasswordPage()),
                    // );
                  },
                  child: Text("Forgot Password ?",
                      style: GoogleFonts.lato(
                          textStyle: TextStyle(fontWeight: AppSize.fw600, letterSpacing: -0.4, color: Color(0xFFFF0026), fontSize: 15.px))),
                ),
              ],
            ),
            const SizedBox(height: 16),

            onKeyboardEnter(
              context: context,
              widget: OutlinedPasswordTextField(
                label: 'Token',
                hint: 'Enter authentication token',
                // error: errorFields.contains(Comps.signInCaptchaField) ? '' : null,
                // enabled: enabled,
                textInputFormatterList: [],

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

            const SizedBox(height: 16),
            if (state.status.isError)
              Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 21.0),
                      child: ErrorTextBar(error: state.errorMsg.replaceAll("409 CONFLICT \"", ""), icon: Icons.warning_rounded),
                    ),
                  ),
                ],
              ),
            // const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                state.status.isLoading
                    ? const SmallCircularLoader()
                    : Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 32.0),
                          child: FlatFilledButton(
                              onPressed: () async {
                                onSignInClick(context: context);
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
        // navState!.pushNamedAndRemoveUntil(
        //     SignInPage.route, (route) => false);
        context.router.replaceAll([LoginRoute()]);
        // serviceLocator<AppRouter>().pushAndPopUntil(
        //   LoginRoute(),
        //   predicate: (route) => false,
        // );

        // navState!.pushNamedAndRemoveUntil(Login.route, (route) => false);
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
      style: TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold, color: AppColor.redDarkColor),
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
        signInRequestModel:
            SignInRequestModel(username: _usernameController.text.trim(), password: _passwordController.text.trim(), token: _tokenController.text)));

    // final loginData = await LoginCall.apiCall(
    //   userName: _usernameController.text,
    //   password: _passwordController.text,
    //   token: _tokenController.text,
    // );
    // setState(() {
    //   isLoading = false;
    // });

    // if (loginData == null) {
    //   // Fluttertoast.showToast(
    //   //     msg: 'Invalid credentials');
    //   // _usernameController.text = "";
    //   // _passwordController.text = "";
    //   // _tokenController.text = "";
    //   // return;
    //   showAlertDialog(context);
    //   return;
    // }
    // final loginDataTemp = jsonDecode(loginData);
    // if(loginDataTemp['responseCode'] == 401){
    //   showAlertDialog(context,message: loginDataTemp['message']);
    //   return;
    // }
    // String accessToken =
    // loginDataTemp['accessToken'].toString();
    // String userId = loginDataTemp['representation']
    // ['userDetails']['id']
    //     .toString();
    // String userName =
    // loginDataTemp['representation']
    // ['userDetails']['username']
    //     .toString();
    // String userFirstName =
    // loginDataTemp['representation']
    // ['userDetails']['firstName']
    //     .toString();
    // String userLastName =
    // loginDataTemp['representation']
    // ['userDetails']['lastName']
    //     .toString();
    // String userEmail =
    // loginDataTemp['representation']
    // ['userDetails']['email']
    //     .toString();
    // print('accessToken $accessToken');
    // final SharedPreferences prefs =
    // await SharedPreferences.getInstance();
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
    } else if (_usernameController.text.contains(' ') || _passwordController.text.contains(' ')) {
      Fluttertoast.showToast(msg: 'Space not allowed in username/password');
      return false;
    } else if (_tokenController.text.length != 6) {
      Fluttertoast.showToast(msg: 'Please provide valid token');
      return false;
    }
    return true;
  }
}
