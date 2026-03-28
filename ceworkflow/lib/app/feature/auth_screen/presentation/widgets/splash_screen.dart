import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorWrapper.blackColor,
      body: Center(
        child: SvgPicture.asset("assets/figma_2/images/ops_logo_white.svg",height: 100,width: 100,),
      ),
    );
  }
}
