import 'package:ceworkflow/app/core/boot_up/injection_container.dart';
import 'package:ceworkflow/app/core/enums/security_status_enum.dart';
import 'package:ceworkflow/app/data/exception_handler.dart';
import 'package:ceworkflow/app/feature/auth_screen/presentation/bloc/auth_screen_bloc.dart';
import 'package:ceworkflow/app/feature/auth_screen/presentation/bloc/auth_screen_event.dart';
import 'package:ceworkflow/app/feature/auth_screen/presentation/bloc/auth_screen_state.dart';
import 'package:ceworkflow/app/feature/auth_screen/presentation/widgets/certificate_expired_screen.dart';
import 'package:ceworkflow/app/feature/auth_screen/presentation/widgets/debug_mode_screen.dart';
import 'package:ceworkflow/app/feature/auth_screen/presentation/widgets/device_rooted_screen.dart';
import 'package:ceworkflow/app/feature/auth_screen/presentation/widgets/emulator_detect_screen.dart';
import 'package:ceworkflow/app/feature/auth_screen/presentation/widgets/old_version_screen.dart';
import 'package:ceworkflow/app/feature/auth_screen/presentation/widgets/proxy_detected_screen.dart';
import 'package:ceworkflow/app/feature/auth_screen/presentation/widgets/splash_screen.dart';
import 'package:ceworkflow/app/feature/login/presentation/pages/login_page.dart';
import 'package:ceworkflow/app/feature/shared_widgets/no_internet_screen.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/config/network/network_status.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {

  MyConnectivity _connectivity = MyConnectivity.instance;
  Map _source = {ConnectivityResult.mobile: false};

  @override
  void initState() {
    super.initState();
    _connectivity.initialise();
    _connectivity.myStream.listen((source) {
      setState(() => _source = source);
    });
  }

  @override
  Widget build(BuildContext context) {

    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: ColorWrapper.blackColor, // Color of the status bar
        statusBarIconBrightness: Brightness.light, // Icons color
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
            return BlocProvider(
              create: (context) => AuthScreenBloc(appConfigUseCase: serviceLocator())..add(CheckDefaultSettingsEvent()),
              child: Scaffold(
                backgroundColor: Colors.white,
                body: _source.keys.toList()[0] == ConnectivityResult.none ? NoInternetScreen() :
                BlocConsumer<AuthScreenBloc, AuthScreenState>(
                  listener: (context, state) {
                    if(state.securityStatusEnum == SecurityStatusEnum.secured && state.status.isSuccess && !state.isOldVersion)
                    {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => LoginPage()));
                    }
                  },
                  builder: (context, state) {
                    if(state.isOldVersion)
                    {
                      return OldVersionScreen(CurrentVersion: state.appConfigEntity!.appConfigScreenResponseModel.version, NewVersion: state.currentAppVersion);
                    }
                    if(state.isDebugged)
                    {
                      return DebugModeScreen();
                    }
                    if(state.isManualProxy)
                    {
                      return ProxyDetectedScreen();
                    }
                    if(state.isEmulator)
                    {
                      return EmulatorDetectScreen();
                    }
                    if(state.isCompromised)
                    {
                      return DeviceRootedScreen();
                    }
                    return SplashScreen();
                  }
                ),
              ),
            );
          }
      ),
    );
  }
}
