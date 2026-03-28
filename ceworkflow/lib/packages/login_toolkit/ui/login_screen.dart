// ignore_for_file: inference_failure_on_function_return_type, lines_longer_than_80_chars, avoid_print, inference_failure_on_instance_creation, invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member

import 'package:ceworkflow/app/data/local/shared_preference.dart';
import 'package:ceworkflow/app/utils/dialog_utils.dart';
import 'package:ceworkflow/app/view/shared/app_version_widget.dart';
import 'package:ceworkflow/app/view/shared/custom_button_widget.dart';
import 'package:ceworkflow/app/view/shared/text_form_field_widget.dart';
import 'package:ceworkflow/app/view_model/AppInit/app_init.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/Profile_Controllers/profile_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/Search_screen_Controllers/search_screen_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/home_screen_controller.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:ceworkflow/packages/login_toolkit/controllers/loginController.dart';

import 'package:ceworkflow/packages/login_toolkit/ui/forgot_password.dart';
import 'package:ceworkflow/packages/sampati/controller/targeted_mtd_card_controller.dart';
import 'package:ceworkflow/packages/sampati/controller/token_sampati_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../app/models/telemetry/telemetry_model.dart';

class LoginScreen extends ConsumerStatefulWidget {
  final Function(Map<String, dynamic>) callbackLogin;
  LoginScreen({Key? key, required this.callbackLogin}) : super(key: key);

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {

  @override
  void initState() {
    //-------- hide keyboard ------------
    SystemChannels.textInput.invokeMethod('TextInput.hide');

    super.initState();

    getUserData();
  }

  getUserData() async {

    if (!kReleaseMode) {
      final bool storageStatus =
          await Permission.manageExternalStorage.isGranted;
      if (!storageStatus) {
        storagePermissionDialog();
      }
    }

    String user = await SharedPrefUtils.getString("remember_user") ?? "";
    String pass = await SharedPrefUtils.getString("remember_pass") ?? "";
    String refreshToken = await SharedPrefUtils.getString("refreshToken") ?? "";
    if(refreshToken.isNotEmpty)
    {
      await ref.read(profileController).logoutUser();
    }
    bool isRemember = await SharedPrefUtils.getBool("remember") ?? false;
    if (isRemember) {
        ref.read(loginController).userNameTEC.text = user;
        ref.read(loginController).userPasswordTEC.text = pass;
        ref.read(loginController).rememberMe = isRemember;
        ref.read(loginController).notifyListeners();
    } else {
      if (kDebugMode) {
        ref.read(loginController).userNameTEC.text = 'mahesh.patil'; //'naveeng.kumar sagar.sawant rakesh.bhoir
        ref.read(loginController).userPasswordTEC.text = 'mahesh.patil'; //kundan.kumar rishabh.jain
      }
    }
  }

  storagePermissionDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Storage Permission'),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Text('Allow permission to write logs in local storage'),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: Text('cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: Text('Okay'),
              onPressed: () async {
                Navigator.of(context).pop();
                await Permission.manageExternalStorage.request();
              },
            ),
          ],
        );
      },
    );
  }

  double getFontSize(BuildContext context, double fontSize) {
    return fontSize * MediaQuery.of(context).textScaleFactor;
  }

  @override
  Widget build(BuildContext context) {
    double statusBarHeight = MediaQuery.of(context).padding.top;
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: ColorWrapper.whiteColor, // Color of the status bar
        statusBarIconBrightness: Brightness.dark, // Icons color
      ),
    );
    return PopScope(
      canPop:false,
      onPopInvoked: (bool didPop) async{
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
            return Scaffold(
              backgroundColor: ColorWrapper.whiteColor,
              body: SingleChildScrollView(
                child: GestureDetector(
                    onTap: () {
                      FocusScopeNode currentFocus = FocusScope.of(context);
                      if (!currentFocus.hasPrimaryFocus &&
                          currentFocus.focusedChild != null) {
                        currentFocus.focusedChild!.unfocus();
                      }
                    },
                    child: Stack(
                      children: [
                        Positioned.fill(
                          // height: 100.h,
                          // color: ColorWrapper.whiteColor,
                          child: SvgPicture.asset(
                            'assets/images/login/login_bg.svg',
                            fit: BoxFit.fill,
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.symmetric(horizontal: 24),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              const SizedBox(height: 180,),
                              // Container(
                              //   margin: EdgeInsets.only(top: 28.w),
                              //   height: 65,
                              //   width: 180,
                              //   child: Text(
                              //       "Hitachi",
                              //       style: TextStyleWrapper.textStyle900(
                              //           fontSize: 28.sp,
                              //           color: ColorWrapper.hitachiRed
                              //       )
                              //   ),
                              // ),

                              SvgPicture.asset("assets/images/hitachi_logo.svg"),

                              SizedBox(height: 30),

                              Container(
                                child: Text(
                                  "Go ahead and sign in",
                                  style: TextStyleWrapper.textStyle700(
                                      fontSize: 22.sp,
                                      color: ColorWrapper.blackColor),
                                ),
                              ),

                              SizedBox(height: 1.h,),

                              Container(
                                child: Text(
                                  "Please provide the following information to access your profile.",
                                  maxLines: 5,
                                  style: TextStyleWrapper.textStyle400(
                                      fontSize: 16.sp,
                                      color: ColorWrapper.greyColor),
                                ),
                              ),

                              SizedBox(height: 3.h,),

                              Form(
                                key: ref.read(loginController).formKey,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      child: Text(
                                        "User ID",
                                        style: TextStyleWrapper.textStyle600(
                                            fontSize: 17.sp,
                                            color: ColorWrapper.blackColor1),
                                      ),
                                    ),

                                    SizedBox(height: 1.h,),

                                    TextFormFieldWidget(
                                        controller: ref.read(loginController).userNameTEC,
                                        ref: ref,
                                        hintText: 'Enter phone number here',
                                        prefixIcon: SvgPicture.asset(
                                          "assets/images/login/user_id.svg",
                                        ),
                                        suffixIcon: SizedBox(),
                                        validator: (value) {
                                          if (value!.isEmpty) {
                                            return "Please enter username";
                                          }
                                          if(value.contains(" "))
                                          {
                                            return 'Username can not contains spaces';
                                          }
                                          return null;
                                        },
                                    ),

                                    SizedBox(height: 3.h,),

                                    Text(
                                      "Password",
                                      style: TextStyleWrapper.textStyle600(
                                          fontSize: 17.sp,

                                          color: ColorWrapper.blackColor1),
                                    ),

                                    SizedBox(height: 1.h,),

                                    TextFormFieldWidget(
                                      controller: ref.read(loginController).userPasswordTEC,
                                      ref: ref,
                                      obscureText: !ref.read(loginController).showPassword!,
                                      hintText: 'Enter password here',
                                      prefixIcon:SvgPicture.asset('assets/images/login/key.svg'),
                                      suffixIcon: InkWell(
                                        onTap: () {
                                          ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                              screen: "Login Screen",
                                              action: "Tapped on Password visibility icon"
                                          ));
                                          ref.read(loginController).showPassword = !ref.read(loginController).showPassword!;
                                          ref.read(loginController).notifyListeners();
                                        },
                                        child: Padding(
                                          padding:
                                          const EdgeInsets.only(
                                              top: 12.0,
                                              bottom: 12.0,
                                              left: 8,
                                              right: 8),
                                          child: SvgPicture.asset(
                                            !ref.read(loginController).showPassword! ? 'assets/images/login/close_eye.svg' :'assets/images/login/eye.svg',
                                          ),
                                        )
                                      ),
                                      validator: (value) {
                                        if (value!.isEmpty) {
                                          return "Please enter password";
                                        }
                                        if(value.contains(" "))
                                        {
                                          return 'Password can not contains spaces';
                                        }
                                        return null;
                                      },
                                    ),

                                  ],
                                ),
                              ),

                              SizedBox(height: 4.h,),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        height: 24.0,
                                        width: 24.0,
                                        child: Checkbox(
                                          value: ref.read(loginController).rememberMe,
                                          side: BorderSide(
                                            width: 2,
                                            color: ref.read(loginController).rememberMe
                                                ? ColorWrapper.redColor
                                                : ColorWrapper.controlBorderColor,
                                          ),
                                          activeColor: ref.read(loginController).rememberMe
                                              ? ColorWrapper.redColor
                                              : ColorWrapper.controlBorderColor,
                                          onChanged: (value) {
                                            ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                                screen: "Login Screen",
                                                action: "Tapped on Remember me"
                                            ));
                                            ref.read(loginController).rememberMe = value!;
                                            ref.read(loginController).notifyListeners();
                                          },
                                        ),
                                      ),
                                      const SizedBox(
                                        width: 3,
                                      ),
                                      Text(
                                        'Remember Me',
                                        style: TextStyleWrapper.textStyle600(
                                          fontSize: 15.sp,
                                          color: ref.read(loginController).rememberMe? ColorWrapper.hitachiRed:
                                          ColorWrapper.controlBorderColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                  InkWell(
                                    onTap: () {
                                      ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                          screen: "Login Screen",
                                          action: "Tapped on Forgot password"
                                      ));
                                      // Add your "forgot password" functionality here
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              ForgotPasswordScreen(),
                                        ),
                                      );
                                    },
                                    child: Text(
                                      'Forgot Password?',
                                      style:TextStyleWrapper.textStyle600(
                                        color: ColorWrapper.hitachiRed,
                                        fontSize: 15.sp,
                                      ),

                                    ),
                                  ),
                                ],
                              ),

                              SizedBox(height: 4.h,),

                              CustomButtonWidget(
                                  ref: ref,
                                  screenName: "Login Screen",
                                  text: "Sign In",
                                  isLoading: ref.watch(loginController).isLoading,
                                  onClick:  () async {
                                    ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                        screen: "Login Screen",
                                        action: "Tapped on SignIn Button"
                                    ));
                                    String regularExpression= "^[A-Za-z][A-Za-z0-9_]{7,29}\$";
                                    if(!ref.read(loginController).formKey.currentState!.validate())
                                    {

                                    }else if(ref.read(loginController).userNameTEC.text.isEmpty){
                                      DialogUtils.showCustomError(
                                          NavigationService.navigatorKey.currentContext!,
                                          'Username can  not be empty',
                                          '');
                                    }else if(ref.read(loginController).userPasswordTEC.text.isEmpty){
                                      DialogUtils.showCustomError(
                                          NavigationService.navigatorKey.currentContext!,
                                          'Password can not be empty',
                                          '');
                                    }else if(ref.read(loginController).userNameTEC.text.contains(regularExpression) || ref.read(loginController).userPasswordTEC.text.contains(regularExpression) || ref.read(loginController).userPasswordTEC.text.contains(" ") || ref.read(loginController).userNameTEC.text.contains(" "))
                                    {
                                      DialogUtils.showCustomError(
                                          NavigationService.navigatorKey.currentContext!,
                                          'Username and Password can not contains spaces',
                                          '');
                                    }else if (ref.read(loginController).formKey.currentState!.validate()) {
                                      if (ref.read(loginController).rememberMe) {
                                        SharedPrefUtils.saveString("remember_user", ref.read(loginController).userNameTEC.text);
                                        SharedPrefUtils.saveString("remember_pass", ref.read(loginController).userPasswordTEC.text);
                                        SharedPrefUtils.saveBool("remember", true);
                                      } else {
                                        SharedPrefUtils.saveString("remember_user", "");
                                        SharedPrefUtils.saveString( "remember_pass", "");
                                        SharedPrefUtils.saveBool("remember", false);
                                      }
                                      ref.watch(loginController).isLoading = true;
                                      ref.watch(loginController).notifyListeners();
                                      String name = ref.read(loginController).userNameTEC.text;
                                      String password = ref.read(loginController).userPasswordTEC.text;
                                      ref.watch(homeScreenController).clearAllData();
                                      ref.watch(searchScreenController).clearAllData();
                                      ref.watch(tokenSampatiController).clearAllData();
                                      ref.watch(targetedMtdCardSampatiController).clearAllData();
                                      // ref.refresh(homeScreenController);
                                      await ref.read(loginController).fetchLoginData(name, password, widget.callbackLogin, context);
                                    }
                                  },
                              ),

                              SizedBox(height: 2.h,),

                              Center(
                                child: SvgPicture.asset(
                                  'assets/images/login/hitachi_logo.svg'
                                ),
                              ),

                              SizedBox(height: 2.h,),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    'app version : v${ref.watch(appInitController).version}',
                                    style: TextStyleWrapper.textStyle200(),
                                  ),
                                ],
                              )
                            ],
                          ),
                        )
                      ],
                    )),
              ),
            );
          }),
    );
  }
}
