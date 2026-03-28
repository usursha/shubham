import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/scaffold_wrapper/scaffold_wrapper.dart';
import 'package:gap/gap.dart';

class NoInternetPage extends StatelessWidget {
  const NoInternetPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Column(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("No Internet Connection available", style: TextStyleWrapper.textStyle600(color: ColorWrapper.hitachiRed, fontSize: 20),),
        const Gap(10),
        const Text("Please Check Internet Connection"),
      ],
    )));
  }
}
