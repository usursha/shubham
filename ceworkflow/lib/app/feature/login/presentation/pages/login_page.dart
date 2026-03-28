import 'package:ceworkflow/app/config/consts_strings.dart';
import 'package:ceworkflow/app/core/boot_up/injection_container.dart';
import 'package:ceworkflow/app/data/local/shared_preference.dart';
import 'package:ceworkflow/app/feature/language_screen/presentation/pages/language_page.dart';
import 'package:ceworkflow/app/feature/login/presentation/bloc/login_bloc.dart';
import 'package:ceworkflow/app/feature/login/presentation/bloc/login_event.dart';
import 'package:ceworkflow/app/feature/login/presentation/bloc/login_state.dart';
import 'package:ceworkflow/app/feature/shared_widgets/no_internet_screen.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/dashboard.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/config/network/network_status.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/enums/button_height.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/button_wrapper/button_wrapper.dart';
import 'package:flutter_framework/app/feature/text_field_wrapper/text_field_wrapper.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  MyConnectivity _connectivity = MyConnectivity.instance;
  Map _source = {ConnectivityResult.mobile: false};

  TextEditingController userIdController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  bool isLanguageSelected = false;

  @override
  void initState() {
    super.initState();
    getSharedPrefsData();
    _connectivity.initialise();
    _connectivity.myStream.listen((source) {
      setState(() => _source = source);
    });
    if (kDebugMode) {
      userIdController.text = "mahesh.patil";
      passwordController.text = "mahesh.patil";
    }
  }

  getSharedPrefsData() async {
    String user = await SharedPrefUtils.getString(CommonStrings.rememberUser) ?? "";
    String pass = await SharedPrefUtils.getString(CommonStrings.rememberPass) ?? "";
    bool rememberMe = await SharedPrefUtils.getBool(CommonStrings.rememberMe) ?? false;
    isLanguageSelected = await SharedPrefUtils.getBool(CommonStrings.languageSelected) ?? false;
    if (rememberMe) {
      userIdController.text = user;
      passwordController.text = pass;
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (bool didPop) async {
        showDialog(
          context: context,
          builder: (context) => new AlertDialog(
            title: new Text('Are you sure?'),
            content: new Text('Do you want to exit an App'),
            actions: <Widget>[
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: new Text('No'),
              ),
              TextButton(
                onPressed: () => SystemNavigator.pop(),
                child: new Text('Yes'),
              ),
            ],
          ),
        );
      },
      child: ResponsiveSizer(
          context: context,
          builder: (context, orientation, screenType) {
            return BlocProvider(
              create: (context) => LoginBloc(loginUseCase: serviceLocator(), userDetailsUseCase: serviceLocator())
                ..add(RememberMeCheckEvent())
                ..add(SignInEnableCheckEvent(userId: userIdController.text, password: passwordController.text)),
              child: Scaffold(
                  backgroundColor: Colors.white,
                  body: _source.keys.toList()[0] == ConnectivityResult.none
                      ? NoInternetScreen()
                      : SingleChildScrollView(
                          child: GestureDetector(
                            onTap: () {
                              FocusScopeNode currentFocus = FocusScope.of(context);
                              if (!currentFocus.hasPrimaryFocus && currentFocus.focusedChild != null) {
                                currentFocus.focusedChild!.unfocus();
                              }
                            },
                            child: Stack(
                              alignment: Alignment.bottomCenter,
                              children: [
                                Positioned.fill(
                                    child: SvgPicture.asset(
                                  "assets/figma_2/images/login/login_bg.svg",
                                  fit: BoxFit.cover,
                                )),
                                Container(
                                  height: 100.h,
                                  width: 100.w,
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(horizontal: 16),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            SvgPicture.asset("assets/figma_2/images/ops_logo.svg"),
                                          ],
                                        ),
                                        const SizedBox(
                                          height: 8,
                                        ),
                                        Text(
                                          "Go ahead and sign in",
                                          style: TextStyleWrapper.textStyle600(fontSize: 18.sp, color: ColorWrapper.onLayerPrimary),
                                        ),
                                        const SizedBox(
                                          height: 8,
                                        ),
                                        Text(
                                          "Please provide the following information to access your profile.",
                                          maxLines: 5,
                                          style: TextStyleWrapper.textStyle400(fontSize: 16.5.sp, color: ColorWrapper.onLayerTertiary),
                                        ),
                                        const SizedBox(
                                          height: 12,
                                        ),
                                        BlocBuilder<LoginBloc, LoginState>(builder: (context, state) {
                                          if (state.errorMsg.isNotEmpty) {
                                            return Container(
                                              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                              decoration: BoxDecoration(color: Color(0xFFFEF2F2), borderRadius: BorderRadius.all(Radius.circular(8))),
                                              child: Row(
                                                children: [
                                                  SvgPicture.asset("assets/figma_2/icons/error_icon_outline.svg"),
                                                  const SizedBox(
                                                    width: 8,
                                                  ),
                                                  Text(
                                                    state.errorMsg,
                                                    style: TextStyleWrapper.textStyle400(fontSize: 15.sp, color: ColorWrapper.onLayerDanger),
                                                  )
                                                ],
                                              ),
                                            );
                                          }
                                          return const SizedBox();
                                        }),
                                        const SizedBox(
                                          height: 12,
                                        ),
                                        BlocConsumer<LoginBloc, LoginState>(listener: (context, state) {
                                          if (state.navigateToLanguageScreen) {
                                            Navigator.push(context, MaterialPageRoute(builder: (context) => LanguagePage()));
                                          } else if (state.navigateToDashboardScreen) {
                                            Navigator.push(context, MaterialPageRoute(builder: (context) => Dashboard()));
                                          }
                                        }, builder: (context, state) {
                                          return Form(
                                            key: formKey,
                                            child: Column(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                TextFieldWrapper(
                                                  headingText: "User ID",
                                                  controller: userIdController,
                                                  inputFormatters: [
                                                    FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z.]')),
                                                  ],
                                                  fieldTextStyle: TextStyleWrapper.textStyle600(fontSize: 16.sp, color: ColorWrapper.onLayerPrimary),
                                                  prefixIcon: "assets/figma_2/icons/user_icon.svg",
                                                  hintText: "Enter User ID",
                                                  onChanged: (value) {
                                                    context.read<LoginBloc>().add(
                                                        SignInEnableCheckEvent(userId: userIdController.text, password: passwordController.text));
                                                  },
                                                  validator: (value) {
                                                    if (value!.isEmpty) {
                                                      return "Please enter User Id";
                                                    }
                                                    if (value.contains(" ")) {
                                                      return 'User Id can not contains spaces';
                                                    }
                                                    return null;
                                                  },
                                                ),
                                                const SizedBox(
                                                  height: 8,
                                                ),
                                                TextFieldWrapper(
                                                  headingText: "Password",
                                                  controller: passwordController,
                                                  fieldTextStyle: TextStyleWrapper.textStyle600(fontSize: 16.sp, color: ColorWrapper.onLayerPrimary),
                                                  prefixIcon: "assets/figma_2/icons/key_icon.svg",
                                                  suffixIcon: state.isPasswordVisible
                                                      ? "assets/figma_2/icons/eye_close.svg"
                                                      : "assets/figma_2/icons/eye_open.svg",
                                                  obscureText: !state.isPasswordVisible,
                                                  hintText: "Enter password here",
                                                  inputFormatters: [
                                                    FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z.]')),
                                                  ],
                                                  onChanged: (value) {
                                                    context.read<LoginBloc>().add(
                                                        SignInEnableCheckEvent(userId: userIdController.text, password: passwordController.text));
                                                  },
                                                  suffixOnClick: () {
                                                    context.read<LoginBloc>().add(PasswordToggleEvent());
                                                  },
                                                  validator: (value) {
                                                    if (value!.isEmpty) {
                                                      return "Please enter Password";
                                                    }
                                                    if (value.contains(" ")) {
                                                      return 'Password can not contains spaces';
                                                    }
                                                    return null;
                                                  },
                                                ),
                                                const SizedBox(
                                                  height: 40,
                                                ),
                                                Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    Row(
                                                      children: [
                                                        InkWell(
                                                          onTap: () {
                                                            context.read<LoginBloc>().add(RememberMeClickEvent(
                                                                context: context,
                                                                userId: userIdController.text,
                                                                passWord: passwordController.text,
                                                                isRememberMe: !state.isRememberMeEnable));
                                                          },
                                                          child: SvgPicture.asset(
                                                            state.isRememberMeEnable
                                                                ? "assets/figma_2/icons/selected_checkbox.svg"
                                                                : "assets/figma_2/icons/unselected_checkbox.svg",
                                                            color: state.isRememberMeEnable ? const Color(0xFFFF0026) : const Color(0xFF737373),
                                                          ),
                                                        ),
                                                        // SquareCheckboxWrapper(
                                                        //     value: state.isRememberMeEnable,
                                                        //     onChanged: (value) {
                                                        //       context.read<LoginBloc>().add(RememberMeClickEvent(
                                                        //           context: context,
                                                        //           userId: userIdController.text,
                                                        //           passWord: passwordController.text,
                                                        //           isRememberMe: !state.isRememberMeEnable));
                                                        //     }),
                                                        const SizedBox(
                                                          width: 8,
                                                        ),
                                                        Text(
                                                          "Remember Me",
                                                          style: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerTertiary, fontSize: 16.sp),
                                                        )
                                                      ],
                                                    ),
                                                    InkWell(
                                                      onTap: () {},
                                                      child: Text(
                                                        "Forgot Password?",
                                                        style: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerDanger, fontSize: 16.sp),
                                                      ),
                                                    )
                                                  ],
                                                ),
                                                const SizedBox(
                                                  height: 24,
                                                ),
                                                ButtonWrapper(
                                                    width: 100.w - 32,
                                                    buttonHeight: ButtonHeight.large,
                                                    text: "Sign In",
                                                    isLoading: state.status.isLoading,
                                                    isDisable: !state.isSignInEnable,
                                                    onTap: !state.isSignInEnable
                                                        ? () {}
                                                        : () {
                                                            FocusScope.of(context).unfocus();
                                                            if (!formKey.currentState!.validate()) {
                                                            } else {
                                                              context.read<LoginBloc>().add(
                                                                  UserLoginEvent(userId: userIdController.text, password: passwordController.text));
                                                            }
                                                          }),
                                              ],
                                            ),
                                          );
                                        }),
                                        const SizedBox(
                                          height: 16,
                                        ),
                                        Center(child: SvgPicture.asset("assets/figma_2/images/login/login_bottom_image.svg")),
                                        const SizedBox(
                                          height: 16,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )),
            );
          }),
    );
  }
}
