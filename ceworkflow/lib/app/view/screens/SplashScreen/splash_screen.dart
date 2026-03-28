// ignore_for_file: library_private_types_in_public_api, inference_failure_on_instance_creation, lines_longer_than_80_chars

import 'dart:async';
import 'dart:io';

import 'package:ceworkflow/app/data/enums/version_status_enum.dart';
import 'package:ceworkflow/app/utils/res/colors.dart';
import 'package:ceworkflow/app/view/screens/SplashScreen/app_no_internet.dart';
import 'package:ceworkflow/app/view/screens/SplashScreen/app_version_screen.dart';
import 'package:ceworkflow/app/view/screens/SplashScreen/auth-screen.dart';
import 'package:ceworkflow/app/view/screens/SplashScreen/no_internet_screen.dart';
import 'package:ceworkflow/app/view/screens/SplashScreen/security_on_screen.dart';
import 'package:ceworkflow/app/view/screens/SplashScreen/security_screen.dart';
import 'package:ceworkflow/app/view_model/AppInit/app_init.dart';
import 'package:ceworkflow/app/view_model/bottomNavigationBarViewModel/bottomNavigationBar_view_model.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:ceworkflow/packages/login_toolkit/controllers/languageController.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  VersionStatusEnum versionStatus = VersionStatusEnum.initial;
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      versionStatus = await ref.watch(appInitController).init(ref);
      if(versionStatus == VersionStatusEnum.success)
      {
        ref.read(bottomNavigationBarViewModelProvider).selectedIndex = 0;
        Timer(const Duration(milliseconds: 500), () async {

          bool isOnline = await AppNoInternet().hasNetwork();
          if (isOnline) {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                  builder: (_) =>
                      AppVersionScreen()), //  CheckNetworkConnectionScreen() //AppVersionScreen //SecurityOnScreen
            );
          } else {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                  builder: (_) =>
                      NoInternetScreen(
                        ref: ref,
                      )), //  CheckNetworkConnectionScreen() //AppVersionScreen //SecurityOnScreen
            );
          }

        });
      }else{
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
              builder: (_) =>
                  AppVersionScreen()), //  CheckNetworkConnectionScreen() //AppVersionScreen //SecurityOnScreen
        );
      }

    });
  }

  @override
  Widget build(BuildContext context) {
    ref.read(languageController).languageInit(context);
    double statusBarHeight = MediaQuery.of(context).padding.top;
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: ColorWrapper.blackColor, // Color of the status bar
        statusBarIconBrightness: Brightness.light, // Icons color
      ),
    );
    return Scaffold(
      backgroundColor: ColorWrapper.blackColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Text(
            //   'Hitachi',
            //   style: TextStyle(
            //     fontSize: 55,
            //     fontWeight: FontWeight.w900,
            //     color: Colors.white,
            //   ),
            // ),

            SvgPicture.asset("assets/figma_2/images/ops_logo_white.svg",height: 100,width: 100,),

            versionStatus == VersionStatusEnum.error ?
            Text(
              'Something went wrong, please try again later',
              style: TextStyleWrapper.textStyle500(fontSize: 15,color: ColorWrapper.whiteColor)
            )
             : const SizedBox()
          ],
        ),
      ),
    );
  }

  Future<bool> hasNetwork() async {
    try {
      final result = await InternetAddress.lookup('example.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } on SocketException catch (_) {
      return false;
    }
  }
}
